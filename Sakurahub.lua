local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Camera = Workspace.CurrentCamera

-- Очистка старых элементов
for _, name in pairs({"SakuraSplash", "SakuraKeyUI", "SakuraHub", "SakuraNotifs", "SakuraFOV", "SakuraMenuToggle", "SakuraFireBtn"}) do
    if PlayerGui:FindFirstChild(name) then PlayerGui[name]:Destroy() end
end

-- ==========================================
-- 1. ЗАСТАВКА С ЛИНИЕЙ ЗАГРУЗКИ
-- ==========================================
local SplashGui = Instance.new("ScreenGui")
SplashGui.Name = "SakuraSplash"
SplashGui.IgnoreGuiInset = true
SplashGui.ResetOnSpawn = false
SplashGui.DisplayOrder = 9999
SplashGui.Parent = PlayerGui

local background = Instance.new("Frame")
background.Size = UDim2.new(1, 0, 1, 0)
background.BackgroundColor3 = Color3.fromRGB(15, 5, 15)
background.BorderSizePixel = 0
background.Parent = SplashGui

local logoContainer = Instance.new("Frame")
logoContainer.Size = UDim2.new(0, 100, 0, 100)
logoContainer.Position = UDim2.new(0.5, -50, 0.5, -100)
logoContainer.BackgroundTransparency = 1
logoContainer.Parent = background

local function createOrb(x, y, color)
    local orb = Instance.new("Frame")
    orb.Size = UDim2.new(0, 45, 0, 45)
    orb.Position = UDim2.new(0, x, 0, y)
    orb.BackgroundColor3 = color
    orb.BorderSizePixel = 0
    local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0.2, 0) corner.Parent = orb
    orb.Parent = logoContainer
    return orb
end

createOrb(0, 0, Color3.fromRGB(255, 105, 180))
createOrb(50, 0, Color3.fromRGB(255, 182, 193))
createOrb(0, 50, Color3.fromRGB(200, 50, 80))
createOrb(50, 50, Color3.fromRGB(255, 105, 180))

local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.new(1, 0, 0, 50)
textLabel.Position = UDim2.new(0, 0, 0.5, 20)
textLabel.BackgroundTransparency = 1
textLabel.Text = "Sakura Hub | Premium"
textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
textLabel.Font = Enum.Font.GothamBold
textLabel.TextSize = 36
textLabel.Parent = background

local percentText = Instance.new("TextLabel")
percentText.Size = UDim2.new(1, 0, 0, 20)
percentText.Position = UDim2.new(0, 0, 0.5, 80)
percentText.BackgroundTransparency = 1
percentText.Text = "0%"
percentText.TextColor3 = Color3.fromRGB(255, 182, 193)
percentText.Font = Enum.Font.Gotham
percentText.TextSize = 14
percentText.Parent = background

local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(0, 300, 0, 10)
barBg.Position = UDim2.new(0.5, -150, 0.5, 110)
barBg.BackgroundColor3 = Color3.fromRGB(30, 15, 25)
barBg.BorderSizePixel = 0
barBg.Parent = background
local barBgCorner = Instance.new("UICorner") barBgCorner.CornerRadius = UDim.new(1, 0) barBgCorner.Parent = barBg

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
barFill.BorderSizePixel = 0
barFill.Parent = barBg
local barFillCorner = Instance.new("UICorner") barFillCorner.CornerRadius = UDim.new(1, 0) barFillCorner.Parent = barFill

task.spawn(function()
    local tween = TweenService:Create(barFill, TweenInfo.new(5, Enum.EasingStyle.Linear), {Size = UDim2.new(1, 0, 1, 0)})
    tween:Play()
    local startTime = tick()
    while tween.PlaybackState == Enum.PlaybackState.Playing do
        local progress = (tick() - startTime) / 5
        percentText.Text = math.floor(progress * 100) .. "%"
        task.wait(0.05)
    end
    percentText.Text = "100%"
    task.wait(0.5)
    
    local fadeInfo = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    TweenService:Create(background, fadeInfo, {BackgroundTransparency = 1}):Play()
    TweenService:Create(textLabel, fadeInfo, {TextTransparency = 1}):Play()
    TweenService:Create(percentText, fadeInfo, {TextTransparency = 1}):Play()
    TweenService:Create(barBg, fadeInfo, {BackgroundTransparency = 1}):Play()
    local fadeLoader = TweenService:Create(barFill, fadeInfo, {BackgroundTransparency = 1})
    fadeLoader:Play()
    fadeLoader.Completed:Wait()
    SplashGui:Destroy()
    ShowKeySystem()
end)

