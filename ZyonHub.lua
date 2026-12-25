-- language: Luau, executor: Solara (PC), target: Roblox Rivals
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

local PALETTE = {
    bg         = Color3.fromRGB(18, 12, 28),
    bg2        = Color3.fromRGB(26, 18, 40),
    border     = Color3.fromRGB(120, 60, 200),
    accent     = Color3.fromRGB(150, 80, 255),
    accentHot  = Color3.fromRGB(190, 130, 255),
    text       = Color3.fromRGB(230, 220, 255),
    textDim    = Color3.fromRGB(150, 130, 180),
    danger     = Color3.fromRGB(255, 80, 120),
    lock       = Color3.fromRGB(255, 60, 60),
}

local AIM = {
    enabled = false,
    lockedPlayer = nil,
    fov = 120,
    smoothness = 0.35,
    lockedAt = 0,
}

local oldGui = CoreGui:FindFirstChild("ZyonHub")
if oldGui then oldGui:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZyonHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 420, 0, 460)
Main.Position = UDim2.new(0.5, -210, 0.5, -230)
Main.BackgroundColor3 = PALETTE.bg
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = PALETTE.border
MainStroke.Thickness = 1.5
MainStroke.Transparency = 0.3
MainStroke.Parent = Main

local MainGradient = Instance.new("UIGradient")
MainGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, PALETTE.bg),
    ColorSequenceKeypoint.new(1, PALETTE.bg2),
})
MainGradient.Rotation = 135
MainGradient.Parent = Main

local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 70)
Header.BackgroundColor3 = PALETTE.bg2
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderGrad = Instance.new("UIGradient")
HeaderGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, PALETTE.bg2),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 22, 62)),
})
HeaderGrad.Rotation = 90
HeaderGrad.Parent = Header

local HeaderLine = Instance.new("Frame")
HeaderLine.Size = UDim2.new(1, 0, 0, 1)
HeaderLine.Position = UDim2.new(0, 0, 1, 0)
HeaderLine.BackgroundColor3 = PALETTE.border
HeaderLine.BorderSizePixel = 0
HeaderLine.BackgroundTransparency = 0.4
HeaderLine.Parent = Header

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, -30, 0, 28)
Title.Position = UDim2.new(0, 20, 0, 10)
Title.BackgroundTransparency = 1
Title.Text = "ZYON HUB"
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 22
Title.TextColor3 = PALETTE.accentHot
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Subtitle = Instance.new("TextLabel")
Subtitle.Name = "Subtitle"
Subtitle.Size = UDim2.new(1, -30, 0, 18)
Subtitle.Position = UDim2.new(0, 20, 0, 36)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "rivals"
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextSize = 13
Subtitle.TextColor3 = PALETTE.textDim
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Header

local TitleAccent = Instance.new("Frame")
TitleAccent.Size = UDim2.new(0, 3, 0, 30)
TitleAccent.Position = UDim2.new(0, 10, 0, 20)
TitleAccent.BackgroundColor3 = PALETTE.accent
TitleAccent.BorderSizePixel = 0
TitleAccent.Parent = Header

local TitleAccentCorner = Instance.new("UICorner")
TitleAccentCorner.CornerRadius = UDim.new(1, 0)
TitleAccentCorner.Parent = TitleAccent

local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "Close"
CloseBtn.Size = UDim2.new(0, 26, 0, 26)
CloseBtn.Position = UDim2.new(1, -34, 0, 12)
CloseBtn.BackgroundColor3 = PALETTE.bg
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "×"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 18
CloseBtn.TextColor3 = PALETTE.textDim
CloseBtn.AutoButtonColor = false
CloseBtn.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

local CloseStroke = Instance.new("UIStroke")
CloseStroke.Color = PALETTE.border
CloseStroke.Thickness = 1
CloseStroke.Transparency = 0.5
CloseStroke.Parent = CloseBtn

CloseBtn.MouseEnter:Connect(function()
    TweenService:Create(CloseBtn, TweenInfo.new(0.15), {BackgroundColor3 = PALETTE.danger, TextColor3 = PALETTE.text}):Play()
    TweenService:Create(CloseStroke, TweenInfo.new(0.15), {Color = PALETTE.danger, Transparency = 0}):Play()
end)
CloseBtn.MouseLeave:Connect(function()
    TweenService:Create(CloseBtn, TweenInfo.new(0.15), {BackgroundColor3 = PALETTE.bg, TextColor3 = PALETTE.textDim}):Play()
    TweenService:Create(CloseStroke, TweenInfo.new(0.15), {Color = PALETTE.border, Transparency = 0.5}):Play()
end)

