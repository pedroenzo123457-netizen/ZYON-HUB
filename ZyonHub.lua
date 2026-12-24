
--// ZYON HUB | INTERFACE V2
--// LocalScript em StarterPlayer > StarterPlayerScripts
--// Interface para experiência própria no Roblox Studio

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local LP = Players.LocalPlayer
local PlayerGui = LP:WaitForChild("PlayerGui")

local Settings = {
    Box = true,
    Name = true,
    Distance = true,
    Highlight = true,
    MenuColor = 1
}

local Themes = {
    Color3.fromRGB(0, 170, 255),
    Color3.fromRGB(0, 220, 120),
    Color3.fromRGB(255, 70, 90),
    Color3.fromRGB(190, 90, 255),
    Color3.fromRGB(255, 200, 40)
}

local function theme()
    return Themes[Settings.MenuColor]
end

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "ZyonHub"
gui.ResetOnSpawn = false
gui.Parent = PlayerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(440, 420)
main.Position = UDim2.new(0.5, -220, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(17, 20, 30)
main.BorderSizePixel = 0
main.Visible = false
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local border = Instance.new("UIStroke")
border.Color = theme()
border.Thickness = 2
border.Parent = main

-- Botão flutuante
local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(52, 52)
open.Position = UDim2.new(0, 20, 0.5, -26)
open.BackgroundColor3 = Color3.fromRGB(20, 24, 35)
open.Text = "Z"
open.TextColor3 = theme()
open.TextSize = 25
open.Font = Enum.Font.GothamBold
open.Parent = gui

Instance.new("UICorner", open).CornerRadius = UDim.new(1, 0)

local openStroke = Instance.new("UIStroke")
openStroke.Color = theme()
openStroke.Thickness = 2
openStroke.Parent = open

-- Cabeçalho
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 55)
header.BackgroundColor3 = Color3.fromRGB(25, 30, 44)
header.BorderSizePixel = 0
header.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 1, 0)
title.Position = UDim2.fromOffset(15, 0)
title.BackgroundTransparency = 1
title.Text = "ZYON HUB"
title.TextColor3 = theme()
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(36, 36)
close.Position = UDim2.new(1, -45, 0, 9)
close.BackgroundColor3 = Color3.fromRGB(150, 45, 55)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.Font = Enum.Font.GothamBold
close.TextSize = 16
close.Parent = header

Instance.new("UICorner", close).CornerRadius = UDim.new(0, 7)

-- Navegação lateral
local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(10, 65)
sidebar.Size = UDim2.new(0, 115, 1, -75)
sidebar.BackgroundColor3 = Color3.fromRGB(23, 28, 41)
sidebar.BorderSizePixel = 0
sidebar.Parent = main

Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 8)

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 8)
sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
sideLayout.Parent = sidebar

local sidePadding = Instance.new("UIPadding")
sidePadding.PaddingTop = UDim.new(0, 12)
sidePadding.Parent = sidebar

-- Área de conteúdo
local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(135, 65)
content.Size = UDim2.new(1, -145, 1, -75)
content.BackgroundTransparency = 1
content.Parent = main

local pages = {}
local currentPage

local function createPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.Visible = false
    page.Parent = content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 9)
    layout.Parent = page

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 12)
    end)

    pages[name] = page
    return page
end

local function makeButton(parent, text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -8, 0, 42)
    button.BackgroundColor3 = Color3.fromRGB(35, 41, 57)
    button.Text = text
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamSemibold
    button.Parent = parent

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)

    button.MouseButton1Click:Connect(callback)
    return button
end

local function showPage(name)
    currentPage = name

    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
end

local function makeTab(name, icon)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -12, 0, 42)
    button.BackgroundColor3 = Color3.fromRGB(35, 41, 57)
    button.Text = icon .. "  " .. name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold
    button.Parent = sidebar

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)

    button.MouseButton1Click:Connect(function()
        showPage(name)
    end)
end

-- Páginas
local espPage = createPage("ESP")
local themePage = createPage("TEMA")
local configPage = createPage("CONFIG")

makeTab("ESP", "◉")
makeTab("TEMA", "◈")
makeTab("CONFIG", "⚙")

-- ESP: controles de interface para seu projeto
local espTitle = Instance.new("TextLabel")
espTitle.Size = UDim2.new(1, -8, 0, 32)
espTitle.BackgroundTransparency = 1
espTitle.Text = "VISUALIZAÇÃO"
espTitle.TextColor3 = theme()
espTitle.TextSize = 17
espTitle.Font = Enum.Font.GothamBold
espTitle.TextXAlignment = Enum.TextXAlignment.Left
espTitle.Parent = espPage

local function addVisualToggle(label, key)
    makeButton(espPage, label .. ": " .. (Settings[key] and "ON" or "OFF"), function()
        Settings[key] = not Settings[key]
    end)
end

addVisualToggle("Box", "Box")
addVisualToggle("Nome", "Name")
addVisualToggle("Distância", "Distance")
addVisualToggle("Highlight", "Highlight")

-- Tema: altera somente a interface
local themeTitle = Instance.new("TextLabel")
themeTitle.Size = UDim2.new(1, -8, 0, 32)
themeTitle.BackgroundTransparency = 1
themeTitle.Text = "COR DO PAINEL"
themeTitle.TextColor3 = theme()
themeTitle.TextSize = 17
themeTitle.Font = Enum.Font.GothamBold
themeTitle.TextXAlignment = Enum.TextXAlignment.Left
themeTitle.Parent = themePage

local function updateTheme()
    border.Color = theme()
    openStroke.Color = theme()
    open.TextColor3 = theme()
    title.TextColor3 = theme()
    espTitle.TextColor3 = theme()
    themeTitle.TextColor3 = theme()
end

local themeNames = {"Azul", "Verde", "Vermelho", "Roxo", "Amarelo"}

for index, name in ipairs(themeNames) do
    makeButton(themePage, name, function()
        Settings.MenuColor = index
        updateTheme()
    end)
end

-- Configurações gerais
local configTitle = Instance.new("TextLabel")
configTitle.Size = UDim2.new(1, -8, 0, 32)
configTitle.BackgroundTransparency = 1
configTitle.Text = "CONFIGURAÇÕES"
configTitle.TextColor3 = theme()
configTitle.TextSize = 17
configTitle.Font = Enum.Font.GothamBold
configTitle.TextXAlignment = Enum.TextXAlignment.Left
configTitle.Parent = configPage

makeButton(configPage, "Fechar painel", function()
    main.Visible = false
end)

makeButton(configPage, "Restaurar tema azul", function()
    Settings.MenuColor = 1
    updateTheme()
end)

-- Abrir e fechar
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

-- Arrastar painel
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

showPage("ESP")
print("ZYON HUB V2 iniciado!")