-- ==========================================
-- 2. СИСТЕМА КЛЮЧЕЙ
-- ==========================================
function ShowKeySystem()
    local KeyGui = Instance.new("ScreenGui")
    KeyGui.Name = "SakuraKeyUI"
    KeyGui.ResetOnSpawn = false
    KeyGui.Parent = PlayerGui

    local KeyFrame = Instance.new("Frame")
    KeyFrame.Size = UDim2.new(0, 300, 0, 200)
    KeyFrame.Position = UDim2.new(0.5, -150, 0.5, -100)
    KeyFrame.BackgroundColor3 = Color3.fromRGB(35, 15, 25)
    KeyFrame.BorderSizePixel = 0
    KeyFrame.Parent = KeyGui
    local KeyCorner = Instance.new("UICorner") KeyCorner.CornerRadius = UDim.new(0, 10) KeyCorner.Parent = KeyFrame
    local KeyStroke = Instance.new("UIStroke") KeyStroke.Color = Color3.fromRGB(255, 105, 180) KeyStroke.Thickness = 2 KeyStroke.Parent = KeyFrame

    local KeyTitle = Instance.new("TextLabel")
    KeyTitle.Size = UDim2.new(1, 0, 0, 50)
    KeyTitle.BackgroundTransparency = 1
    KeyTitle.Text = "🌸 Sakura Hub | Key System"
    KeyTitle.TextColor3 = Color3.fromRGB(255, 182, 193)
    KeyTitle.Font = Enum.Font.GothamBold
    KeyTitle.TextSize = 16
    KeyTitle.Parent = KeyFrame

    local KeyBox = Instance.new("TextBox")
    KeyBox.Size = UDim2.new(0, 260, 0, 40)
    KeyBox.Position = UDim2.new(0.5, -130, 0, 70)
    KeyBox.BackgroundColor3 = Color3.fromRGB(20, 10, 20)
    KeyBox.Text = ""
    KeyBox.PlaceholderText = "Введите ключ..."
    KeyBox.Font = Enum.Font.Gotham
    KeyBox.TextSize = 14
    KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    KeyBox.Parent = KeyFrame
    local BoxCorner = Instance.new("UICorner") BoxCorner.CornerRadius = UDim.new(0, 6) BoxCorner.Parent = KeyBox

    local CheckBtn = Instance.new("TextButton")
    CheckBtn.Size = UDim2.new(0, 260, 0, 40)
    CheckBtn.Position = UDim2.new(0.5, -130, 0, 130)
    CheckBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
    CheckBtn.Text = "Проверить ключ"
    CheckBtn.Font = Enum.Font.GothamBold
    CheckBtn.TextSize = 14
    CheckBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    CheckBtn.Parent = KeyFrame
    local CheckCorner = Instance.new("UICorner") CheckCorner.CornerRadius = UDim.new(0, 6) CheckCorner.Parent = CheckBtn

    local ErrorLabel = Instance.new("TextLabel")
    ErrorLabel.Size = UDim2.new(1, 0, 0, 20)
    ErrorLabel.Position = UDim2.new(0, 0, 1, -25)
    ErrorLabel.BackgroundTransparency = 1
    ErrorLabel.Text = ""
    ErrorLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
    ErrorLabel.Font = Enum.Font.Gotham
    ErrorLabel.TextSize = 12
    ErrorLabel.Parent = KeyFrame

    CheckBtn.MouseButton1Click:Connect(function()
        if KeyBox.Text == "123" then
            ErrorLabel.Text = "✅ Ключ верный!"
            ErrorLabel.TextColor3 = Color3.fromRGB(50, 255, 50)
            task.wait(1)
            KeyGui:Destroy()
            LoadMainScript()
        else
            ErrorLabel.Text = "❌ Неверный ключ! Попробуй 123."
            ErrorLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
            KeyBox.Text = ""
        end
    end)
