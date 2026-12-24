--// ZYON HUB | PLAYER DEBUG
--// LocalScript em StarterPlayer > StarterPlayerScripts
--// Uso na sua própria experiência do Roblox Studio.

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
    Highlight = true
}

local Gui = Instance.new("ScreenGui")
Gui.Name = "ZyonHub"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(440, 420)
Main.Position = UDim2.new(0.5, -220, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
Main.Parent = Gui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -50, 0, 45)
Title.Position = UDim2.fromOffset(12, 0)
Title.BackgroundTransparency = 1
Title.Text = "ZYON HUB"
Title.TextColor3 = Color3.fromRGB(50, 140, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(35, 30)
Close.Position = UDim2.new(1, -43, 0, 8)
Close.Text = "X"
Close.Parent = Main

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -20, 1, -65)
Content.Position = UDim2.fromOffset(10, 55)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 9)
Layout.Parent = Content

local function createToggle(setting, label)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 42)
    button.BackgroundColor3 = Color3.fromRGB(40, 45, 58)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamSemibold
    button.TextSize = 14
    button.Parent = Content

    local function refresh()
        button.Text = label .. " [" .. (Settings[setting] and "ON" or "OFF") .. "]"
    end

    button.MouseButton1Click:Connect(function()
        Settings[setting] = not Settings[setting]
        refresh()
    end)

    refresh()
end

createToggle("Enabled", "ESP Geral")
createToggle("Box", "Box ESP")
createToggle("Name", "Nome")
createToggle("Distance", "Distância")
createToggle("Highlight", "Highlight")

local Floating = Instance.new("TextButton")
Floating.Size = UDim2.fromOffset(45, 45)
Floating.Position = UDim2.new(0, 20, 0.5, -22)
Floating.Text = "Z"
Floating.TextSize = 22
Floating.Parent = Gui

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

Floating.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

UIS.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.Z then
        Main.Visible = not Main.Visible
    end
end)
