
--// ZYON HUB V3 | COMPLETE
--// LocalScript em StarterPlayer > StarterPlayerScripts
--// ESP de depuração para NPCs/bonecos de teste da sua experiência

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer
local PlayerGui = LP:WaitForChild("PlayerGui")

local Settings = {
    Enabled = true,
    Box = true,
    Name = true,
    Distance = true,
    Highlight = true,
    MenuColor = 1
}

local Themes = {
    {Name = "Azul", Color = Color3.fromRGB(35, 125, 255)},
    {Name = "Roxo", Color = Color3.fromRGB(155, 75, 255)},
    {Name = "Verde", Color = Color3.fromRGB(35, 200, 120)},
    {Name = "Vermelho", Color = Color3.fromRGB(235, 65, 65)},
    {Name = "Amarelo", Color = Color3.fromRGB(245, 190, 45)}
}

--// PASTA DE ALVOS DE TESTE

local TargetFolder = workspace:FindFirstChild("ZyonTestTargets")

if not TargetFolder then
    TargetFolder = Instance.new("Folder")
    TargetFolder.Name = "ZyonTestTargets"
    TargetFolder.Parent = workspace
end

--// LIMPAR GUI ANTIGA

local oldGui = PlayerGui:FindFirstChild("ZyonHub")
if oldGui then
    oldGui:Destroy()
end

local Gui = Instance.new("ScreenGui")
Gui.Name = "ZyonHub"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

local function create(class, props, parent)
    local obj = Instance.new(class)
    for key, value in pairs(props) do
        obj[key] = value
    end
    obj.Parent = parent
    return obj
end

--// MENU PRINCIPAL

local Main = create("Frame", {
    Size = UDim2.fromOffset(440, 420),
    Position = UDim2.new(0.5, -220, 0.5, -210),
    BackgroundColor3 = Color3.fromRGB(18, 20, 27),
    BorderSizePixel = 0,
    Visible = true
}, Gui)

create("UICorner", {
    CornerRadius = UDim.new(0, 10)
}, Main)

local Border = create("UIStroke", {
    Color = Themes[1].Color,
    Thickness = 1.5
}, Main)

local Header = create("Frame", {
    Size = UDim2.new(1, 0, 0, 48),
    BackgroundColor3 = Color3.fromRGB(25, 28, 37),
    BorderSizePixel = 0
}, Main)

create("UICorner", {
    CornerRadius = UDim.new(0, 10)
}, Header)