local Body = Instance.new("ScrollingFrame")
Body.Name = "Body"
Body.Size = UDim2.new(1, -20, 1, -90)
Body.Position = UDim2.new(0, 10, 0, 80)
Body.BackgroundTransparency = 1
Body.BorderSizePixel = 0
Body.ScrollBarThickness = 4
Body.ScrollBarImageColor3 = PALETTE.accent
Body.CanvasSize = UDim2.new(0, 0, 0, 0)
Body.AutomaticCanvasSize = Enum.AutomaticSize.Y
Body.Parent = Main

local BodyLayout = Instance.new("UIListLayout")
BodyLayout.Padding = UDim.new(0, 10)
BodyLayout.SortOrder = Enum.SortOrder.LayoutOrder
BodyLayout.Parent = Body

local BodyPad = Instance.new("UIPadding")
BodyPad.PaddingTop = UDim.new(0, 8)
BodyPad.PaddingBottom = UDim.new(0, 12)
BodyPad.PaddingLeft = UDim.new(0, 4)
BodyPad.PaddingRight = UDim.new(0, 8)
BodyPad.Parent = Body

local function makeButton(text, order, callback)
    local Holder = Instance.new("Frame")
    Holder.Name = text
    Holder.Size = UDim2.new(1, 0, 0, 54)
    Holder.BackgroundTransparency = 1
    Holder.LayoutOrder = order
    Holder.Parent = Body

    local Btn = Instance.new("TextButton")
    Btn.Name = "Btn"
    Btn.Size = UDim2.new(1, 0, 1, 0)
    Btn.BackgroundColor3 = PALETTE.bg2
    Btn.BorderSizePixel = 0
    Btn.Text = ""
    Btn.AutoButtonColor = false
    Btn.Parent = Holder

    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 8)
    BtnCorner.Parent = Btn

    local BtnStroke = Instance.new("UIStroke")
    BtnStroke.Color = PALETTE.border
    BtnStroke.Thickness = 1.2
    BtnStroke.Transparency = 0.55
    BtnStroke.Parent = Btn

    local BtnGrad = Instance.new("UIGradient")
    BtnGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, PALETTE.bg2),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 22, 52)),
    })
    BtnGrad.Rotation = 0
    BtnGrad.Parent = Btn

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -24, 1, 0)
    Label.Position = UDim2.new(0, 18, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.Font = Enum.Font.GothamMedium
    Label.TextSize = 14
    Label.TextColor3 = PALETTE.text
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Btn

    local Dot = Instance.new("Frame")
    Dot.Size = UDim2.new(0, 8, 0, 8)
    Dot.Position = UDim2.new(0, 6, 0.5, -4)
    Dot.BackgroundColor3 = PALETTE.accent
    Dot.BorderSizePixel = 0
    Dot.Parent = Btn

    local DotCorner = Instance.new("UICorner")
    DotCorner.CornerRadius = UDim.new(1, 0)
    DotCorner.Parent = Dot

    local Indicator = Instance.new("Frame")
    Indicator.Name = "Indicator"
    Indicator.Size = UDim2.new(0, 34, 0, 18)
    Indicator.Position = UDim2.new(1, -46, 0.5, -9)
    Indicator.BackgroundColor3 = Color3.fromRGB(40, 28, 60)
    Indicator.BorderSizePixel = 0
    Indicator.Parent = Btn

    local IndCorner = Instance.new("UICorner")
    IndCorner.CornerRadius = UDim.new(1, 0)
    IndCorner.Parent = Indicator

    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.new(0, 14, 0, 14)
    Knob.Position = UDim2.new(0, 2, 0.5, -7)
    Knob.BackgroundColor3 = PALETTE.textDim
    Knob.BorderSizePixel = 0
    Knob.Parent = Indicator

    local KnobCorner = Instance.new("UICorner")
    KnobCorner.CornerRadius = UDim.new(1, 0)
    KnobCorner.Parent = Knob

    local state = false

    local function setState(on)
        state = on
        if on then
            TweenService:Create(Indicator, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {BackgroundColor3 = PALETTE.accent}):Play()
            TweenService:Create(Knob, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new(1, -16, 0.5, -7), BackgroundColor3 = PALETTE.text}):Play()
            TweenService:Create(BtnStroke, TweenInfo.new(0.2), {Color = PALETTE.accentHot, Transparency = 0}):Play()
            TweenService:Create(Label, TweenInfo.new(0.2), {TextColor3 = PALETTE.accentHot}):Play()
            TweenService:Create(Dot, TweenInfo.new(0.2), {BackgroundColor3 = PALETTE.accentHot}):Play()
        else
            TweenService:Create(Indicator, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {BackgroundColor3 = Color3.fromRGB(40, 28, 60)}):Play()
            TweenService:Create(Knob, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.InOut), {Position = UDim2.new(0, 2, 0.5, -7), BackgroundColor3 = PALETTE.textDim}):Play()
            TweenService:Create(BtnStroke, TweenInfo.new(0.2), {Color = PALETTE.border, Transparency = 0.55}):Play()
            TweenService:Create(Label, TweenInfo.new(0.2), {TextColor3 = PALETTE.text}):Play()
            TweenService:Create(Dot, TweenInfo.new(0.2), {BackgroundColor3 = PALETTE.accent}):Play()
        end
    end

    Btn.MouseEnter:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
            BackgroundColor3 = Color3.fromRGB(36, 22, 56),
        }):Play()
        TweenService:Create(BtnStroke, TweenInfo.new(0.18), {Transparency = state and 0 or 0.25}):Play()
    end)
    Btn.MouseLeave:Connect(function()
        TweenService:Create(Btn, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {
            BackgroundColor3 = PALETTE.bg2,
        }):Play()
        TweenService:Create(BtnStroke, TweenInfo.new(0.18), {Transparency = state and 0 or 0.55}):Play()
    end)

    Btn.MouseButton1Down:Connect(function()
        if AIM.lockedPlayer then return end
        TweenService:Create(Btn, TweenInfo.new(0.08, Enum.EasingStyle.Quad), {Size = UDim2.new(0.97, 0, 0.94, 0)}):Play()
        TweenService:Create(BtnStroke, TweenInfo.new(0.08), {Thickness = 2.2, Transparency = 0}):Play()
    end)
    Btn.MouseButton1Up:Connect(function()
        if AIM.lockedPlayer then return end
        TweenService:Create(Btn, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 1, 0)}):Play()
        TweenService:Create(BtnStroke, TweenInfo.new(0.18), {Thickness = 1.2, Transparency = state and 0 or 0.55}):Play()
    end)

    Btn.MouseButton1Click:Connect(function()
        if AIM.lockedPlayer then return end
        setState(not state)
        if callback then callback(state) end
    end)

    return {holder = Holder, btn = Btn, label = Label, state = function() return state end, set = setState}
