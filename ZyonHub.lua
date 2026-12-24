--// ZYON HUB | MENU + PLAYER VISUALS
--// LocalScript em StarterPlayer > StarterPlayerScripts
--// Para experiência própria no Roblox Studio

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer

local Settings = {
    Enabled = true,
    Box = true,
    Name = true,
    Distance = true,
    Highlight = true,
    ColorIndex = 1
}

local Colors = {
    Color3.fromRGB(0, 170, 255),
    Color3.fromRGB(0, 255, 120),
    Color3.fromRGB(255, 70, 90),
    Color3.fromRGB(190, 90, 255),
    Color3.fromRGB(255, 200, 40)
}

local function getColor()
    return Colors[Settings.ColorIndex]
end

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "ZyonHub"
gui.ResetOnSpawn = false
gui.Parent = LP:WaitForChild("PlayerGui")

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(52, 52)
open.Position = UDim2.new(0, 20, 0.5, -26)
open.BackgroundColor3 = Color3.fromRGB(20, 24, 35)
open.Text = "Z"
open.TextColor3 = getColor()
open.TextSize = 25
open.Font = Enum.Font.GothamBold
open.Parent = gui
Instance.new("UICorner", open).CornerRadius = UDim.new(1, 0)

local openStroke = Instance.new("UIStroke")
openStroke.Color = getColor()
openStroke.Thickness = 2
openStroke.Parent = open

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(300, 390)
main.Position = UDim2.new(0.5, -150, 0.5, -195)
main.BackgroundColor3 = Color3.fromRGB(17, 20, 30)
main.BorderSizePixel = 0
main.Visible = false
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local border = Instance.new("UIStroke")
border.Color = getColor()
border.Thickness = 2
border.Parent = main

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = Color3.fromRGB(25, 30, 44)
header.BorderSizePixel = 0
header.Parent = main
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -55, 1, 0)
title.Position = UDim2.fromOffset(12, 0)
title.BackgroundTransparency = 1
title.Text = "ZYON HUB"
title.TextColor3 = getColor()
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 35)
close.Position = UDim2.new(1, -43, 0, 7)
close.BackgroundColor3 = Color3.fromRGB(150, 45, 55)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.Font = Enum.Font.GothamBold
close.Parent = header
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 7)

local content = Instance.new("ScrollingFrame")
content.Position = UDim2.fromOffset(10, 58)
content.Size = UDim2.new(1, -20, 1, -68)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 4
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.Parent = content

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    content.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 8)
end)

local function makeButton(label, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -4, 0, 40)
    b.BackgroundColor3 = Color3.fromRGB(35, 41, 57)
    b.Text = label
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextSize = 14
    b.Font = Enum.Font.GothamSemibold
    b.Parent = content
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    b.MouseButton1Click:Connect(callback)
    return b
end

local buttons = {}

local function refresh()
    local c = getColor()

    border.Color = c
    openStroke.Color = c
    open.TextColor3 = c
    title.TextColor3 = c

    for key, button in pairs(buttons) do
        button.Text = key .. ": " .. (Settings[key] and "ON" or "OFF")
    end
end

local function addToggle(label, key)
    buttons[key] = makeButton("", function()
        Settings[key] = not Settings[key]
        refresh()
    end)
end

addToggle("ESP Geral", "Enabled")
addToggle("Box ESP", "Box")
addToggle("Nome", "Name")
addToggle("Distância", "Distance")
addToggle("Highlight", "Highlight")

makeButton("Mudar cor", function()
    Settings.ColorIndex = Settings.ColorIndex % #Colors + 1
    refresh()
end)

-- Menu e atalho Z
local function toggleMenu()
    main.Visible = not main.Visible
end

open.MouseButton1Click:Connect(toggleMenu)

close.MouseButton1Click:Connect(function()
    main.Visible = false
end)

UIS.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == Enum.KeyCode.Z then
        toggleMenu()
    end
end)

-- Arrastar janela
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- PLAYER MANAGEMENT
local tracked = {}
local playerConnections = {}
local characterConnections = {}

