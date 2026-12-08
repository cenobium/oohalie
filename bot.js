'use strict';

// Discord bot for the deobfuscator.
//
//   /deob    file:<attachment> [mode:auto|trace]   -> summary + .luau attachment
//   /detect  file:<attachment>                     -> identification only
//
// Dropping a .lua/.luau attachment in a message the bot can see also works.
// No privileged intent is needed: attachments arrive with the message object,
// so MessageContent is never requested.
//
// Required env:
//   DISCORD_TOKEN      bot token from the Discord developer portal
// Optional:
//   DISCORD_GUILD_ID   register commands in one guild (instant); omit for global
//   DEOB_API_URL       delegate jobs to a running server.js instead of running
//                      them in this process (then DEOB_API_KEY must match)
//   DEOB_API_KEY       bearer token for DEOB_API_URL
//   DEOB_MAX_UPLOAD_MB max attachment size (default 8)
//   DEOB_BOT_CONCURRENCY jobs at once (default 2)

const { Client, GatewayIntentBits, Events, REST, Routes, SlashCommandBuilder,
  AttachmentBuilder, EmbedBuilder, MessageFlags } = require('discord.js');
const detectModule = require('./src/node/detect');
const { runJob } = require('./src/lib/job');

const TOKEN = process.env.DISCORD_TOKEN || '';
const GUILD_ID = process.env.DISCORD_GUILD_ID || '';
const API_URL = (process.env.DEOB_API_URL || '').replace(/\/+$/, '');
const API_KEY = process.env.DEOB_API_KEY || '';
const MAX_UPLOAD = Math.max(1, Number(process.env.DEOB_MAX_UPLOAD_MB || 8)) * 1024 * 1024;
const CONCURRENCY = Math.max(1, Number(process.env.DEOB_BOT_CONCURRENCY || 2));
const COOLDOWN_MS = Math.max(0, Number(process.env.DEOB_BOT_COOLDOWN_MS || 8000));

const EXTENSIONS = ['.lua', '.luau'];
const STATUS_LABEL = {
  lifted: 'Recovered code',
  partial: 'Partial lift',
  trace: 'Behaviour trace',
  failed: 'Failed',
  timeout: 'Timed out',
  unsupported: 'Unsupported',
};
const STATUS_COLOR = {
  lifted: 0x3fb950,
  partial: 0xd29922,
  trace: 0x58a6ff,
  failed: 0xf85149,
  timeout: 0xf85149,
  unsupported: 0x8b949e,
};

// ---------------------------------------------------------------------------
// queue
// ---------------------------------------------------------------------------

const waiting = [];
let active = 0;

function pump() {
  while (active < CONCURRENCY && waiting.length) {
    const job = waiting.shift();
    active += 1;
    job.run().then(job.resolve, job.reject).finally(() => { active -= 1; pump(); });
  }
}

function enqueue(run) {
  return new Promise((resolve, reject) => {
    if (waiting.length >= 64) {
      return reject(new Error('the queue is full, try again in a minute'));
    }
    waiting.push({ run, resolve, reject });
    pump();
  });
}

// ---------------------------------------------------------------------------
// job execution: local pipeline or a remote server.js
// ---------------------------------------------------------------------------

async function callRemote(buffer, mode) {
  const res = await fetch(`${API_URL}/deob`, {
    method: 'POST',
    headers: {
      'content-type': 'application/octet-stream',
      accept: 'application/json',
      ...(API_KEY ? { authorization: `Bearer ${API_KEY}` } : {}),
    },
    body: buffer,
    signal: AbortSignal.timeout(900000),
  });
  const text = await res.text();
  let doc;
  try { doc = JSON.parse(text); } catch { throw new Error(`service returned ${res.status}: ${text.slice(0, 200)}`); }
  if (!doc.ok && !doc.output) throw new Error(doc.error || `service returned ${res.status}`);
  return doc;
}

async function execute(buffer, mode) {
  const sourceText = buffer.toString('latin1');
  const detection = detectModule.detect(sourceText);
  const ident = {
    obfuscator: detection.plugin.name,
    label: detection.version ? detection.version.label : detection.plugin.label,
    version: detection.version ? detection.version.text : null,
    confidence: Number(detection.confidence.toFixed(2)),
    bytes: buffer.length,
  };

  if (detection.plugin.name === 'luarmor_client') {
    return { ident, result: { ok: false, status: 'unsupported', error: 'Luarmor whitelist loader: the payload is auth-gated and cannot be devirtualized' } };
  }

  if (API_URL) {
    const doc = await callRemote(buffer, mode);
    return { ident, result: doc };
  }

  const result = await enqueue(() => runJob(buffer, { mode, obfuscator: ident.obfuscator }));
  return { ident, result };
}

