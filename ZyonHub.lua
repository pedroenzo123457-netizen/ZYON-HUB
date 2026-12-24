--// ZYON HUB V7 | PLAYER DEBUG
--// LocalScript em StarterPlayer > StarterPlayerScripts
--// Para jogadores da sua propria experiencia Roblox

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer
local PG = LP:WaitForChild("PlayerGui")

local Config = {
    Box = false,
    Name = false,
    Health = false,
    Distance = false,
    Tracers = false,
    Skeleton = false,
    Chams = false,
    Highlight = false,
    HeadDot = false,
    FOV = false,
    FOVRadius = 120
}

local COLORS = {
    Main = Color3.fromRGB(13, 16, 24),
    Panel = Color3.fromRGB(21, 26, 38),
    Sidebar = Color3.fromRGB(16, 20, 30),
    Blue = Color3.fromRGB(45, 130, 255),
    Green = Color3.fromRGB(45, 205, 125),
    Red = Color3.fromRGB(220, 65, 75),
    Text = Color3.fromRGB(235, 240, 250),
    Muted = Color3.fromRGB(140, 150, 170)
}

local function create(class, props, parent)
    local obj = Instance.new(class)
    for key, value in pairs(props or {}) do
        obj[key] = value
    end
    obj.Parent = parent
    return obj
end

local function round(obj, radius)
    create("UICorner", {
        CornerRadius = UDim.new(0, radius or 5)
    }, obj)
end

--==================================================
-- GUI
--==================================================

local GUI = create("ScreenGui", {
    Name = "ZyonHubV7",
    ResetOnSpawn = false,
    IgnoreGuiInset = true
}, PG)

local Main = create("Frame", {
    Size = UDim2.fromOffset(440, 220),
    Position = UDim2.new(0.5, -220, 0.5, -110),
    BackgroundColor3 = COLORS.Main,
    BorderSizePixel = 0
}, GUI)
round(Main, 8)

local Header = create("Frame", {
    Size = UDim2.new(1, 0, 0, 32),
    BackgroundColor3 = Color3.fromRGB(25, 32, 47),
    BorderSizePixel = 0
}, Main)
round(Header, 8)

create("TextLabel", {
    Position = UDim2.fromOffset(12, 0),
    Size = UDim2.new(1, -80, 1, 0),
    BackgroundTransparency = 1,
    Text = "ZYON HUB V7 | PLAYER DEBUG",
    TextColor3 = COLORS.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Close = create("TextButton", {
    Size = UDim2.fromOffset(27, 24),
    Position = UDim2.new(1, -32, 0, 4),
    BackgroundColor3 = COLORS.Red,
    Text = "X",
    TextColor3 = COLORS.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    BorderSizePixel = 0
}, Header)
round(Close, 4)

local Body = create("Frame", {
    Position = UDim2.fromOffset(0, 32),
    Size = UDim2.new(1, 0, 1, -32),
    BackgroundTransparency = 1
}, Main)

local Sidebar = create("Frame", {
    Size = UDim2.new(0, 112, 1, 0),
    BackgroundColor3 = COLORS.Sidebar,
    BorderSizePixel = 0
}, Body)

local Content = create("Frame", {
    Position = UDim2.fromOffset(120, 7),
    Size = UDim2.new(1, -128, 1, -14),
    BackgroundTransparency = 1
}, Body)

local PageTitle = create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 22),
    BackgroundTransparency = 1,
    TextColor3 = COLORS.Blue,
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left
}, Content)

local Pages = {}