end

-- ==========================================
-- 3. УВЕДОМЛЕНИЯ
-- ==========================================
function LoadMainScript()
    local NotifGui = Instance.new("ScreenGui")
    NotifGui.Name = "SakuraNotifs"
    NotifGui.ResetOnSpawn = false
    NotifGui.Parent = PlayerGui

    local NotifContainer = Instance.new("Frame")
    NotifContainer.Size = UDim2.new(0, 250, 1, -20)
    NotifContainer.Position = UDim2.new(1, -270, 0, 20)
    NotifContainer.BackgroundTransparency = 1
    NotifContainer.Parent = NotifGui

    local NotifLayout = Instance.new("UIListLayout")
    NotifLayout.Parent = NotifContainer
    NotifLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
    NotifLayout.Padding = UDim.new(0, 10)

    function SendNotif(title, text)
        task.spawn(function()
            local notif = Instance.new("Frame")
            notif.Size = UDim2.new(1, 0, 0, 60)
            notif.BackgroundColor3 = Color3.fromRGB(40, 20, 30)
            notif.BorderSizePixel = 0
            notif.Parent = NotifContainer
            
            local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 8) corner.Parent = notif
            local stroke = Instance.new("UIStroke") stroke.Color = Color3.fromRGB(255, 182, 193) stroke.Thickness = 1.5 stroke.Parent = notif
            
            local titleLabel = Instance.new("TextLabel")
            titleLabel.Size = UDim2.new(1, -20, 0, 20) titleLabel.Position = UDim2.new(0, 10, 0, 5)
            titleLabel.BackgroundTransparency = 1 titleLabel.Text = "🌸 " .. title titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            titleLabel.Font = Enum.Font.GothamBold titleLabel.TextSize = 14 titleLabel.TextXAlignment = Enum.TextXAlignment.Left titleLabel.Parent = notif
            
            local textLabel = Instance.new("TextLabel")
            textLabel.Size = UDim2.new(1, -20, 1, -25) textLabel.Position = UDim2.new(0, 10, 0, 25)
            textLabel.BackgroundTransparency = 1 textLabel.Text = text textLabel.TextColor3 = Color3.fromRGB(230, 200, 210)
            textLabel.Font = Enum.Font.Gotham textLabel.TextSize = 12 textLabel.TextXAlignment = Enum.TextXAlignment.Left textLabel.TextWrapped = true textLabel.Parent = notif

            notif.Position = UDim2.new(1, 50, 0, 0)
            TweenService:Create(notif, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2.new(1, 0, 0, 0)}):Play()
            task.wait(4)
            TweenService:Create(notif, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {Position = UDim2.new(1, 50, 0, 0)}):Play()
            task.wait(0.5)
            notif:Destroy()
        end)
    end

    SendNotif("Sakura Hub", "Premium загружен! 🌸")
    LoadUI()
end

