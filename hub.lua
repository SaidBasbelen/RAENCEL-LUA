-- RAENCEL OFFLINE HUB v15 - PART 1: CORE ESP ENGINE
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

_G.Settings = {
    WallhacksEnabled = false,
    FillColor = Color3.fromRGB(255, 0, 100),
    OutlineColor = Color3.fromRGB(255, 255, 255)
}
_G.ActiveEffects = {}

local function createAdvancedBox(character)
    local boxFolder = Instance.new("Folder")
    boxFolder.Name = "RaencelBoxStructure"
    local parts = {}
    for i = 1, 12 do
        local p = Instance.new("Part")
        p.Anchored = true; p.CanCollide = false; p.CastShadow = false
        p.Material = Enum.Material.ForceField; p.Color = _G.Settings.OutlineColor
        p.Transparency = 1; p.Size = Vector3.new(0.1, 0.1, 0.1)
        p.Parent = boxFolder
        table.insert(parts, p)
    end
    boxFolder.Parent = character
    return boxFolder, parts
end

local function updateBoxPositions(character, parts)
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp or not _G.Settings.WallhacksEnabled then 
        for _, p in ipairs(parts) do p.Transparency = 1 end
        return 
    end
    local size = Vector3.new(4, 5, 2.5)
    local cframe = hrp.CFrame
    local x, y, z = size.X/2, size.Y/2, size.Z/2
    local corners = {
        cframe * Vector3.new(-x, y, -z), cframe * Vector3.new(x, y, -z),
        cframe * Vector3.new(x, -y, -z), cframe * Vector3.new(-x, -y, -z),
        cframe * Vector3.new(-x, y, z), cframe * Vector3.new(x, y, z),
        cframe * Vector3.new(x, -y, z), cframe * Vector3.new(-x, -y, z)
    }
    local lines = {
        {corners, corners}, {corners, corners}, {corners, corners}, {corners, corners},
        {corners, corners}, {corners, corners}, {corners, corners}, {corners, corners},
        {corners, corners}, {corners, corners}, {corners, corners}, {corners, corners}
    }
    for i, line in ipairs(lines) do
        local p1, p2 = line, line
        local part = parts[i]
        if part then
            part.Transparency = 0
            part.Size = Vector3.new(0.15, 0.15, (p1 - p2).Magnitude)
            part.CFrame = CFrame.lookAt((p1 + p2) / 2, p2)
        end
    end
end

_G.RegisterPlayer = function(player)
    if player == LocalPlayer then return end
    local function onCharacterAdded(character)
        if not character then return end
        player:FindFirstChildOfClass("Humanoid")
        task.wait(0.2)
        if _G.ActiveEffects[player] then
            pcall(function() _G.ActiveEffects[player].Highlight:Destroy() end)
            pcall(function() _G.ActiveEffects[player].BoxFolder:Destroy() end)
        end
        _G.ActiveEffects[player] = {}
        local highlight = Instance.new("Highlight")
        highlight.Name = "RaencelChams_Core"
        highlight.FillColor = _G.Settings.FillColor
        highlight.OutlineColor = _G.Settings.OutlineColor
        highlight.FillTransparency = 0.4; highlight.OutlineTransparency = 0
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.Enabled = _G.Settings.WallhacksEnabled
        highlight.Adornee = character; highlight.Parent = character
        _G.ActiveEffects[player].Highlight = highlight
        local boxFolder, parts = createAdvancedBox(character)
        _G.ActiveEffects[player].BoxFolder = boxFolder
        _G.ActiveEffects[player].BoxParts = parts
    end
    player.CharacterAdded:Connect(onCharacterAdded)
    if player.Character then task.spawn(onCharacterAdded, player.Character) end
end

RunService.RenderStepped:Connect(function()
    for player, effects in pairs(_G.ActiveEffects) do
        if player.Character and effects.BoxParts and _G.Settings.WallhacksEnabled then
            updateBoxPositions(player.Character, effects.BoxParts)
        end
    end
end)
for _, p in ipairs(Players:GetPlayers()) do _G.RegisterPlayer(p) end
Players.PlayerAdded:Connect(_G.RegisterPlayer)
Players.PlayerRemoving:Connect(function(p) if _G.ActiveEffects[p] then _G.ActiveEffects[p] = nil end end)
-- RAENCEL OFFLINE HUB v15 - PART 2: MAX EXPLOITS PACK
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RaencelOfflineHub_v15"
ScreenGui.ResetOnSpawn = false
pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 420, 0, 540) -- Alanı genişlettik kanka
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -270)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.Active = true; MainFrame.Draggable = true; MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12); UICorner.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 45); TitleLabel.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
TitleLabel.TextColor3 = Color3.fromRGB(0, 255, 150); TitleLabel.Text = "  RAENCEL OFFLINE MEGA HUB v15"
TitleLabel.Font = Enum.Font.SourceSansBold; TitleLabel.TextSize = 18
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left; TitleLabel.BorderSizePixel = 0; TitleLabel.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12); TitleCorner.Parent = TitleLabel