local function createPage(name)
    local page = create("ScrollingFrame", {
        Position = UDim2.fromOffset(0, 25),
        Size = UDim2.new(1, 0, 1, -25),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new()
    }, Content)

    create("UIListLayout", {
        Padding = UDim.new(0, 5),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    Pages[name] = page
    return page
end

local function showPage(name)
    PageTitle.Text = name
    for pageName, page in pairs(Pages) do
        page.Visible = pageName == name
    end
end

local function info(parent, message)
    create("TextLabel", {
        Size = UDim2.new(1, -5, 0, 32),
        BackgroundTransparency = 1,
        Text = message,
        TextColor3 = COLORS.Muted,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left
    }, parent)
end

local Home = createPage("HOME")
local ESP = createPage("PLAYER ESP")
local VisualsPage = createPage("VISUALS")
local Aim = createPage("AIM ASSIST")
local Settings = createPage("SETTINGS")

local function createTab(name)
    local button = create("TextButton", {
        Size = UDim2.new(1, -10, 0, 29),
        BackgroundColor3 = COLORS.Sidebar,
        Text = name,
        TextColor3 = COLORS.Muted,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        BorderSizePixel = 0
    }, Sidebar)

    button.MouseButton1Click:Connect(function()
        showPage(name)
    end)
end

create("UIListLayout", {
    Padding = UDim.new(0, 5)
}, Sidebar)

createTab("HOME")
createTab("PLAYER ESP")
createTab("VISUALS")
createTab("AIM ASSIST")
createTab("SETTINGS")

info(Home, "ZYON HUB V7 - Player Debug System.")
info(Home, "Visualizacao de jogadores da experiencia.")
info(Home, "Renderizador integrado aos controles individuais.")

--==================================================
-- OVERLAY
--==================================================

local Overlay = create("ScreenGui", {
    Name = "ZyonPlayerOverlay",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 2
}, PG)

local VisualData = {}

local function makeLine(parent, color)
    return create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = color or COLORS.Blue,
        BorderSizePixel = 0,
        Size = UDim2.fromOffset(0, 2),
        Visible = false
    }, parent)
end

local function drawLine(line, a, b)
    if not a or not b then
        line.Visible = false
        return
    end

    local delta = b - a

    line.Position = UDim2.fromOffset(
        (a.X + b.X) / 2,
        (a.Y + b.Y) / 2
    )

    line.Size = UDim2.fromOffset(delta.Magnitude, 2)
    line.Rotation = math.deg(math.atan2(delta.Y, delta.X))
    line.Visible = true
end

local function makeLabel(parent, width, height)
    return create("TextLabel", {
        Size = UDim2.fromOffset(width, height),
        BackgroundTransparency = 1,
        TextColor3 = COLORS.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextStrokeTransparency = 0.3,
        Visible = false
    }, parent)
end

local function createPlayerVisual(player)
    if VisualData[player] then return end

    local holder = create("Folder", {
        Name = "Player_" .. player.Name
    }, Overlay)

    local data = {
        Holder = holder,
        Box = {},
        Skeleton = {}
    }

    for i = 1, 4 do
        data.Box[i] = makeLine(holder, COLORS.Blue)
    end

    for i = 1, 15 do
        data.Skeleton[i] = makeLine(holder, COLORS.Green)
    end

    data.Name = makeLabel(holder, 180, 18)
    data.Distance = makeLabel(holder, 180, 16)

    data.HealthBack = create("Frame", {
        BackgroundColor3 = Color3.fromRGB(30, 30, 30),
        BorderSizePixel = 0,
        Visible = false
    }, holder)
    round(data.HealthBack, 2)

    data.HealthFill = create("Frame", {
        BackgroundColor3 = COLORS.Green,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1)
    }, data.HealthBack)
    round(data.HealthFill, 2)

    data.HeadDot = create("Frame", {
        Size = UDim2.fromOffset(7, 7),
        BackgroundColor3 = COLORS.Blue,
        BorderSizePixel = 0,
        Visible = false
    }, holder)
    round(data.HeadDot, 10)

    data.Tracer = makeLine(holder, COLORS.Blue)

    data.Highlight = create("Highlight", {
        Enabled = false,
        FillColor = COLORS.Blue,
        OutlineColor = Color3.fromRGB(120, 190, 255),
        FillTransparency = 0.65,
        OutlineTransparency = 0
    }, holder)

    VisualData[player] = data