end

local ESP = {
    enabled = false,
    cache = {},
    renderConn = nil,
}

local function createESPObjects()
    local box = Drawing.new("Square")
    box.Thickness = 1.5
    box.Color = PALETTE.accentHot
    box.Filled = false
    box.Transparency = 1
    box.Visible = false

    local name = Drawing.new("Text")
    name.Size = 13
    name.Center = true
    name.Outline = true
    name.OutlineColor = Color3.fromRGB(0, 0, 0)
    name.Color = PALETTE.text
    name.Visible = false

    local dist = Drawing.new("Text")
    dist.Size = 12
    dist.Center = true
    dist.Outline = true
    dist.OutlineColor = Color3.fromRGB(0, 0, 0)
    dist.Color = PALETTE.accentHot
    dist.Visible = false

    local tracer = Drawing.new("Line")
    tracer.Thickness = 1
    tracer.Color = PALETTE.accent
    tracer.Transparency = 0.8
    tracer.Visible = false

    local healthBg = Drawing.new("Square")
    healthBg.Thickness = 1
    healthBg.Color = Color3.fromRGB(30, 20, 40)
    healthBg.Filled = true
    healthBg.Transparency = 1
    healthBg.Visible = false

    local healthFg = Drawing.new("Square")
    healthFg.Thickness = 1
    healthFg.Color = Color3.fromRGB(80, 220, 120)
    healthFg.Filled = true
    healthFg.Transparency = 1
    healthFg.Visible = false

    return {box = box, name = name, dist = dist, tracer = tracer,
            healthBg = healthBg, healthFg = healthFg}
end

local function destroyESPObjects(objs)
    for _, o in pairs(objs) do
        pcall(function() o:Remove() end)
    end
end

local function clearESP()
    for plr, objs in pairs(ESP.cache) do
        destroyESPObjects(objs)
    end
    ESP.cache = {}
end