// ---------------------------------------------------------------------------
// rendering
// ---------------------------------------------------------------------------

function summaryEmbed(ident, result, author) {
  const status = result.status || (result.ok ? 'lifted' : 'failed');
  const embed = new EmbedBuilder()
    .setTitle(STATUS_LABEL[status] || status)
    .setColor(STATUS_COLOR[status] || 0x8b949e)
    .addFields(
      { name: 'Detected', value: ident.version ? `Luraph v${ident.version}` : ident.label, inline: true },
      { name: 'Input', value: `${(ident.bytes / 1024).toFixed(0)} KB`, inline: true },
    )
    .setFooter({ text: author });

  if (result.stats) {
    embed.addFields(
      { name: 'Functions', value: String(result.stats.functions), inline: true },
      { name: 'Unlifted blocks', value: String(result.stats.unliftedBlocks), inline: true },
      { name: 'Unstructured jumps', value: String(result.stats.unstructuredJumps), inline: true },
    );
  }
  if (typeof result.durationMs === 'number') {
    embed.addFields({ name: 'Time', value: `${(result.durationMs / 1000).toFixed(1)}s`, inline: true });
  }
  if (status === 'trace') {
    embed.setDescription('Full recovery was not available for this input, so the output is a behaviour trace of what it did.');
  } else if (status === 'partial') {
    embed.setDescription('Some blocks stayed unresolved; unresolved parts are marked `error("devirt:` in the output.');
  } else if (!result.ok) {
    const reason = result.error || (result.diagnostics || '').split('\n').filter(Boolean).slice(-1)[0] || 'no output';
    embed.setDescription(reason.slice(0, 500));
  }
  return embed;
}

function outputFile(stem, result) {
  const body = result.output || '';
  return new AttachmentBuilder(Buffer.from(body, 'utf8'), { name: `${stem}.deobf.luau` });
}

async function deliver(reply, ident, result, tag) {
  const embed = summaryEmbed(ident, result, tag);
  if (result.ok && result.output) {
    return reply({ embeds: [embed], files: [outputFile('result', result)] });
  }
  return reply({ embeds: [embed], flags: MessageFlags.Ephemeral });
}

// ---------------------------------------------------------------------------
// discord wiring
// ---------------------------------------------------------------------------

const commands = [
  new SlashCommandBuilder()
    .setName('deob')
    .setDescription('Deobfuscate a Luraph-protected .lua/.luau script')
    .addAttachmentOption(o => o.setName('file').setDescription('protected .lua or .luau').setRequired(true))
    .addStringOption(o => o.setName('mode').setDescription('auto lifts, trace only records behaviour')
      .addChoices({ name: 'auto', value: 'auto' }, { name: 'trace', value: 'trace' })),
  new SlashCommandBuilder()
    .setName('detect')
    .setDescription('Identify the obfuscator and version of a .lua/.luau script')
    .addAttachmentOption(o => o.setName('file').setDescription('protected .lua or .luau').setRequired(true)),
];

function pickAttachment(list) {
  return list.find(a => EXTENSIONS.includes(require('path').extname(a.name || '').toLowerCase()));
}

async function download(attachment) {
  if (attachment.size && attachment.size > MAX_UPLOAD) {
    throw new Error(`that file is ${(attachment.size / 1024 / 1024).toFixed(1)} MB; the limit is ${MAX_UPLOAD / 1024 / 1024} MB`);
  }
  const res = await fetch(attachment.url, { signal: AbortSignal.timeout(60000) });
  if (!res.ok) throw new Error(`could not download the attachment (${res.status})`);
  const buf = Buffer.from(await res.arrayBuffer());
  if (buf.length > MAX_UPLOAD) throw new Error(`that file is over the ${MAX_UPLOAD / 1024 / 1024} MB limit`);
  return buf;
}

const cooldown = new Map();

function cooling(userId) {
  if (!COOLDOWN_MS) return false;
  const last = cooldown.get(userId) || 0;
  if (Date.now() - last < COOLDOWN_MS) return true;
  cooldown.set(userId, Date.now());
  return false;
}