end

local function hidePlayer(data)
    for _, line in ipairs(data.Box) do
        line.Visible = false
    end

    for _, line in ipairs(data.Skeleton) do
        line.Visible = false
    end

    data.Name.Visible = false
    data.Distance.Visible = false
    data.HealthBack.Visible = false
    data.HeadDot.Visible = false
    data.Tracer.Visible = false
    data.Highlight.Enabled = false
end

local function removePlayerVisual(player)
    local data = VisualData[player]
    if not data then return end

    data.Holder:Destroy()
    VisualData[player] = nil
end

--==================================================
-- PROJECAO E ARTICULACOES
--==================================================

local function getPart(character, name)
    return character and character:FindFirstChild(name)
end

local function project(camera, position)
    local point, visible = camera:WorldToViewportPoint(position)

    if point.Z <= 0 or not visible then
        return nil
    end

    return Vector2.new(point.X, point.Y)
end

local R15 = {
    {"Head", "UpperTorso"},
    {"UpperTorso", "LowerTorso"},
    {"UpperTorso", "LeftUpperArm"},
    {"LeftUpperArm", "LeftLowerArm"},
    {"LeftLowerArm", "LeftHand"},
    {"UpperTorso", "RightUpperArm"},
    {"RightUpperArm", "RightLowerArm"},
    {"RightLowerArm", "RightHand"},
    {"LowerTorso", "LeftUpperLeg"},
    {"LeftUpperLeg", "LeftLowerLeg"},
    {"LeftLowerLeg", "LeftFoot"},
    {"LowerTorso", "RightUpperLeg"},
    {"RightUpperLeg", "RightLowerLeg"},
    {"RightLowerLeg", "RightFoot"}
}

local R6 = {
    {"Head", "Torso"},
    {"Torso", "Left Arm"},
    {"Torso", "Right Arm"},
    {"Torso", "Left Leg"},
    {"Torso", "Right Leg"}
}

local function updateBox(data, character, camera)
    if not Config.Box then
        for _, line in ipairs(data.Box) do
            line.Visible = false
        end
        return
    end

    local cf, size = character:GetBoundingBox()
    local half = size / 2

    local offsets = {
        Vector3.new(-half.X, -half.Y, -half.Z),
        Vector3.new(half.X, -half.Y, -half.Z),
        Vector3.new(half.X, half.Y, -half.Z),
        Vector3.new(-half.X, half.Y, -half.Z)
    }

    local points = {}

    for i, offset in ipairs(offsets) do
        points[i] = project(camera, cf:PointToWorldSpace(offset))
    end

    local edges = {
        {1, 2},
        {2, 3},
        {3, 4},
        {4, 1}
    }

    for i, edge in ipairs(edges) do
        drawLine(
            data.Box[i],
            points[edge[1]],
            points[edge[2]]
        )
    end
end

local function updateSkeleton(data, character, camera)
    if not Config.Skeleton then
        for _, line in ipairs(data.Skeleton) do
            line.Visible = false
        end
        return
    end

    local pairsList = character:FindFirstChild("UpperTorso") and R15 or R6

    for i, pair in ipairs(pairsList) do
        local a = getPart(character, pair[1])
        local b = getPart(character, pair[2])

        local pointA = a and project(camera, a.Position)
        local pointB = b and project(camera, b.Position)

        drawLine(data.Skeleton[i], pointA, pointB)
    end

    for i = #pairsList + 1, #data.Skeleton do
        data.Skeleton[i].Visible = false
    end
end

--==================================================
-- RENDERIZADOR DE JOGADORES
--==================================================

