local MENU_ENTRIES = {
    {tab="Auto",name="AutoBuyRebirthPads",label="Auto Buy Rebirth Pads",kind="toggle",value=true},
    {tab="Auto",name="AutoQuestInstantTravel",label="Auto Quest Instant Travel",kind="toggle",value=true},
    {tab="Auto",name="AutoRebirth",label="Auto Rebirth",kind="toggle",value=true},
    {tab="Auto",name="AutoRepairReturn",label="Auto Repair Return",kind="toggle",value=true},
    {tab="Tycoon",name="TycoonTurnLimit",label="Tycoon Turn Limit",kind="slider",value=120,min=0,max=360,step=1},
    {tab="Munition",name="MunitionCarryHop",label="Munition Carry Hop",kind="slider",value=1500,min=0,max=4500,step=1},
    {tab="Munition",name="MunitionSellForCash",label="Munition Sell For Cash",kind="toggle",value=false},
    {tab="Munition",name="MunitionStealInterval",label="Munition Steal Interval",kind="slider",value=1.05,min=0,max=10,step=0.5},
    {tab="Munition",name="MunitionStoreAt",label="Munition Store At",kind="slider",value=25,min=0,max=75,step=1},
    {tab="Misc",name="AirDropFarmPallets",label="Air Drop Farm Pallets",kind="toggle",value=true},
    {tab="Misc",name="AirDropFarmRewards",label="Air Drop Farm Rewards",kind="toggle",value=true},
    {tab="Misc",name="BuffsFirstWhileFarming",label="Buffs First While Farming",kind="toggle",value=true},
    {tab="Misc",name="BuyPadsAfterFarm",label="Buy Pads After Farm",kind="toggle",value=true},
    {tab="Misc",name="CollectWhileWaiting",label="Collect While Waiting",kind="toggle",value=true},
    {tab="Misc",name="Controllers",label="Controllers",kind="choice",value="PlayerIconController",choices={"PlayerIconController"}},
    {tab="Misc",name="CramAuraRateMult",label="Cram Aura Rate Mult",kind="slider",value=1,min=0,max=10,step=1},
    {tab="Misc",name="CramAuraRPM",label="Cram Aura RPM",kind="slider",value=1800,min=0,max=5400,step=1},
    {tab="Misc",name="CrateSkipFriends",label="Crate Skip Friends",kind="toggle",value=true},
    {tab="Misc",name="CrateSkipOccupied",label="Crate Skip Occupied",kind="toggle",value=false},
    {tab="Misc",name="CrateSkipPopulatedBases",label="Crate Skip Populated Bases",kind="toggle",value=false},
    {tab="Misc",name="CrateSkipTeammates",label="Crate Skip Teammates",kind="toggle",value=true},
    {tab="Misc",name="HitlogDisplay",label="Hitlog Display",kind="choice",value="Screen",choices={"Screen"}},
    {tab="Misc",name="HitlogDuration",label="Hitlog Duration",kind="slider",value=4,min=0,max=12,step=1},
    {tab="Misc",name="HitlogPrefix",label="Hitlog Prefix",kind="choice",value="[HIT]",choices={"[HIT]"}},
    {tab="Misc",name="NotifyOnFarmingCompletion",label="Notify On Farming Completion",kind="toggle",value=true},
    {tab="Misc",name="NotifyOnMilestone",label="Notify On Milestone",kind="toggle",value=true},
    {tab="Misc",name="NotifyOnSuccessfulPurchase",label="Notify On Successful Purchase",kind="toggle",value=true},
    {tab="Misc",name="P",label="P",kind="slider",value=30780822482938,min=0,max=92342467448814,step=1},
    {tab="Misc",name="PadRetryInterval",label="Pad Retry Interval",kind="slider",value=0.12,min=0,max=10,step=0.5},
    {tab="Misc",name="Plane",label="Plane",kind="toggle",value=true},
    {tab="Misc",name="SkipOwnCrates",label="Skip Own Crates",kind="toggle",value=true},
    {tab="Misc",name="StreamerMaskESP",label="Streamer Mask ESP",kind="toggle",value=true},
    {tab="Misc",name="TKAutoDeselect",label="TK Auto Deselect",kind="toggle",value=false},
    {tab="Misc",name="TKAutoEquip",label="TK Auto Equip",kind="toggle",value=true},
    {tab="Misc",name="TKAutoNext",label="TK Auto Next",kind="toggle",value=false},
    {tab="Misc",name="TKBaitCooldown",label="TK Bait Cooldown",kind="slider",value=0.5,min=0,max=10,step=0.5},
    {tab="Misc",name="TKBaitDistance",label="TK Bait Distance",kind="slider",value=350,min=0,max=1050,step=1},
    {tab="Misc",name="TKBaitTime",label="TK Bait Time",kind="slider",value=0.06,min=0,max=10,step=0.5},
    {tab="Misc",name="TKBreakShield",label="TK Break Shield",kind="toggle",value=false},
    {tab="Misc",name="TKHitPart",label="TK Hit Part",kind="choice",value="Head",choices={"Head"}},
    {tab="Misc",name="TKMaxShots",label="TK Max Shots",kind="slider",value=4,min=0,max=12,step=1},
    {tab="Misc",name="TKNotifyKill",label="TK Notify Kill",kind="toggle",value=true},
    {tab="Misc",name="TKPlayerSpectate",label="TK Player Spectate",kind="toggle",value=false},
    {tab="Misc",name="TKRampage",label="TK Rampage",kind="toggle",value=false},
    {tab="Misc",name="TKRampageBreakShield",label="TK Rampage Break Shield",kind="toggle",value=false},
    {tab="Misc",name="TKRampageCooldown",label="TK Rampage Cooldown",kind="slider",value=30,min=0,max=90,step=1},
    {tab="Misc",name="TKRampagePatience",label="TK Rampage Patience",kind="slider",value=4,min=0,max=12,step=1},
    {tab="Misc",name="TKRampagePriority",label="TK Rampage Priority",kind="choice",value="Closest",choices={"Closest"}},
    {tab="Misc",name="TKRampageTimeout",label="TK Rampage Timeout",kind="slider",value=20,min=0,max=60,step=1},
    {tab="Misc",name="TKSpectate",label="TK Spectate",kind="toggle",value=true},
    {tab="Misc",name="TKSpectateDistance",label="TK Spectate Distance",kind="slider",value=22,min=0,max=66,step=1},
    {tab="Misc",name="TKSpectateSmooth",label="TK Spectate Smooth",kind="slider",value=42,min=0,max=126,step=1},
    {tab="Misc",name="TKStrafe",label="TK Strafe",kind="toggle",value=true},
    {tab="Misc",name="TKStrafeDistance",label="TK Strafe Distance",kind="slider",value=45,min=0,max=135,step=1},
    {tab="Misc",name="TKStrafeHeight",label="TK Strafe Height",kind="slider",value=25,min=0,max=75,step=1},
    {tab="Misc",name="TKStrafeMode",label="TK Strafe Mode",kind="choice",value="Orbit",choices={"Orbit"}},
    {tab="Misc",name="TKStrafeReturn",label="TK Strafe Return",kind="toggle",value=true},
    {tab="Misc",name="TKStrafeSpeed",label="TK Strafe Speed",kind="slider",value=150,min=0,max=450,step=1},
    {tab="Misc",name="TKStrafeVisualizer",label="TK Strafe Visualizer",kind="toggle",value=true},
    {tab="Misc",name="TKStreamGunfire",label="TK Stream Gunfire",kind="toggle",value=true},
    {tab="Misc",name="TKStreamHeight",label="TK Stream Height",kind="slider",value=60,min=0,max=180,step=1},
    {tab="Misc",name="TKStreamKeep",label="TK Stream Keep",kind="toggle",value=true},
    {tab="Misc",name="TKStreamLoad",label="TK Stream Load",kind="toggle",value=true},
    {tab="Misc",name="TKStreamMode",label="TK Stream Mode",kind="choice",value="Smart",choices={"Smart"}},
    {tab="Misc",name="TKStreamParallel",label="TK Stream Parallel",kind="slider",value=4,min=0,max=12,step=1},
    {tab="Misc",name="TKStreamReturn",label="TK Stream Return",kind="toggle",value=true},
    {tab="Misc",name="TKStreamSweep",label="TK Stream Sweep",kind="toggle",value=true},
    {tab="Misc",name="TKStreamTimeout",label="TK Stream Timeout",kind="slider",value=2.5,min=0,max=10,step=0.5},
    {tab="Misc",name="TKStreamVehicles",label="TK Stream Vehicles",kind="toggle",value=true},
    {tab="Misc",name="TKVoidMode",label="TK Void Mode",kind="choice",value="Desync",choices={"Desync"}},
    {tab="Misc",name="TKVoidOffset",label="TK Void Offset",kind="slider",value=0,min=0,max=100,step=1},
    {tab="Misc",name="TKVoidRefresh",label="TK Void Refresh",kind="slider",value=0.4,min=0,max=10,step=0.5},
    {tab="Misc",name="TKVoidReturnTime",label="TK Void Return Time",kind="slider",value=0.1,min=0,max=10,step=0.5},
    {tab="Misc",name="TKVoidTime",label="TK Void Time",kind="slider",value=0.47,min=0,max=10,step=0.5},
    {tab="Misc",name="TKVoidType",label="TK Void Type",kind="choice",value="Random",choices={"Random"}},
    {tab="Misc",name="TKVoidWhenIdle",label="TK Void When Idle",kind="toggle",value=true},
    {tab="Misc",name="TKVoidWhileKilling",label="TK Void While Killing",kind="toggle",value=false},
    {tab="Misc",name="TKWeaponPriority",label="TK Weapon Priority",kind="choice",value="DPS",choices={"DPS"}},
    {tab="Misc",name="TutorialCashFarm",label="Tutorial Cash Farm",kind="toggle",value=false},
    {tab="Misc",name="TutorialCashRun",label="Tutorial Cash Run",kind="toggle",value=true},
    {tab="Misc",name="TweenTravel",label="Tween Travel",kind="toggle",value=true},
}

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

for _, name in ipairs({ "Auto", "Tycoon", "Munition", "Misc" }) do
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

showTab("Auto")
local firstTab = tabBar:FindFirstChild("Auto")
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