-- ==========================================
-- 4. МЕНЮ И КНОПКИ
-- ==========================================
function LoadUI()
    local ToggleGui = Instance.new("ScreenGui")
    ToggleGui.Name = "SakuraMenuToggle"
    ToggleGui.ResetOnSpawn = false
    ToggleGui.Parent = PlayerGui

    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Size = UDim2.new(0, 60, 0, 60)
    ToggleBtn.Position = UDim2.new(0, 20, 0.5, -30)
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(40, 20, 30)
    ToggleBtn.Text = "🌸"
    ToggleBtn.TextSize = 30
    ToggleBtn.Parent = ToggleGui
    local ToggleCorner = Instance.new("UICorner") ToggleCorner.CornerRadius = UDim.new(1, 0) ToggleCorner.Parent = ToggleBtn
    local ToggleStroke = Instance.new("UIStroke") ToggleStroke.Color = Color3.fromRGB(255, 105, 180) ToggleStroke.Thickness = 2 ToggleStroke.Parent = ToggleBtn

    local HubGui = Instance.new("ScreenGui")
    HubGui.Name = "SakuraHub"
    HubGui.ResetOnSpawn = false
    HubGui.Parent = PlayerGui

    local PetalsFolder = Instance.new("Folder") PetalsFolder.Name = "Petals" PetalsFolder.Parent = HubGui

    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 400, 0, 400)
    MainFrame.Position = UDim2.new(0.5, -200, 0.5, -200)
    MainFrame.BackgroundColor3 = Color3.fromRGB(35, 15, 25)
    MainFrame.BorderSizePixel = 0
    MainFrame.Parent = HubGui
    local MainCorner = Instance.new("UICorner") MainCorner.CornerRadius = UDim.new(0, 10) MainCorner.Parent = MainFrame
    local MainStroke = Instance.new("UIStroke") MainStroke.Color = Color3.fromRGB(255, 105, 180) MainStroke.Thickness = 1.5 MainStroke.Parent = MainFrame

    local TopBar = Instance.new("Frame") TopBar.Size = UDim2.new(1, 0, 0, 40) TopBar.BackgroundColor3 = Color3.fromRGB(25, 10, 20) TopBar.BorderSizePixel = 0 TopBar.Parent = MainFrame
    local TopCorner = Instance.new("UICorner") TopCorner.CornerRadius = UDim.new(0, 10) TopCorner.Parent = TopBar
    local Title = Instance.new("TextLabel") Title.Size = UDim2.new(1, -80, 1, 0) Title.Position = UDim2.new(0, 15, 0, 0) Title.BackgroundTransparency = 1 Title.Text = "🌸 Sakura Hub | Premium" Title.TextColor3 = Color3.fromRGB(255, 182, 193) Title.Font = Enum.Font.GothamBold Title.TextSize = 15 Title.TextXAlignment = Enum.TextXAlignment.Left Title.Parent = TopBar

    local HideBtn = Instance.new("TextButton") HideBtn.Size = UDim2.new(0, 30, 0, 30) HideBtn.Position = UDim2.new(1, -35, 0, 5) HideBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 80) HideBtn.Text = "✕" HideBtn.Font = Enum.Font.GothamBold HideBtn.TextSize = 14 HideBtn.TextColor3 = Color3.fromRGB(255, 255, 255) HideBtn.Parent = TopBar
    local HideCorner = Instance.new("UICorner") HideCorner.CornerRadius = UDim.new(0, 6) HideCorner.Parent = HideBtn

    local isMenuVisible = true
    local function ToggleMenu()
        isMenuVisible = not isMenuVisible
        MainFrame.Visible = isMenuVisible
    end
    HideBtn.MouseButton1Click:Connect(ToggleMenu)
    ToggleBtn.MouseButton1Click:Connect(ToggleMenu)

    task.spawn(function()
        while HubGui.Parent do
            if isMenuVisible then
                local petal = Instance.new("TextLabel")
                petal.Size = UDim2.new(0, 15, 0, 15) petal.Position = UDim2.new(math.random(0, 100) / 100, 0, 0, -20)
                petal.BackgroundTransparency = 1 petal.Text = "🌸" petal.TextTransparency = 0.5 petal.TextSize = math.random(10, 20)
                petal.Parent = PetalsFolder
                local endPos = UDim2.new(petal.Position.X.Scale + (math.random(-20, 20)/100), 0, 1.2, 0)
                local tween = TweenService:Create(petal, TweenInfo.new(math.random(5, 10), Enum.EasingStyle.Linear), {Position = endPos, Rotation = math.random(0, 360)})
                tween:Play() tween.Completed:Connect(function() petal:Destroy() end)
            end
            task.wait(0.2)
        end
    end)

    local ContentArea = Instance.new("Frame") ContentArea.Size = UDim2.new(1, -20, 1, -50) ContentArea.Position = UDim2.new(0, 10, 0, 45) ContentArea.BackgroundTransparency = 1 ContentArea.Parent = MainFrame
    local Layout = Instance.new("UIListLayout") Layout.Parent = ContentArea Layout.Padding = UDim.new(0, 8) Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

    local function CreateToggle(text, callback)
        local toggle = Instance.new("TextButton") toggle.Size = UDim2.new(0, 360, 0, 40) toggle.BackgroundColor3 = Color3.fromRGB(45, 20, 35) toggle.Text = text .. ": OFF" toggle.Font = Enum.Font.Gotham toggle.TextSize = 14 toggle.TextColor3 = Color3.fromRGB(255, 255, 255) toggle.Parent = ContentArea
        local corner = Instance.new("UICorner") corner.CornerRadius = UDim.new(0, 8) corner.Parent = toggle
        local state = false
        toggle.MouseButton1Click:Connect(function()
            state = not state
            if state then toggle.Text = text .. ": ON" toggle.BackgroundColor3 = Color3.fromRGB(255, 105, 180) SendNotif(text, "Включено ✨")
            else toggle.Text = text .. ": OFF" toggle.BackgroundColor3 = Color3.fromRGB(45, 20, 35) SendNotif(text, "Выключено") end
            callback(state)
        end)
    end

    -- FOV
    local FovGui = Instance.new("ScreenGui") FovGui.Name = "SakuraFOV" FovGui.ResetOnSpawn = false FovGui.Parent = PlayerGui
    local FovCircle = Instance.new("Frame") FovCircle.Size = UDim2.new(0, 150, 0, 150) FovCircle.Position = UDim2.new(0.5, -75, 0.5, -75) FovCircle.BackgroundTransparency = 1 FovCircle.Visible = false FovCircle.Parent = FovGui
    local FovCorner = Instance.new("UICorner") FovCorner.CornerRadius = UDim.new(1, 0) FovCorner.Parent = FovCircle
    local FovStroke = Instance.new("UIStroke") FovStroke.Color = Color3.fromRGB(255, 105, 180) FovStroke.Thickness = 1.5 FovStroke.Transparency = 0.5 FovStroke.Parent = FovCircle

    -- Слайдер FOV
    local SliderFrame = Instance.new("Frame") SliderFrame.Size = UDim2.new(0, 360, 0, 40) SliderFrame.BackgroundColor3 = Color3.fromRGB(45, 20, 35) SliderFrame.Parent = ContentArea
    local SliderCorner = Instance.new("UICorner") SliderCorner.CornerRadius = UDim.new(0, 8) SliderCorner.Parent = SliderFrame
    local SliderText = Instance.new("TextLabel") SliderText.Size = UDim2.new(1, -20, 1, 0) SliderText.Position = UDim2.new(0, 10, 0, 0) SliderText.BackgroundTransparency = 1 SliderText.Text = "FOV: 150" SliderText.TextColor3 = Color3.fromRGB(255, 255, 255) SliderText.Font = Enum.Font.Gotham SliderText.TextSize = 14 SliderText.TextXAlignment = Enum.TextXAlignment.Left SliderText.Parent = SliderFrame
    
    local FOV_RADIUS = 150
    local SliderBtn = Instance.new("TextButton") SliderBtn.Size = UDim2.new(0, 20, 0, 20) SliderBtn.Position = UDim2.new(0.5, 0, 0.5, -10) SliderBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180) SliderBtn.Text = "" SliderBtn.Parent = SliderFrame
    local SliderBtnCorner = Instance.new("UICorner") SliderBtnCorner.CornerRadius = UDim.new(1, 0) SliderBtnCorner.Parent = SliderBtn

    local slDraging, slDragInput, slMousePos, slFramePos
    SliderBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            slDraging = true slMousePos = input.Position slFramePos = SliderBtn.Position
            input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then slDraging = false end end)
        end
    end)
    SliderBtn.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then slDragInput = input end end)
    UserInputService.InputChanged:Connect(function(input)
        if input == slDragInput and slDraging then
            local x = math.clamp(input.Position.X - SliderFrame.AbsolutePosition.X, 10, 340)
            SliderBtn.Position = UDim2.new(0, x - 10, 0.5, -10)
            local fov = math.floor(((x - 10) / 330) * 450) + 50
            FOV_RADIUS = fov
            SliderText.Text = "FOV: " .. fov
            FovCircle.Size = UDim2.new(0, fov, 0, fov)
            FovCircle.Position = UDim2.new(0.5, -fov/2, 0.5, -fov/2)
        end
    end)

    -- Логика
    _G.Sakura_Aimbot = false
    _G.Sakura_Trigger = false
    _G.Sakura_ESP = false
    _G.Sakura_Heads = false
    _G.Sakura_Spin = false
    _G.Sakura_Bhop = false

    CreateToggle("🌸 Aimbot (FOV)", function(state) _G.Sakura_Aimbot = state FovCircle.Visible = state end)
    CreateToggle("🌸 Triggerbot (Авто-выстрел)", function(state) _G.Sakura_Trigger = state end)
    CreateToggle("🌸 ESP", function(state) _G.Sakura_ESP = state end)
    CreateToggle("🌸 Big Heads", function(state) _G.Sakura_Heads = state end)
    CreateToggle("🌸 Spinbot", function(state) _G.Sakura_Spin = state end)
    CreateToggle("🌸 Bunny Hop", function(state) _G.Sakura_Bhop = state end)

    local function getTarget()
        local closestTarget = nil
        local shortestDistance = FOV_RADIUS
        local centerScreen = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") and player.Character:FindFirstChild("Humanoid") then
                if player.Character.Humanoid.Health > 0 then
                    local pos, onScreen = Camera:WorldToViewportPoint(player.Character.Head.Position)
                    if onScreen then
                        local rayParams = RaycastParams.new() rayParams.FilterDescendantsInstances = {LocalPlayer.Character} rayParams.FilterType = Enum.RaycastFilterType.Blacklist
                        local direction = (player.Character.Head.Position - Camera.CFrame.Position)
                        local rayResult = Workspace:Raycast(Camera.CFrame.Position, direction, rayParams)
                        if not rayResult or rayResult.Instance:IsDescendantOf(player.Character) then
                            local distance = (Vector2.new(pos.X, pos.Y) - centerScreen).Magnitude
                            if distance < shortestDistance then shortestDistance = distance closestTarget = player.Character.Head end
                        end
                    end
                end
            end
        end
        return closestTarget
    end

    RunService.RenderStepped:Connect(function()
        -- AIMBOT
        if _G.Sakura_Aimbot and (_G.SakuraFiring or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)) then
            local target = getTarget()
            if target then Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, target.Position), 0.9) end
        end
        
        -- TRIGGERBOT
        if _G.Sakura_Trigger then
            local target = getTarget()
            if target then
                mouse1click() -- Авто-выстрел
            end
        end
        
        -- SPINBOT
        if _G.Sakura_Spin then
            local char = LocalPlayer.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                char.HumanoidRootPart.CFrame = char.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(30), 0)
            end
        end
        
        -- ESP & BIG HEADS
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Humanoid") then
                if player.Character.Humanoid.Health > 0 then
                    local char = player.Character
                    if _G.Sakura_ESP then
                        local hl = char:FindFirstChild("SakuraESP")
                        if not hl then hl = Instance.new("Highlight") hl.Name = "SakuraESP" hl.FillColor = Color3.fromRGB(255, 0, 0) hl.FillTransparency = 0.3 hl.OutlineColor = Color3.fromRGB(255, 255, 255) hl.OutlineTransparency = 0 hl.Parent = char end
                    else
                        if char:FindFirstChild("SakuraESP") then char.SakuraESP:Destroy() end
                    end
                    
                    local head = char:FindFirstChild("Head")
                    if head then
                        if _G.Sakura_Heads then
                            if not head:FindFirstChild("SakuraHitbox") then
                                local hitbox = Instance.new("Part") hitbox.Name = "SakuraHitbox" hitbox.Size = Vector3.new(5, 5, 5) hitbox.Transparency = 1 hitbox.CanCollide = false hitbox.Massless = true hitbox.Parent = head
                                local weld = Instance.new("WeldConstraint") weld.Part0 = head weld.Part1 = hitbox weld.Parent = hitbox
                            end
                        else
                            if head:FindFirstChild("SakuraHitbox") then head.SakuraHitbox:Destroy() end
                        end
                    end
                end
            end
        end
    end)

    -- BUNNY HOP
    UserInputService.JumpRequest:Connect(function()
        if _G.Sakura_Bhop then
            local char = LocalPlayer.Character
            if char and char:FindFirstChild("Humanoid") then
                char.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end)
end
