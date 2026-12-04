--[[
    SOVIET OVERLOAD: HORNY EDITION v3.0
    - COMBAT: Toggleable Rage Aimbot & ESP
    - 18+: R-15/R-6 Taboo Animation Player (Client-Sided)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local localPlayer = Players.LocalPlayer
local mouse = localPlayer:GetMouse()
local camera = workspace.CurrentCamera

local SETTINGS = {
    Aimbot = false,
    Visuals = false,
    HornyMode = false,
    Target = "Head"
}

-- 1. ГЛАВНОЕ МЕНЮ (ЧТОБЫ ВИДЕЛ ФУНКЦИИ)
local sg = Instance.new("ScreenGui", CoreGui)
local frame = Instance.new("Frame", sg)
frame.Size = UDim2.new(0, 200, 0, 250)
frame.Position = UDim2.new(0.1, 0, 0.4, 0)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Active = true
frame.Draggable = true

local function createBtn(text, pos, callback)
    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(0.9, 0, 0, 40)
    btn.Position = UDim2.new(0.05, 0, 0, pos)
    btn.Text = text
    btn.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

createBtn("AIMBOT: OFF", 10, function(self)
    SETTINGS.Aimbot = not SETTINGS.Aimbot
    self.Text = "AIMBOT: " .. (SETTINGS.Aimbot and "ON" or "OFF")
end)

createBtn("ESP: OFF", 60, function(self)
    SETTINGS.Visuals = not SETTINGS.Visuals
    self.Text = "ESP: " .. (SETTINGS.Visuals and "ON" or "OFF")
end)

-- 2. 18+ СЕКЦИЯ (TABOO ANIMATIONS)
createBtn("HORNY MODE: OFF", 110, function(self)
    SETTINGS.HornyMode = not SETTINGS.HornyMode
    self.Text = "HORNY: " .. (SETTINGS.HornyMode and "ON" or "OFF")
    
    if SETTINGS.HornyMode then
        -- Загрузка "тех самых" анимаций (IDs зависят от актуальных в каталоге)
        -- Эти анимации имитируют движения тазом/позиции
        local animIds = {"148854203", "148854474"} 
        local char = localPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            local hum = char.Humanoid
            local anim = Instance.new("Animation")
            anim.AnimationId = "rbxassetid://" .. animIds[math.random(1, #animIds)]
            local load = hum:LoadAnimation(anim)
            load:Play()
            load:AdjustSpeed(2) -- Для темпа
        end
    end
end)

createBtn("KILL GUI", 200, function() sg:Destroy() end)

-- 3. ЛОГИКА БОЯ
local function getTarget()
    local t = nil
    local dist = math.huge
    for _, v in pairs(Players:GetPlayers()) do
        if v ~= localPlayer and v.Character and v.Character:FindFirstChild(SETTINGS.Target) then
            local p, vis = camera:WorldToViewportPoint(v.Character[SETTINGS.Target].Position)
            if vis then
                local m = (Vector2.new(mouse.X, mouse.Y) - Vector2.new(p.X, p.Y)).Magnitude
                if m < dist then dist = m t = v end
            end
        end
    end
    return t
end

RunService.RenderStepped:Connect(function()
    if SETTINGS.Aimbot then
        local target = getTarget()
        if target then
            camera.CFrame = CFrame.new(camera.CFrame.Position, target.Character[SETTINGS.Target].Position)
        end
    end
    
    -- Простейший ESP Box
    if SETTINGS.Visuals then
        for _, v in pairs(Players:GetPlayers()) do
            if v ~= localPlayer and v.Character and not v.Character:FindFirstChild("SovietESP") then
                local b = Instance.new("BoxHandleAdornment", v.Character)
                b.Name = "SovietESP"
                b.Size = Vector3.new(4, 6, 1)
                b.AlwaysOnTop = true
                b.ZIndex = 5b.Adornee = v.Character
                b.Color3 = Color3.new(1, 0, 0)
                b.Transparency = 0.5
            end
        end
    end
end)