local function updatePlayer(player, data, camera)
    local character = player.Character

    if not character then
        hidePlayer(data)
        return
    end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")
    local head = character:FindFirstChild("Head")

    if not humanoid or not root or humanoid.Health <= 0 then
        hidePlayer(data)
        return
    end

    local rootPoint = project(camera, root.Position)

    if not rootPoint then
        hidePlayer(data)
        return
    end

    local myCharacter = LP.Character
    local myRoot = myCharacter and myCharacter:FindFirstChild("HumanoidRootPart")

    local distance = myRoot
        and (myRoot.Position - root.Position).Magnitude
        or 0

    -- BOX
    updateBox(data, character, camera)

    -- SKELETON
    updateSkeleton(data, character, camera)

    -- NAME
    data.Name.Visible = Config.Name
    data.Name.Text = player.DisplayName
    data.Name.Position = UDim2.fromOffset(
        rootPoint.X - 90,
        rootPoint.Y - 65
    )

    -- DISTANCE
    data.Distance.Visible = Config.Distance
    data.Distance.Text = string.format("%.0f studs", distance)
    data.Distance.Position = UDim2.fromOffset(
        rootPoint.X - 90,
        rootPoint.Y - 47
    )

    -- HEALTH
    data.HealthBack.Visible = Config.Health

    if Config.Health then
        local ratio = math.clamp(
            humanoid.Health / math.max(humanoid.MaxHealth, 1),
            0,
            1
        )

        data.HealthBack.Position = UDim2.fromOffset(
            rootPoint.X - 40,
            rootPoint.Y + 35
        )

        data.HealthBack.Size = UDim2.fromOffset(80, 5)
        data.HealthFill.Size = UDim2.new(ratio, 0, 1, 0)
    end

    -- HEAD DOT
    data.HeadDot.Visible = Config.HeadDot and head ~= nil

    if Config.HeadDot and head then
        local headPoint = project(camera, head.Position)

        if headPoint then
            data.HeadDot.Position = UDim2.fromOffset(
                headPoint.X - 3,
                headPoint.Y - 3
            )
        else
            data.HeadDot.Visible = false
        end
    end

    -- TRACERS
    data.Tracer.Visible = Config.Tracers

    if Config.Tracers then
        local viewport = camera.ViewportSize

        drawLine(
            data.Tracer,
            Vector2.new(viewport.X / 2, viewport.Y),
            rootPoint
        )
    end

    -- CHAMS / HIGHLIGHT
    data.Highlight.Adornee = character
    data.Highlight.Enabled = Config.Chams or Config.Highlight
    data.Highlight.FillTransparency = Config.Chams and 0.35 or 0.75
end

--==================================================
-- BOTOES ON / OFF
--==================================================

local function toggle(parent, label, key)
    local row = create("Frame", {
        Size = UDim2.new(1, -5, 0, 27),
        BackgroundColor3 = COLORS.Panel,
        BorderSizePixel = 0
    }, parent)
    round(row, 5)

    create("TextLabel", {
        Position = UDim2.fromOffset(9, 0),
        Size = UDim2.new(1, -75, 1, 0),
        BackgroundTransparency = 1,
        Text = label,
        TextColor3 = COLORS.Text,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left
    }, row)

    local button = create("TextButton", {
        Size = UDim2.fromOffset(49, 20),
        Position = UDim2.new(1, -56, 0.5, -10),
        BackgroundColor3 = COLORS.Red,
        Text = "OFF",
        TextColor3 = COLORS.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        BorderSizePixel = 0
    }, row)
    round(button, 4)

    local function refresh()
        button.Text = Config[key] and "ON" or "OFF"
        button.BackgroundColor3 = Config[key] and COLORS.Green or COLORS.Red
    end

    button.MouseButton1Click:Connect(function()
        Config[key] = not Config[key]
        refresh()

        -- Atualiza imediatamente a visibilidade dos efeitos.
        if not Config[key] then
            for _, data in pairs(VisualData) do
                if key == "Box" then
                    for _, line in ipairs(data.Box) do
                        line.Visible = false
                    end
                elseif key == "Skeleton" then
                    for _, line in ipairs(data.Skeleton) do
                        line.Visible = false
                    end
                elseif key == "Name" then
                    data.Name.Visible = false
                elseif key == "Distance" then
                    data.Distance.Visible = false
                elseif key == "Health" then
                    data.HealthBack.Visible = false
                elseif key == "Tracers" then
                    data.Tracer.Visible = false
                elseif key == "HeadDot" then
                    data.HeadDot.Visible = false
                elseif key == "Chams" or key == "Highlight" then
                    data.Highlight.Enabled =
                        Config.Chams or Config.Highlight
                end
            end
        end
    end)

    refresh()