local Title = create("TextLabel", {
    Size = UDim2.new(1, -100, 1, 0),
    Position = UDim2.fromOffset(15, 0),
    BackgroundTransparency = 1,
    Text = "ZYON HUB",
    TextColor3 = Themes[1].Color,
    TextSize = 20,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Close = create("TextButton", {
    Size = UDim2.fromOffset(35, 30),
    Position = UDim2.new(1, -43, 0, 9),
    BackgroundColor3 = Color3.fromRGB(190, 55, 55),
    Text = "X",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 16,
    Font = Enum.Font.GothamBold
}, Header)

create("UICorner", {
    CornerRadius = UDim.new(0, 6)
}, Close)

--// SIDEBAR

local Sidebar = create("Frame", {
    Size = UDim2.new(0, 115, 1, -60),
    Position = UDim2.fromOffset(10, 55),
    BackgroundColor3 = Color3.fromRGB(24, 27, 35),
    BorderSizePixel = 0
}, Main)

create("UICorner", {
    CornerRadius = UDim.new(0, 8)
}, Sidebar)

local Content = create("Frame", {
    Size = UDim2.new(1, -145, 1, -65),
    Position = UDim2.fromOffset(135, 55),
    BackgroundTransparency = 1
}, Main)

--// PÁGINAS

local Pages = {}
local PageTitles = {}

for _, name in ipairs({"ESP", "TEMA", "CONFIG"}) do
    local page = create("ScrollingFrame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Visible = false
    }, Content)

    local layout = create("UIListLayout", {
        Padding = UDim.new(0, 9),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(
            0, 0, 0, layout.AbsoluteContentSize.Y + 10
        )
    end)

    Pages[name] = page
end

local function showPage(name)
    for pageName, page in pairs(Pages) do
        page.Visible = pageName == name
    end
end

--// BOTÕES

local function makeButton(parent, text, callback)
    local button = create("TextButton", {
        Size = UDim2.new(1, -10, 0, 40),
        BackgroundColor3 = Color3.fromRGB(35, 39, 50),
        Text = text,
        TextColor3 = Color3.fromRGB(240, 240, 245),
        TextSize = 13,
        Font = Enum.Font.GothamSemibold,
        AutoButtonColor = true
    }, parent)

    create("UICorner", {
        CornerRadius = UDim.new(0, 7)
    }, button)

    button.MouseButton1Click:Connect(callback)
    return button
end

local function makeToggle(parent, setting, label)
    local button

    local function refresh()
        local enabled = Settings[setting]

        button.Text = label .. "  [" ..
            (enabled and "ON" or "OFF") .. "]"

        button.BackgroundColor3 = enabled
            and Color3.fromRGB(35, 90, 65)
            or Color3.fromRGB(55, 40, 45)
    end

    button = makeButton(parent, "", function()
        Settings[setting] = not Settings[setting]
        refresh()
    end)

    refresh()
    return button
end

--// TÍTULOS

local function makePageTitle(parent, text)
    local label = create("TextLabel", {
        Size = UDim2.new(1, -10, 0, 35),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = Themes[Settings.MenuColor].Color,
        TextSize = 17,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, parent)

    table.insert(PageTitles, label)
    return label
end

--// ABA ESP

local ESPPage = Pages.ESP

makePageTitle(ESPPage, "CONTROLES ESP")

makeToggle(ESPPage, "Enabled", "ESP Geral (Enabled)")
makeToggle(ESPPage, "Box", "Box ESP")
makeToggle(ESPPage, "Name", "Nome")
makeToggle(ESPPage, "Distance", "Distância")
makeToggle(ESPPage, "Highlight", "Highlight")

--// ABA TEMA

local ThemePage = Pages.TEMA

makePageTitle(ThemePage, "CORES DO MENU")

local FloatingBorder

local function applyTheme(index)
    Settings.MenuColor = index
    local color = Themes[index].Color

    Border.Color = color
    Title.TextColor3 = color

    if FloatingBorder then
        FloatingBorder.Color = color
    end

    for _, label in ipairs(PageTitles) do
        label.TextColor3 = color
    end
end

for index, theme in ipairs(Themes) do
    makeButton(ThemePage, theme.Name, function()
        applyTheme(index)
    end)
end

--// ABA CONFIG

local ConfigPage = Pages.CONFIG

makePageTitle(ConfigPage, "CONFIGURAÇÕES")

makeButton(ConfigPage, "Fechar menu", function()
    Main.Visible = false
end)

makeButton(ConfigPage, "Restaurar tema azul", function()
    applyTheme(1)
end)

--// BOTÕES LATERAIS

for index, name in ipairs({"ESP", "TEMA", "CONFIG"}) do
    local button = create("TextButton", {
        Size = UDim2.new(1, -10, 0, 38),
        Position = UDim2.fromOffset(5, 8 + ((index - 1) * 47)),
        BackgroundColor3 = Color3.fromRGB(37, 42, 54),
        Text = name,
        TextColor3 = Color3.new(1, 1, 1),
        TextSize = 13,
        Font = Enum.Font.GothamBold
    }, Sidebar)

    create("UICorner", {
        CornerRadius = UDim.new(0, 6)
    }, button)

    button.MouseButton1Click:Connect(function()
        showPage(name)
    end)
end

--// BOTÃO FLUTUANTE Z

local Floating = create("TextButton", {
    Size = UDim2.fromOffset(45, 45),
    Position = UDim2.new(0, 20, 0.5, -22),
    BackgroundColor3 = Color3.fromRGB(25, 28, 37),
    Text = "Z",
    TextColor3 = Themes[1].Color,
    TextSize = 22,
    Font = Enum.Font.GothamBold
}, Gui)

create("UICorner", {
    CornerRadius = UDim.new(1, 0)
}, Floating)

FloatingBorder = create("UIStroke", {
    Color = Themes[1].Color,
    Thickness = 1.5
}, Floating)

local function toggleMenu()
    Main.Visible = not Main.Visible
end

Floating.MouseButton1Click:Connect(toggleMenu)

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

--// TECLA Z

UIS.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.Z then
        toggleMenu()
    end
end)

--// ARRASTAR MENU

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

--// SISTEMA VISUAL DE NPCs DE TESTE

local Visuals = {}

local function removeVisual(model)
    local data = Visuals[model]
    if not data then return end

    for _, object in pairs(data) do
        if typeof(object) == "Instance" then
            object:Destroy()
        end
    end

    Visuals[model] = nil
end

local function createVisual(model)
    if Visuals[model] then return end
    if not model:IsA("Model") then return end

    local humanoid = model:FindFirstChildOfClass("Humanoid")
    local root = model:FindFirstChild("HumanoidRootPart")
        or model.PrimaryPart

    if not humanoid or not root then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "ZyonHighlight"
    highlight.Adornee = model
    highlight.FillTransparency = 0.8
    highlight.OutlineColor = Color3.fromRGB(0, 170, 255)
    highlight.Enabled = false
    highlight.Parent = model

    local box = Instance.new("BoxHandleAdornment")
    box.Name = "ZyonBox"
    box.Adornee = root
    box.Size = root.Size + Vector3.new(0.15, 0.15, 0.15)
    box.Transparency = 0.2
    box.Color3 = Color3.fromRGB(0, 170, 255)
    box.AlwaysOnTop = true
    box.ZIndex = 5
    box.Visible = false
    box.Parent = root

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ZyonInfo"
    billboard.Adornee = root
    billboard.Size = UDim2.fromOffset(180, 45)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Enabled = false
    billboard.Parent = root

    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextStrokeTransparency = 0
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = billboard

    Visuals[model] = {
        Highlight = highlight,
        Box = box,
        Billboard = billboard,
        Label = label
    }
end

RunService.RenderStepped:Connect(function()
    for _, model in ipairs(TargetFolder:GetChildren()) do
        if model:IsA("Model") then
            createVisual(model)
        end
    end

    for model, data in pairs(Visuals) do
        if not model.Parent or not model:IsDescendantOf(TargetFolder) then
            removeVisual(model)
            continue
        end

        local root = model:FindFirstChild("HumanoidRootPart")
            or model.PrimaryPart

        local humanoid = model:FindFirstChildOfClass("Humanoid")

        if not root or not humanoid then
            removeVisual(model)
            continue
        end

        local active = Settings.Enabled == true

        data.Highlight.Enabled = active and Settings.Highlight
        data.Box.Visible = active and Settings.Box

        data.Billboard.Enabled = active and (
            Settings.Name or Settings.Distance
        )

        local distance = 0
        local character = LP.Character
        local playerRoot = character
            and character:FindFirstChild("HumanoidRootPart")

        if playerRoot then
            distance = math.floor(
                (playerRoot.Position - root.Position).Magnitude
            )
        end

        local npcName = Settings.Name and model.Name or ""
        local npcDistance = Settings.Distance
            and (" [" .. distance .. "m]")
            or ""

        data.Label.Text = npcName .. npcDistance
    end
end)

TargetFolder.ChildRemoved:Connect(function(model)
    removeVisual(model)
end)

showPage("ESP")