async function handleCommand(interaction) {
  const attachment = interaction.options.getAttachment('file', true);
  const mode = interaction.options.getString('mode') || 'auto';

  if (!pickAttachment([attachment])) {
    return interaction.reply({ content: 'Attach a `.lua` or `.luau` file.', flags: MessageFlags.Ephemeral });
  }
  if (cooling(interaction.user.id)) {
    return interaction.reply({ content: `Slow down a moment — one job per ${COOLDOWN_MS / 1000}s.`, flags: MessageFlags.Ephemeral });
  }

  await interaction.deferReply();
  const tag = `${interaction.user.username} • ${API_URL ? 'service' : 'local'}`;
  try {
    const buffer = await download(attachment);
    const sourceText = buffer.toString('latin1');
    const detection = detectModule.detect(sourceText);

    if (interaction.commandName === 'detect') {
      const embed = new EmbedBuilder()
        .setTitle(detection.version ? `Luraph v${detection.version.text}` : detection.plugin.label)
        .setColor(0x58a6ff)
        .addFields(
          { name: 'Obfuscator', value: detection.plugin.name, inline: true },
          { name: 'Confidence', value: detection.confidence.toFixed(2), inline: true },
          { name: 'Size', value: `${(buffer.length / 1024).toFixed(0)} KB`, inline: true },
        )
        .setFooter({ text: tag });
      return interaction.editReply({ embeds: [embed] });
    }

    const { ident, result } = await execute(buffer, mode);
    return deliver(payload => interaction.editReply(payload), ident, result, tag);
  } catch (err) {
    return interaction.editReply({ content: `Failed: ${(err.message || String(err)).slice(0, 500)}` });
  }
}

async function handleMessage(message) {
  if (message.author.bot) return;
  const attachment = pickAttachment([...message.attachments.values()]);
  if (!attachment) return;
  if (cooling(message.author.id)) {
    return message.reply(`Slow down a moment — one job per ${COOLDOWN_MS / 1000}s.`);
  }

  const working = await message.reply('Working on it…');
  const tag = `${message.author.username} • ${API_URL ? 'service' : 'local'}`;
  try {
    const buffer = await download(attachment);
    const { ident, result } = await execute(buffer, 'auto');
    const embed = summaryEmbed(ident, result, tag);
    if (result.ok && result.output) {
      await working.edit({ content: '', embeds: [embed], files: [outputFile('result', result)] });
    } else {
      await working.edit({ content: '', embeds: [embed] });
    }
  } catch (err) {
    await working.edit({ content: `Failed: ${(err.message || String(err)).slice(0, 500)}` }).catch(() => {});
  }
}

function createClient() {
  const client = new Client({ intents: [GatewayIntentBits.Guilds, GatewayIntentBits.GuildMessages] });

  client.once(Events.ClientReady, async (c) => {
    process.stdout.write(`[bot] logged in as ${c.user.tag}\n`);
    const body = commands.map(cmd => cmd.toJSON());
    try {
      const rest = new REST({ version: '10' }).setToken(TOKEN);
      if (GUILD_ID) {
        await rest.put(Routes.applicationGuildCommands(c.application.id, GUILD_ID), { body });
        process.stdout.write(`[bot] registered ${body.length} commands in guild ${GUILD_ID}\n`);
      } else {
        await rest.put(Routes.applicationCommands(c.application.id), { body });
        process.stdout.write(`[bot] registered ${body.length} global commands (may take up to an hour to appear)\n`);
      }
    } catch (err) {
      process.stderr.write(`[bot] command registration failed: ${err.message}\n`);
    }
  });

  client.on(Events.InteractionCreate, (interaction) => {
    if (!interaction.isChatInputCommand()) return;
    handleCommand(interaction).catch(err => process.stderr.write(`[bot] ${err.message}\n`));
  });

  client.on(Events.MessageCreate, (message) => {
    handleMessage(message).catch(err => process.stderr.write(`[bot] ${err.message}\n`));
  });

  client.on(Events.Error, err => process.stderr.write(`[bot] gateway error: ${err.message}\n`));
  return client;
}

function start() {
  if (!TOKEN) throw new Error('DISCORD_TOKEN is not set');
  const client = createClient();
  client.login(TOKEN).catch(err => {
    process.stderr.write(`[bot] login failed: ${err.message}\n`);
    process.exitCode = 1;
  });
  return client;
}

if (require.main === module) {
  if (!TOKEN) {
    process.stderr.write('[bot] DISCORD_TOKEN is not set.\n' +
      '      Create a bot at https://discord.com/developers/applications, copy the token\n' +
      '      from Bot -> Reset Token, and set DISCORD_TOKEN.\n');
    process.exit(2);
  }
  process.stdout.write(`[bot] starting (${API_URL ? 'delegating to ' + API_URL : 'running the pipeline locally'})\n`);
  start();
}

module.exports = { start, createClient, commands, execute, summaryEmbed, STATUS_LABEL };
