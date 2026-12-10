'use strict';

// Build nobulem_menu.luau: a self-contained menu drawn with plain Instance.new,
// no outside library and no URL. The option names come from the recovered
// script's getSetting calls.

const fs = require('fs');

const DEOB = 'hooked.deob.luau';
const OUT = 'nobulem_menu.luau';

const source = fs.readFileSync(DEOB, 'utf8');

const options = new Map();
const re = /getSetting\("([A-Za-z0-9_]+)",\s*(true|false|"[^"\n]{0,48}"|-?\d+(?:\.\d+)?)/g;
for (const m of source.matchAll(re)) {
  const name = m[1];
  if (!/^[A-Z]/.test(name)) continue;
  if (/(Service|Controller|Gui|Folder|Script)$/.test(name)) continue;
  if (options.has(name)) continue;
  const raw = m[2];
  if (raw === 'true' || raw === 'false') options.set(name, { kind: 'toggle', value: raw === 'true' });
  else if (raw.startsWith('"')) {
    const list = JSON.parse(raw);
    if (list === '' || /[ ]/.test(list)) continue;
    if (/^(None|All|Off|Default|Auto)$/i.test(list)) continue;
    options.set(name, { kind: 'choice', value: list });
  } else options.set(name, { kind: 'slider', value: Number(raw) });
}

const PREFIXES = ['Aimbot', 'Ragebot', 'Nuke', 'Silent', 'ESP', 'Auto', 'Duo', 'Ops', 'Tycoon', 'Research',
  'Munition', 'Artillery', 'Vehicle', 'Weapon', 'Airdrop', 'Airstrike', 'Target', 'Player', 'Team', 'Quest',
  'Mount', 'Freecam', 'Camera', 'Mod', 'Anti'];

const groups = new Map();
for (const [name, info] of [...options].sort((a, b) => a[0].localeCompare(b[0]))) {
  let prefix = PREFIXES.find((p) => name.startsWith(p)) || 'Misc';
  if (!groups.has(prefix)) groups.set(prefix, []);
  groups.get(prefix).push([name, info]);
}

const ORDER = ['Auto', 'Tycoon', 'Research', 'Munition', 'Airdrop', 'Airstrike', 'Vehicle', 'Weapon', 'Ops',
  'Duo', 'Quest', 'Mount', 'Misc', 'Aimbot', 'Ragebot', 'Nuke', 'ESP', 'Camera', 'Freecam', 'Mod', 'Anti',
  'Player', 'Team', 'Silent', 'Target'];
const tabs = ORDER.filter((t) => groups.has(t)).slice(0, 6);
for (const t of groups.keys()) if (!tabs.includes(t) && tabs.length < 6) tabs.push(t);

function label(name) {
  return name.replace(/([a-z0-9])([A-Z])/g, '$1 $2').replace(/([A-Z]+)([A-Z][a-z])/g, '$1 $2');
}

const data = [];
for (const tab of tabs) {
  for (const [name, info] of groups.get(tab)) {
    if (info.kind === 'toggle') data.push(`{tab=${JSON.stringify(tab)},name=${JSON.stringify(name)},label=${JSON.stringify(label(name))},kind="toggle",value=${info.value}}`);
    else if (info.kind === 'choice') data.push(`{tab=${JSON.stringify(tab)},name=${JSON.stringify(name)},label=${JSON.stringify(label(name))},kind="choice",value=${JSON.stringify(info.value)},choices={${JSON.stringify(info.value)}}}`);
    else {
      const v = info.value;
      const max = v > 0 ? Math.max(10, Math.ceil(v * 3)) : 100;
      const step = Number.isInteger(v) ? 1 : 0.5;
      data.push(`{tab=${JSON.stringify(tab)},name=${JSON.stringify(name)},label=${JSON.stringify(label(name))},kind="slider",value=${v},min=0,max=${max},step=${step}}`);
    }
  }
}

const ENGINE = `
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

local Settings = getgenv().NobulemSettings
if type(Settings) ~= "table" then
    Settings = {}
    getgenv().NobulemSettings = Settings
end

local ACCENT = Color3.fromRGB(225, 29, 72)
local BG = Color3.fromRGB(14, 14, 17)
local PANEL = Color3.fromRGB(22, 22, 27)
local ROW = Color3.fromRGB(28, 28, 34)
local TEXT = Color3.fromRGB(236, 236, 241)
local MUTED = Color3.fromRGB(140, 140, 150)

local function makeGui()
    local gui = Instance.new("ScreenGui")
    gui.Name = "NobulemMenu"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local parent
    local ok, hid = pcall(function()
        return gethui and gethui() or game:GetService("CoreGui")
    end)
    parent = ok and hid or player:FindFirstChild("PlayerGui")
    gui.Parent = parent
    return gui
end

local function corner(radius, parent)
    local item = Instance.new("UICorner")
    item.CornerRadius = UDim.new(0, radius)
    item.Parent = parent
    return item
end

local gui = makeGui()
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(620, 400)
main.Position = UDim2.new(0.5, -310, 0.5, -200)
main.BackgroundColor3 = BG
main.BorderSizePixel = 0
main.Parent = gui
corner(10, main)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(45, 45, 55)
stroke.Thickness = 1
stroke.Parent = main

local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 42)
header.BackgroundColor3 = PANEL
header.BorderSizePixel = 0
header.Parent = main
corner(10, header)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(14, 0)
title.Size = UDim2.new(1, -60, 1, 0)
title.Font = Enum.Font.GothamBold
title.Text = "nobulem.wtf"
title.TextColor3 = TEXT
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local close = Instance.new("TextButton")
close.BackgroundTransparency = 1
close.AnchorPoint = Vector2.new(1, 0.5)
close.Position = UDim2.new(1, -10, 0.5, 0)
close.Size = UDim2.fromOffset(26, 26)
close.Font = Enum.Font.GothamBold
close.Text = "x"
close.TextColor3 = MUTED
close.TextSize = 16
close.Parent = header

local tabBar = Instance.new("ScrollingFrame")
tabBar.Position = UDim2.fromOffset(0, 46)
tabBar.Size = UDim2.new(0, 150, 1, -50)
tabBar.BackgroundColor3 = PANEL
tabBar.BorderSizePixel = 0
tabBar.ScrollBarThickness = 3
tabBar.CanvasSize = UDim2.new()
tabBar.AutomaticCanvasSize = Enum.AutomaticSize.Y
tabBar.Parent = main
corner(8, tabBar)

local tabLayout = Instance.new("UIListLayout")
tabLayout.Padding = UDim.new(0, 4)
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Parent = tabBar

local tabPad = Instance.new("UIPadding")
tabPad.PaddingTop = UDim.new(0, 6)
tabPad.PaddingLeft = UDim.new(0, 6)
tabPad.PaddingRight = UDim.new(0, 6)
tabPad.Parent = tabBar

local content = Instance.new("ScrollingFrame")
content.Position = UDim2.fromOffset(158, 46)
content.Size = UDim2.new(1, -166, 1, -54)
content.BackgroundColor3 = PANEL
content.BorderSizePixel = 0
content.ScrollBarThickness = 4
content.CanvasSize = UDim2.new()
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.ScrollingDirection = Enum.ScrollingDirection.Y
content.Parent = main
corner(8, content)

local contentLayout = Instance.new("UIListLayout")
contentLayout.Padding = UDim.new(0, 4)
contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
contentLayout.Parent = content

local contentPad = Instance.new("UIPadding")
contentPad.PaddingTop = UDim.new(0, 8)
contentPad.PaddingLeft = UDim.new(0, 8)
contentPad.PaddingRight = UDim.new(0, 8)
contentPad.PaddingBottom = UDim.new(0, 8)
contentPad.Parent = content

local pages = {}
local current = nil

local function showTab(name)
    if current == name then return end
    for tabName, page in pairs(pages) do
        page.Visible = tabName == name
    end
    current = name
end

local function addTab(name)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Size = UDim2.new(1, 0, 0, 30)
    button.BackgroundColor3 = ROW
    button.BorderSizePixel = 0
    button.Font = Enum.Font.GothamMedium
    button.Text = name
    button.TextColor3 = TEXT
    button.TextSize = 13
    button.TextXAlignment = Enum.TextXAlignment.Left
    button.Parent = tabBar
    corner(6, button)

    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 10)
    pad.Parent = button

    local page = Instance.new("Frame")
    page.Name = name .. "Page"
    page.Size = UDim2.new(1, 0, 0, 0)
    page.AutomaticSize = Enum.AutomaticSize.Y
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 4)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    pages[name] = page
    button.MouseButton1Click:Connect(function()
        showTab(name)
        for _, other in ipairs(tabBar:GetChildren()) do
            if other:IsA("TextButton") then
                other.BackgroundColor3 = other.Name == name and ACCENT or ROW
            end
        end
    end)
    return page
end

local order = 0
local function addRow(page, height)
    order = order + 1
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, height)
    row.BackgroundColor3 = ROW
    row.BorderSizePixel = 0
    row.LayoutOrder = order
    row.Parent = page
    corner(6, row)
    return row
end

local function setValue(entry, value)
    entry.value = value
    Settings[entry.name] = value
    if type(entry.callback) == "function" then
        pcall(entry.callback, value)
    end
end

local function addToggle(page, entry)
    local row = addRow(page, 32)
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(10, 0)
    label.Size = UDim2.new(1, -110, 1, 0)
    label.Font = Enum.Font.GothamMedium
    label.Text = entry.label
    label.TextColor3 = TEXT
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextTruncate = Enum.TextTruncate.AtEnd
    label.Parent = row

    local button = Instance.new("TextButton")
    button.AnchorPoint = Vector2.new(1, 0.5)
    button.Position = UDim2.new(1, -8, 0.5, 0)
    button.Size = UDim2.fromOffset(64, 22)
    button.BackgroundColor3 = entry.value and ACCENT or Color3.fromRGB(45, 45, 54)
    button.BorderSizePixel = 0
    button.Font = Enum.Font.GothamBold
    button.Text = entry.value and "ON" or "OFF"
    button.TextColor3 = TEXT
    button.TextSize = 12
    button.Parent = row
    corner(5, button)

    local state = entry.value
    button.MouseButton1Click:Connect(function()
        state = not state
        button.Text = state and "ON" or "OFF"
        button.BackgroundColor3 = state and ACCENT or Color3.fromRGB(45, 45, 54)
        setValue(entry, state)
    end)
end

local function addSlider(page, entry)
    local row = addRow(page, 46)
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(10, 0)
    label.Size = UDim2.new(1, -80, 0, 22)
    label.Font = Enum.Font.GothamMedium
    label.Text = entry.label
    label.TextColor3 = TEXT
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextTruncate = Enum.TextTruncate.AtEnd
    label.Parent = row

    local valueLabel = Instance.new("TextLabel")
    valueLabel.AnchorPoint = Vector2.new(1, 0)
    valueLabel.Position = UDim2.new(1, -10, 0, 0)
    valueLabel.Size = UDim2.fromOffset(70, 22)
    valueLabel.BackgroundTransparency = 1
    valueLabel.Font = Enum.Font.GothamBold
    valueLabel.Text = tostring(entry.value)
    valueLabel.TextColor3 = ACCENT
    valueLabel.TextSize = 13
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    valueLabel.Parent = row

    local minus = Instance.new("TextButton")
    minus.Position = UDim2.fromOffset(10, 26)
    minus.Size = UDim2.fromOffset(28, 16)
    minus.BackgroundColor3 = Color3.fromRGB(45, 45, 54)
    minus.BorderSizePixel = 0
    minus.Font = Enum.Font.GothamBold
    minus.Text = "-"
    minus.TextColor3 = TEXT
    minus.TextSize = 12
    minus.Parent = row
    corner(4, minus)

    local plus = Instance.new("TextButton")
    plus.AnchorPoint = Vector2.new(1, 0)
    plus.Position = UDim2.new(1, -10, 0, 26)
    plus.Size = UDim2.fromOffset(28, 16)
    plus.BackgroundColor3 = Color3.fromRGB(45, 45, 54)
    plus.BorderSizePixel = 0
    plus.Font = Enum.Font.GothamBold
    plus.Text = "+"
    plus.TextColor3 = TEXT
    plus.TextSize = 12
    plus.Parent = row
    corner(4, plus)

    local track = Instance.new("Frame")
    track.Position = UDim2.fromOffset(44, 30)
    track.Size = UDim2.new(1, -92, 0, 8)
    track.BackgroundColor3 = Color3.fromRGB(45, 45, 54)
    track.BorderSizePixel = 0
    track.Parent = row
    corner(4, track)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((entry.value - entry.min) / (entry.max - entry.min), 0, 1, 0)
    fill.BackgroundColor3 = ACCENT
    fill.BorderSizePixel = 0
    fill.Parent = track
    corner(4, fill)

    local function paint()
        local span = entry.max - entry.min
        local ratio = span > 0 and (entry.value - entry.min) / span or 0
        fill.Size = UDim2.new(math.clamp(ratio, 0, 1), 0, 1, 0)
        valueLabel.Text = tostring(entry.value)
    end

    local function step(direction)
        local nextValue = entry.value + direction * entry.step
        nextValue = math.clamp(nextValue, entry.min, entry.max)
        nextValue = math.floor(nextValue / entry.step + 0.5) * entry.step
        if entry.step >= 1 then nextValue = math.floor(nextValue + 0.5) end
        if nextValue ~= entry.value then
            setValue(entry, nextValue)
            paint()
        end
    end

    minus.MouseButton1Click:Connect(function() step(-1) end)
    plus.MouseButton1Click:Connect(function() step(1) end)

    local dragging = false
    local function setFromPointer(x)
        local left = track.AbsolutePosition.X
        local width = track.AbsoluteSize.X
        if width <= 0 then return end
        local ratio = math.clamp((x - left) / width, 0, 1)
        local raw = entry.min + ratio * (entry.max - entry.min)
        local nextValue = math.floor(raw / entry.step + 0.5) * entry.step
        if entry.step >= 1 then nextValue = math.floor(nextValue + 0.5) end
        nextValue = math.clamp(nextValue, entry.min, entry.max)
        if nextValue ~= entry.value then
            setValue(entry, nextValue)
            paint()
        end
    end

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setFromPointer(input.Position.X)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setFromPointer(input.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

local function addChoice(page, entry)
    local row = addRow(page, 32)
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(10, 0)
    label.Size = UDim2.new(1, -150, 1, 0)
    label.Font = Enum.Font.GothamMedium
    label.Text = entry.label
    label.TextColor3 = TEXT
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextTruncate = Enum.TextTruncate.AtEnd
    label.Parent = row

    local button = Instance.new("TextButton")
    button.AnchorPoint = Vector2.new(1, 0.5)
    button.Position = UDim2.new(1, -8, 0.5, 0)
    button.Size = UDim2.fromOffset(110, 22)
    button.BackgroundColor3 = Color3.fromRGB(45, 45, 54)
    button.BorderSizePixel = 0
    button.Font = Enum.Font.GothamMedium
    button.Text = tostring(entry.value)
    button.TextColor3 = TEXT
    button.TextSize = 12
    button.Parent = row
    corner(5, button)

    button.MouseButton1Click:Connect(function()
        local choices = entry.choices
        local index = 1
        for i, choice in ipairs(choices) do
            if choice == entry.value then index = i end
        end
        index = index % #choices + 1
        entry.value = choices[index]
        button.Text = tostring(entry.value)
        setValue(entry, entry.value)
    end)
end

for _, name in ipairs({ ${tabs.map((t) => JSON.stringify(t)).join(', ')} }) do
    addTab(name)
end

for _, entry in ipairs(MENU_ENTRIES) do
    local page = pages[entry.tab]
    if page then
        if entry.kind == "toggle" then addToggle(page, entry)
        elseif entry.kind == "slider" then addSlider(page, entry)
        else addChoice(page, entry) end
    end
end

showTab(${JSON.stringify(tabs[0])})
local firstTab = tabBar:FindFirstChild(${JSON.stringify(tabs[0])})
if firstTab then firstTab.BackgroundColor3 = ACCENT end

local dragging, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

close.MouseButton1Click:Connect(function()
    gui.Enabled = false
end)

local openButton = Instance.new("TextButton")
openButton.Name = "OpenMenu"
openButton.AnchorPoint = Vector2.new(0.5, 1)
openButton.Position = UDim2.new(0.5, 0, 1, -12)
openButton.Size = UDim2.fromOffset(120, 30)
openButton.BackgroundColor3 = BG
openButton.BorderSizePixel = 0
openButton.Font = Enum.Font.GothamBold
openButton.Text = "nobulem.wtf"
openButton.TextColor3 = TEXT
openButton.TextSize = 13
openButton.Parent = gui
corner(15, openButton)

openButton.MouseButton1Click:Connect(function()
    gui.Enabled = true
end)

getgenv().NobulemMenu = gui
getgenv().NobulemMenuWindow = main
`;

const body = ENGINE.replace('MENU_ENTRIES', 'MENU_ENTRIES')
  .replace('for _, entry in ipairs(MENU_ENTRIES) do', 'for _, entry in ipairs(MENU_ENTRIES) do');

const out = 'local MENU_ENTRIES = {\n' + data.map((line) => '    ' + line + ',').join('\n') + '\n}\n' + body;

fs.writeFileSync(OUT, out, 'utf8');
console.log('options', options.size, 'tabs', tabs.join(','), 'bytes', Buffer.byteLength(out));