local ButtonContainer = Instance.new("ScrollingFrame")
ButtonContainer.Size = UDim2.new(1, -20, 1, -65); ButtonContainer.Position = UDim2.new(0, 10, 0, 55)
ButtonContainer.BackgroundColor3 = Color3.fromRGB(12, 12, 16); ButtonContainer.BorderSizePixel = 0
ButtonContainer.CanvasSize = UDim2.new(0, 0, 0, 780); ButtonContainer.ScrollBarThickness = 6; ButtonContainer.Parent = MainFrame

local DisplayCorner = Instance.new("UICorner")
DisplayCorner.CornerRadius = UDim.new(0, 6); DisplayCorner.Parent = ButtonContainer

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Parent = ButtonContainer; UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder; UIListLayout.Padding = UDim.new(0, 10)

local function CreateOfflineButton(name, description, callback)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, -10, 0, 70); Frame.BackgroundColor3 = Color3.fromRGB(28, 28, 35); Frame.Parent = ButtonContainer
    local FrameCorner = Instance.new("UICorner")
    FrameCorner.CornerRadius = UDim.new(0, 6); FrameCorner.Parent = Frame
    local NameLabel = Instance.new("TextLabel")
    NameLabel.Size = UDim2.new(1, -110, 0, 30); NameLabel.Position = UDim2.new(0, 10, 0, 5); NameLabel.BackgroundTransparency = 1
    NameLabel.TextColor3 = Color3.fromRGB(255, 255, 255); NameLabel.Text = name; NameLabel.Font = Enum.Font.SourceSansBold; NameLabel.TextSize = 16; NameLabel.TextXAlignment = Enum.TextXAlignment.Left; NameLabel.Parent = Frame
    local DescLabel = Instance.new("TextLabel")
    DescLabel.Size = UDim2.new(1, -110, 0, 30); DescLabel.Position = UDim2.new(0, 10, 0, 30); DescLabel.BackgroundTransparency = 1
    DescLabel.TextColor3 = Color3.fromRGB(150, 150, 160); DescLabel.Text = description; DescLabel.Font = Enum.Font.SourceSansItalic; DescLabel.TextSize = 13; DescLabel.TextXAlignment = Enum.TextXAlignment.Left; DescLabel.Parent = Frame
    local ExecBtn = Instance.new("TextButton")
    ExecBtn.Size = UDim2.new(0, 90, 0, 40); ExecBtn.Position = UDim2.new(1, -100, 0, 15); ExecBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    ExecBtn.TextColor3 = Color3.fromRGB(230, 230, 230); ExecBtn.Text = "AKTİF ET"; ExecBtn.Font = Enum.Font.SourceSansBold; ExecBtn.TextSize = 14; ExecBtn.Parent = Frame
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 6); BtnCorner.Parent = ExecBtn
    local active = false
    ExecBtn.MouseButton1Click:Connect(function()
        active = not active
        if active then ExecBtn.Text = "KAPAT"; ExecBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 100); task.spawn(function() callback(true) end)
        else ExecBtn.Text = "AKTİF ET"; ExecBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35); task.spawn(function() callback(false) end) end
    end)
end

-- 1. RAENCEL WALLHACKS (Şalter)
CreateOfflineButton("RAENCEL WALLHACKS", "Chams ve 3D Box ESP sistemini tek tikla acar.", function(toggle)
    if _G.Settings then _G.Settings.WallhacksEnabled = toggle end
    if _G.ActiveEffects then
        for _, effects in pairs(_G.ActiveEffects) do
            if effects.Highlight and effects.Highlight.Parent then effects.Highlight.Enabled = toggle end
            if not toggle and effects.BoxParts then for _, p in ipairs(effects.BoxParts) do p.Transparency = 1 end end
        end
    end
end)

-- 2. INFINITE YIELD ENTEGRASYONU (Solara Kararlı Sürüm)
CreateOfflineButton("Infinite Yield Admin", "Yuzlerce hile komutunu iceren harici paneli yukler.", function(toggle)
    if toggle then
        -- Solara'nın doğrudan okuyabildiği resmi ham kod yedekleme protokolü
        pcall(function()
            loadstring(game:HttpGet("https://githubusercontent.com"))()
        end)
    end
end)