local function removeVisual(player)
    local data = tracked[player]
    if not data then return end

    for _, object in pairs(data) do
        if typeof(object) == "Instance" and object.Parent then
            object:Destroy()
        end
    end

    tracked[player] = nil
end

local function createVisual(player, character)
    if player == LP or player.Character ~= character then
        return
    end

    removeVisual(player)

    local root = character:WaitForChild("HumanoidRootPart", 10)

    if not root or not root.Parent or player.Character ~= character then
        return
    end

    local highlight = Instance.new("Highlight")
    highlight.Name = "ZyonHighlight"
    highlight.Adornee = character
    highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    highlight.FillTransparency = 0.8
    highlight.OutlineTransparency = 0
    highlight.Parent = character

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ZyonPlayerInfo"
    billboard.Adornee = root
    billboard.Size = UDim2.fromOffset(150, 65)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = false
    billboard.Parent = gui

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0, 28)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = player.DisplayName
    nameLabel.TextColor3 = Color3.new(1, 1, 1)
    nameLabel.TextStrokeTransparency = 0
    nameLabel.TextScaled = true
    nameLabel.Parent = billboard

    local distanceLabel = Instance.new("TextLabel")
    distanceLabel.Position = UDim2.fromOffset(0, 30)
    distanceLabel.Size = UDim2.new(1, 0, 0, 22)
    distanceLabel.BackgroundTransparency = 1
    distanceLabel.TextColor3 = Color3.new(1, 1, 1)
    distanceLabel.TextStrokeTransparency = 0
    distanceLabel.TextScaled = true
    distanceLabel.Parent = billboard

    local box = Instance.new("Frame")
    box.Size = UDim2.fromScale(1, 1)
    box.BackgroundTransparency = 1
    box.Parent = billboard

    local boxStroke = Instance.new("UIStroke")
    boxStroke.Thickness = 2
    boxStroke.Parent = box

    tracked[player] = {
        highlight = highlight,
        billboard = billboard,
        name = nameLabel,
        distance = distanceLabel,
        box = box,
        boxStroke = boxStroke,
        root = root,
        character = character
    }
end

local function setupPlayer(player)
    if player == LP or playerConnections[player] then
        return
    end

    playerConnections[player] = player.CharacterAdded:Connect(function(character)
        task.spawn(createVisual, player, character)
    end)

    characterConnections[player] = player.CharacterRemoving:Connect(function()
        removeVisual(player)
    end)

    if player.Character then
        task.spawn(createVisual, player, player.Character)
    end
end

local function removePlayer(player)
    removeVisual(player)

    if playerConnections[player] then
        playerConnections[player]:Disconnect()
        playerConnections[player] = nil
    end

    if characterConnections[player] then
        characterConnections[player]:Disconnect()
        characterConnections[player] = nil
    end
end

-- Conectar eventos antes de consultar a lista atual
Players.PlayerAdded:Connect(setupPlayer)
Players.PlayerRemoving:Connect(removePlayer)

for _, player in ipairs(Players:GetPlayers()) do
    setupPlayer(player)
end

-- Atualização visual
RunService.RenderStepped:Connect(function()
    local myCharacter = LP.Character
    local myRoot = myCharacter and myCharacter:FindFirstChild("HumanoidRootPart")

    for player, data in pairs(tracked) do
        if not player.Parent
            or player.Character ~= data.character
            or not data.root.Parent then

            removeVisual(player)
            continue
        end

        local active = Settings.Enabled
        local c = getColor()

        data.highlight.Enabled = active and Settings.Highlight
        data.highlight.FillColor = c
        data.highlight.OutlineColor = c

        data.billboard.Enabled = active
        data.name.Visible = active and Settings.Name
        data.distance.Visible = active and Settings.Distance
        data.box.Visible = active and Settings.Box
        data.boxStroke.Color = c

        if myRoot then
            local dist = (myRoot.Position - data.root.Position).Magnitude
            data.distance.Text = math.floor(dist) .. " studs"
        end
    end
end)

refresh()
print("ZYON HUB iniciado!")
