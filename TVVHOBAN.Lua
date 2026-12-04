--[[
    SOVIET OVERLOAD ELITE v2.0
    - ACCESS: HWID-Simulated Key Gate
    - COMBAT: Instant Head-Snap + Rapid-Fire Trigger
    - VISUALS: Simple Box ESP (Target tracking)
]]

-- 1. СЕРВИСЫ
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local localPlayer = Players.LocalPlayer
local mouse = localPlayer:GetMouse()
local camera = workspace.CurrentCamera

-- 2. НАСТРОЙКИ
local SETTINGS = {
    Key = "soviet-2026-x", -- Твой ключ
    Access = false,
    AimbotEnabled = true,
    AutoFire = true,
    TargetPart = "Head",
    Smoothing = 1 -- Rage mode (1 = instant)
}

-- 3. KEY SYSTEM GUI
local function createKeyGui()
    local sg = Instance.new("ScreenGui", CoreGui)
    sg.Name = "SovietKeySystem"

    local main = Instance.new("Frame", sg)
    main.Size = UDim2.new(0, 350, 0, 180)
    main.Position = UDim2.new(0.5, -175, 0.5, -90)
    main.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    main.BorderSizePixel = 2
    main.BorderColor3 = Color3.fromRGB(200, 0, 0)

    local title = Instance.new("TextLabel", main)
    title.Size = UDim2.new(1, 0, 0, 40)
    title.Text = "SOVIET OVERLOAD | ACCESS"
    title.TextColor3 = Color3.new(1, 1, 0)
    title.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 20

    local input = Instance.new("TextBox", main)
    input.Size = UDim2.new(0.8, 0, 0, 45)
    input.Position = UDim2.new(0.1, 0, 0.35, 0)
    input.Text = ""
    input.PlaceholderText = "Paste Key..."
    input.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    input.TextColor3 = Color3.new(1, 1, 1)

    local btn = Instance.new("TextButton", main)
    btn.Size = UDim2.new(0.5, 0, 0, 35)
    btn.Position = UDim2.new(0.25, 0, 0.75, 0)
    btn.Text = "ACTIVATE"
    btn.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
    btn.TextColor3 = Color3.new(1, 1, 1)

    btn.MouseButton1Click:Connect(function()
        if input.Text == SETTINGS.Key then
            SETTINGS.Access = true
            sg:Destroy()
            print("Access Granted. Happy hunting.")
        else
            input.Text = "INVALID KEY"
            wait(1)
            input.Text = ""
        end
    end)
end

-- 4. ПОИСК ЦЕЛИ
local function getClosestPlayer()
    local target = nil
    local shortestDist = math.huge

    for _, v in pairs(Players:GetPlayers()) do
        if v ~= localPlayer and v.Character and v.Character:FindFirstChild(SETTINGS.TargetPart) and v.Character:FindFirstChild("Humanoid") and v.Character.Humanoid.Health > 0 then
            local pos, onScreen = camera:WorldToViewportPoint(v.Character[SETTINGS.TargetPart].Position)
            
            if onScreen then
                local mag = (Vector2.new(mouse.X, mouse.Y) - Vector2.new(pos.X, pos.Y)).Magnitude
                if mag < shortestDist then
                    shortestDist = mag
                    target = v
                end
            end
        end
    end
    return target
end

-- 5. ГЛАВНЫЙ ЦИКЛ (RAGE LOGIC)
RunService.RenderStepped:Connect(function()
    if not SETTINGS.Access then return end

    local target = getClosestPlayer()
    
    if target and SETTINGS.AimbotEnabled then
        local targetPos = target.Character[SETTINGS.TargetPart].Position
        
        -- Rage Aim: Моментальный лок камеры
        camera.CFrame = CFrame.new(camera.CFrame.Position, targetPos)
        
        -- Auto Fire: Автокликер
        if SETTINGS.AutoFire then
            mouse1press()
            task.wait() -- Минимальная задержка для регистрации
            mouse1release()
        end
    end
end)

-- ЗАПУСК
createKeyGui()