-- 3. DARK DEX EXPLORER V3
CreateOfflineButton("Dark Dex Explorer", "Oyunun tum dosya ve harita yapisini acan panel.", function(toggle)
    if toggle then
        pcall(function()
            loadstring(game:HttpGet("https://githubusercontent.com"))()
        end)
    end
end)

-- 4. EVRENSEL AIMBOT (Lock-On)
local cam = workspace.CurrentCamera
local aimbotActive = false
CreateOfflineButton("Universal Aimbot", "Kamerayi en yakin oyuncunun kafasina kilitler.", function(toggle)
    aimbotActive = toggle
    task.spawn(function()
        while aimbotActive do
            local closestPlayer = nil
            local shortestDistance = math.huge
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
                    local pos, onScreen = cam:WorldToViewportPoint(player.Character.HumanoidRootPart.Position)
                    if onScreen then
                        local mousePos = UserInputService:GetMouseLocation()
                        local dist = (Vector2.new(pos.X, pos.Y) - mousePos).Magnitude
                        if dist < shortestDistance then
                            closestPlayer = player
                            shortestDistance = dist
                        end
                    end
                end
            end
            if closestPlayer and closestPlayer.Character and closestPlayer.Character:FindFirstChild("Head") then
                cam.CFrame = CFrame.lookAt(cam.CFrame.Position, closestPlayer.Character.Head.Position)
            end
            task.wait()
        end
    end)
end)

-- 5. SÜPER HIZ (Speed)
CreateOfflineButton("Süper Hız (Speed)", "Karakterin kosma hizini 100 yapar.", function(toggle)
    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local hum = char:WaitForChild("Humanoid")
    if toggle then _G.SpeedLoop = true
        task.spawn(function() while _G.SpeedLoop do if hum then hum.WalkSpeed = 100 end; task.wait() end end)
    else _G.SpeedLoop = false; if hum then hum.WalkSpeed = 16 end end
end)

-- 6. SÜPER ZIPLAMA (Jump)
CreateOfflineButton("Süper Zıplama", "Karakterin ziplama gucunu arttirir.", function(toggle)
    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local hum = char:WaitForChild("Humanoid")
    if toggle then if hum then hum.JumpPower = 150 end else if hum then hum.JumpPower = 50 end end
end)

-- 7. UÇMA MODU (Fly)
local flying, speed, keys = false, 50, {w = false, s = false}
CreateOfflineButton("Uçma Modu (Fly)", "W/S tuslariyla kameranin baktigi yone ucarsin.", function(toggle)
    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local root = char:WaitForChild("HumanoidRootPart")
    if toggle then flying = true
        local bg = Instance.new("BodyGyro", root); bg.P = 9e4; bg.maxTorque = Vector3.new(9e9, 9e9, 9e9); bg.cframe = root.CFrame
        local bv = Instance.new("BodyVelocity", root); bv.velocity = Vector3.new(0, 0.1, 0); bv.maxForce = Vector3.new(9e9, 9e9, 9e9)
        task.spawn(function() while flying do bg.cframe = workspace.CurrentCamera.CFrame; local velocity = Vector3.new(0, 0, 0)
            if keys.w then velocity = velocity + workspace.CurrentCamera.CFrame.LookVector end
            if keys.s then velocity = velocity - workspace.CurrentCamera.CFrame.LookVector end
            bv.velocity = velocity * speed; task.wait() end; bg:Destroy(); bv:Destroy() end)
    else flying = false end
end)

UserInputService.InputBegan:Connect(function(i, gpe) if gpe then return end
    if i.KeyCode == Enum.KeyCode.W then keys.w = true elseif i.KeyCode == Enum.KeyCode.S then keys.s = true end end)
UserInputService.InputEnded:Connect(function(i)
    if i.KeyCode == Enum.KeyCode.W then keys.w = false elseif i.KeyCode == Enum.KeyCode.S then keys.s = false end end)

-- 8. ANINDA YENİDEN DOĞMA (Instant Respawn)
CreateOfflineButton("Anında Respawn", "Karakteri silip haritada saniyede yeniden dogurur.", function(toggle)
    if toggle then
        local char = LocalPlayer.Character
        if char then char:BreakJoints() end
    end
end)

-- PANEL GİZLEME / GÖSTERME (Sağ Shift)
local isVisible = true
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Enum.KeyCode.RightShift then isVisible = not isVisible; MainFrame.Visible = isVisible end
end)