end

toggle(ESP, "Box ESP", "Box")
toggle(ESP, "Name ESP", "Name")
toggle(ESP, "Health Bar", "Health")
toggle(ESP, "Distance", "Distance")
toggle(ESP, "Tracers", "Tracers")

toggle(VisualsPage, "Skeleton", "Skeleton")
toggle(VisualsPage, "Chams", "Chams")
toggle(VisualsPage, "Highlight", "Highlight")
toggle(VisualsPage, "Head Dot", "HeadDot")

info(Aim, "FOV Circle - visualizacao para testes.")
toggle(Aim, "FOV Circle", "FOV")

--==================================================
-- FOV VISUAL
--==================================================

local FOVCircle = create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(240, 240),
    BackgroundTransparency = 1,
    Visible = false
}, Overlay)

round(FOVCircle, 200)

create("UIStroke", {
    Color = COLORS.Blue,
    Thickness = 1
}, FOVCircle)

info(Settings, "ZYON HUB V7 - Player Debug.")
info(Settings, "Alvos: jogadores da experiencia.")

--==================================================
-- JOGADORES
--==================================================

local function addPlayer(player)
    if player ~= LP then
        createPlayerVisual(player)
    end
end

for _, player in ipairs(Players:GetPlayers()) do
    addPlayer(player)
end

Players.PlayerAdded:Connect(addPlayer)

Players.PlayerRemoving:Connect(function(player)
    removePlayerVisual(player)
end)

--==================================================
-- LOOP
--==================================================

local RenderConnection = RunService.RenderStepped:Connect(function()
    local camera = workspace.CurrentCamera
    if not camera then return end

    FOVCircle.Visible = Config.FOV
    FOVCircle.Size = UDim2.fromOffset(
        Config.FOVRadius * 2,
        Config.FOVRadius * 2
    )
    FOVCircle.Position = UDim2.fromOffset(
        camera.ViewportSize.X / 2,
        camera.ViewportSize.Y / 2
    )

    for player, data in pairs(VisualData) do
        if player.Parent == Players then
            updatePlayer(player, data, camera)
        else
            removePlayerVisual(player)
        end
    end
end)

--==================================================
-- MINIMIZAR
--==================================================

local Minimize = create("TextButton", {
    Size = UDim2.fromOffset(27, 24),
    Position = UDim2.new(1, -62, 0, 4),
    BackgroundColor3 = COLORS.Panel,
    Text = "-",
    TextColor3 = COLORS.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    BorderSizePixel = 0
}, Header)
round(Minimize, 4)

local minimized = false

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    Body.Visible = not minimized
    Main.Size = minimized
        and UDim2.fromOffset(440, 32)
        or UDim2.fromOffset(440, 220)

    Minimize.Text = minimized and "+" or "-"
end)

--==================================================
-- ARRASTAR
--==================================================

local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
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

--==================================================
-- ENCERRAMENTO
--==================================================

Close.MouseButton1Click:Connect(function()
    RenderConnection:Disconnect()

    for player in pairs(VisualData) do
        removePlayerVisual(player)
    end

    Overlay:Destroy()
    GUI:Destroy()
end)

showPage("HOME")

print("[ZYON HUB V7] Player Debug iniciado.")
