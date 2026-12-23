--// ZYON HUB | PLAYER VISUALS
--// Para experiência própria no Roblox Studio

local tracked = {}
local playerConnections = {}

local function removeVisual(player)
    local data = tracked[player]
    if not data then return end

    if data.highlight then
        data.highlight:Destroy()
    end

    if data.billboard then
        data.billboard:Destroy()
    end

    tracked[player] = nil
end

local function createVisual(player, character)
    if player == LP or not Settings.Enabled then return end

    removeVisual(player)

    local root = character:WaitForChild("HumanoidRootPart", 10)

    if not root or not character.Parent then
        return
    end

    -- Confirma que o personagem ainda pertence ao jogador
    if player.Character ~= character then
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

    local name = Instance.new("TextLabel")
    name.Size = UDim2.new(1, 0, 0, 28)
    name.BackgroundTransparency = 1
    name.Text = player.DisplayName
    name.TextColor3 = Color3.new(1, 1, 1)
    name.TextStrokeTransparency = 0
    name.TextScaled = true
    name.Parent = billboard

    local distance = Instance.new("TextLabel")
    distance.Position = UDim2.fromOffset(0, 30)
    distance.Size = UDim2.new(1, 0, 0, 22)
    distance.BackgroundTransparency = 1
    distance.TextColor3 = Color3.new(1, 1, 1)
    distance.TextStrokeTransparency = 0
    distance.TextScaled = true
    distance.Parent = billboard

    local box = Instance.new("Frame")
    box.Size = UDim2.fromScale(1, 1)
    box.BackgroundTransparency = 1
    box.Parent = billboard

    local boxStroke = Instance.new("UIStroke")
    boxStroke.Thickness = 2
    boxStroke.Parent = box

    tracked[player] = {
        character = character,
        root = root,
        highlight = highlight,
        billboard = billboard,
        name = name,
        distance = distance,
        box = box,
        boxStroke = boxStroke
    }
end

local function setupPlayer(player)
    if player == LP or playerConnections[player] then
        return
    end

    playerConnections[player] = player.CharacterAdded:Connect(function(character)
        task.spawn(createVisual, player, character)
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
end

-- Jogadores que já estão no servidor
for _, player in ipairs(Players:GetPlayers()) do
    setupPlayer(player)
end

-- Jogadores que entrarem depois
Players.PlayerAdded:Connect(setupPlayer)

-- Jogadores que saírem
Players.PlayerRemoving:Connect(removePlayer)

-- Atualização dos visuais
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
        local color = getColor()

        data.highlight.Enabled = active and Settings.Highlight
        data.highlight.FillColor = color
        data.highlight.OutlineColor = color

        data.billboard.Enabled = active
        data.name.Visible = Settings.Name
        data.distance.Visible = Settings.Distance
        data.box.Visible = Settings.Box
        data.boxStroke.Color = color

        if myRoot then
            local dist = (myRoot.Position - data.root.Position).Magnitude
            data.distance.Text = math.floor(dist) .. " studs"
        end
    end
end)