local function updateESP()
    if not ESP.enabled then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local camPos = cam.CFrame.Position

    for plr, objs in pairs(ESP.cache) do
        if not plr.Parent then
            destroyESPObjects(objs)
            ESP.cache[plr] = nil
        end
    end

    local viewportSize = cam.ViewportSize
    local originX, originY = viewportSize.X / 2, viewportSize.Y

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local char = plr.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local objs = ESP.cache[plr]
                if not objs then
                    objs = createESPObjects()
                    ESP.cache[plr] = objs
                end

                local rootPos = hrp.Position
                local screenPos, onScreen = cam:WorldToViewportPoint(rootPos)
                local headPos = cam:WorldToViewportPoint(rootPos + Vector3.new(0, 3, 0))
                local footPos = cam:WorldToViewportPoint(rootPos - Vector3.new(0, 3, 0))

                if onScreen and screenPos.Z > 0 then
                    local boxHeight = math.abs(headPos.Y - footPos.Y)
                    local boxWidth = boxHeight * 0.55
                    local boxTop = headPos.Y
                    local boxLeft = screenPos.X - boxWidth / 2

                    objs.box.Size = Vector2.new(boxWidth, boxHeight)
                    objs.box.Position = Vector2.new(boxLeft, boxTop)
                    objs.box.Visible = true

                    objs.name.Text = plr.Name
                    objs.name.Position = Vector2.new(screenPos.X, boxTop - 16)
                    objs.name.Visible = true

                    local distVal = (rootPos - camPos).Magnitude
                    objs.dist.Text = string.format("%d studs", math.floor(distVal))
                    objs.dist.Position = Vector2.new(screenPos.X, boxTop + boxHeight + 2)
                    objs.dist.Visible = true

                    objs.tracer.From = Vector2.new(originX, originY)
                    objs.tracer.To = Vector2.new(screenPos.X, boxTop + boxHeight / 2)
                    objs.tracer.Visible = true

                    local pct = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
                    local barH = boxHeight
                    local barW = 3
                    local barX = boxLeft - barW - 3
                    objs.healthBg.Size = Vector2.new(barW, barH)
                    objs.healthBg.Position = Vector2.new(barX, boxTop)
                    objs.healthBg.Visible = true
                    objs.healthFg.Size = Vector2.new(barW, barH * pct)
                    objs.healthFg.Position = Vector2.new(barX, boxTop + barH * (1 - pct))
                    objs.healthFg.Color = Color3.fromRGB(255 * (1 - pct), 220 * pct + 80 * (1 - pct), 100)
                    objs.healthFg.Visible = true

                    if AIM.lockedPlayer == plr then
                        objs.box.Color = PALETTE.lock
                        objs.box.Thickness = 2.5
                        objs.tracer.Color = PALETTE.lock
                    else
                        objs.box.Color = PALETTE.accentHot
                        objs.box.Thickness = 1.5
                        objs.tracer.Color = PALETTE.accent
                    end
                else
                    for _, o in pairs(objs) do
                        if o.Visible ~= nil then o.Visible = false end
                    end
                end
            else
                local objs = ESP.cache[plr]
                if objs then
                    for _, o in pairs(objs) do
                        if o.Visible ~= nil then o.Visible = false end
                    end
                end
            end
        end
    end
end

local function setESP(on)
    ESP.enabled = on
    if on then
        if not ESP.renderConn then
            ESP.renderConn = RunService.RenderStepped:Connect(updateESP)
        end
    else
        if ESP.renderConn then
            ESP.renderConn:Disconnect()
            ESP.renderConn = nil
        end
        clearESP()
    end
end

local aimLockConn = nil
local lockHud = nil

local function makeLockHud()
    if lockHud then return end
    lockHud = Drawing.new("Text")
    lockHud.Size = 14
    lockHud.Center = true
    lockHud.Outline = true
    lockHud.OutlineColor = Color3.fromRGB(0, 0, 0)
    lockHud.Color = PALETTE.lock
    lockHud.Visible = false
end

local function getHeadPosition(plr)
    local char = plr and plr.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local head = char and char:FindFirstChild("Head")
    if head then
        return head.Position
    elseif hrp then
        return hrp.Position + Vector3.new(0, 1.5, 0)
    end
    return nil
end

local function aimTargetValid()
    local p = AIM.lockedPlayer
    if not p or not p.Parent then return false end
    local char = p.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    return getHeadPosition(p) ~= nil
end

local function releaseLock()
    AIM.lockedPlayer = nil
    if lockHud then lockHud.Visible = false end
    if aimLockConn then
        aimLockConn = nil
    end
end

local function aimStep(dt)
    if not AIM.enabled then return end
    if not AIM.lockedPlayer then return end

    if not aimTargetValid() then
        releaseLock()
        return
    end

    local cam = workspace.CurrentCamera
    if not cam then return end

    local targetPos = getHeadPosition(AIM.lockedPlayer)
    if not targetPos then
        releaseLock()
        return
    end

    local ok = pcall(function()
        local camCF = cam.CFrame
        local camPos = camCF.Position

        local delta = targetPos - camPos
        if delta.Magnitude < 0.01 then
            return
        end

        local wantDir = delta.Unit
        if wantDir ~= wantDir then
            return
        end

        local alpha = 1 - math.clamp(AIM.smoothness, 0, 1)
        local currentLook = camCF.LookVector
        if currentLook.Magnitude < 0.01 then
            currentLook = Vector3.new(0, 0, -1)
        end
        local blended = currentLook:Lerp(wantDir, alpha)
        if blended.Magnitude < 0.01 then
            blended = wantDir
        end
        blended = blended.Unit

        local up = Vector3.new(0, 1, 0)
        local newCF = CFrame.lookAt(camPos, camPos + blended, up)

        local lpChar = LocalPlayer.Character
        local lpHead = lpChar and lpChar:FindFirstChild("Head")
        if lpHead then
            local isFirstPerson = (camPos - lpHead.Position).Magnitude < 2
            if isFirstPerson then
                newCF = CFrame.lookAt(lpHead.Position, lpHead.Position + blended, up)
            end
        end

        cam.CFrame = newCF

        if lockHud then
            local sp, on = cam:WorldToViewportPoint(targetPos)
            if on and sp.Z > 0 then
                lockHud.Text = "LOCK: " .. AIM.lockedPlayer.Name
                lockHud.Position = Vector2.new(sp.X, sp.Y - 30)
                lockHud.Visible = true
            else
                lockHud.Visible = false
            end
        end
    end)

    if not ok then
        releaseLock()
    end
end

local function findTargetInFOV()
    local cam = workspace.CurrentCamera
    if not cam then return nil end
    local vp = cam.ViewportSize
    local center = Vector2.new(vp.X / 2, vp.Y / 2)
    local best, bestDist = nil, AIM.fov

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local headPos = getHeadPosition(plr)
            if headPos then
                local sp, on = cam:WorldToViewportPoint(headPos)
                if on and sp.Z > 0 then
                    local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                    if d < bestDist then
                        bestDist = d
                        best = plr
                    end
                end
            end
        end
    end
    return best
end

local function setAimbot(on)
    AIM.enabled = on
    if not on then
        releaseLock()
    end
end

local function startAimLoop()
    if aimLockConn then return end
    RunService:BindToRenderStep(
        "ZyonAimLock",
        Enum.RenderPriority.Camera.Value + 1,
        aimStep
    )
    aimLockConn = true
end

local function stopAimLoop()
    if aimLockConn then
        RunService:UnbindFromRenderStep("ZyonAimLock")
        aimLockConn = nil
    end
end

local function isPanelPoint(pos)
    if not Main.Visible then return false end
    local abs = Main.AbsolutePosition
    local sz = Main.AbsoluteSize
    return pos.X >= abs.X and pos.X <= abs.X + sz.X
       and pos.Y >= abs.Y and pos.Y <= abs.Y + sz.Y
end

UserInputService.InputBegan:Connect(function(input, gpe)
    if AIM.lockedPlayer then
        return
    end

    if gpe then return end

    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        if not AIM.enabled then return end
        if isPanelPoint(input.Position) then return end

        local target = findTargetInFOV()
        if target then
            AIM.lockedPlayer = target
            AIM.lockedAt = tick()
            startAimLoop()
        end
    end
end)

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.X and AIM.lockedPlayer then
        releaseLock()
    end
end)

makeButton("ESP Jogadores", 1, function(state)
    setESP(state)
end)

makeButton("Aimbot (clique trava / X solta)", 2, function(state)
    setAimbot(state)
end)

makeButton("Silent Aim", 3, function(state)
    -- a implementar no próximo build
end)
makeButton("Gun Mods", 4, function(state)
    -- a implementar no próximo build
end)
makeButton("Movement", 5, function(state)
    -- a implementar no próximo build
end)

local dragging, dragInput, dragStart, startPos
Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        if AIM.lockedPlayer then return end
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)
Header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    if AIM.lockedPlayer then return end
    setESP(false)
    setAimbot(false)
    stopAimLoop()
    ScreenGui:Destroy()
end)

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
    end
end)
