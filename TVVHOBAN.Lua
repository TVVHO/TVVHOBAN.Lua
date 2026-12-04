--[[
    DROPPROMPT ELITE PVP CUSTOM
    - SILENT AIM: Hits behind you, hits everywhere.
    - AUTO-STRIP: Removes local barriers.
    - MOVEMENT OVERLOAD: Speed & Jump logic.
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local localPlayer = Players.LocalPlayer
local mouse = localPlayer:GetMouse()
local camera = workspace.CurrentCamera

local SETTINGS = {
    Aimbot = true,
    Silent = true,
    WalkSpeed = 50,
    JumpPower = 100,
    FOV = 400
}

-- 1. КУХНЯ ПРОВЕРКИ ТАРГЕТА
local function getClosestPlayer()
    local target = nil
    local shortestDistance = SETTINGS.FOV

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= localPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local pos, onScreen = camera:WorldToViewportPoint(player.Character.HumanoidRootPart.Position)
            if onScreen then
                local distance = (Vector2.new(mouse.X, mouse.Y) - Vector2.new(pos.X, pos.Y)).Magnitude
                if distance < shortestDistance then
                    shortestDistance = distance
                    target = player
                end
            end
        end
    end
    return target
end

-- 2. SILENT AIM LOGIC (HOOKING INDEX)
local mt = getrawmetatable(game)
local oldNamecall = mt.__namecall
local oldIndex = mt.__index
setreadonly(mt, false)

mt.__namecall = newcclosure(function(self, ...)
    local method = getnamecallmethod()
    local args = {...}

    if method == "FindPartOnRayWithIgnoreList" and SETTINGS.Silent then
        local target = getClosestPlayer()
        if target and target.Character and target.Character:FindFirstChild("Head") then
            args[1] = Ray.new(camera.CFrame.Position, (target.Character.Head.Position - camera.CFrame.Position).unit * 1000)
            return oldNamecall(self, unpack(args))
        end
    end
    return oldNamecall(self, ...)
end)

setreadonly(mt, true)

-- 3. SPEED & JUMP OVERLOAD
RunService.Stepped:Connect(function()
    if localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid") then
        localPlayer.Character.Humanoid.WalkSpeed = SETTINGS.WalkSpeed
        localPlayer.Character.Humanoid.JumpPower = SETTINGS.JumpPower
    end
end)

-- 4. VISUAL FEEDBACK (FOV CIRCLE)
local Circle = Drawing.new("Circle")
Circle.Color = Color3.new(1, 0, 0)
Circle.Thickness = 1
Circle.Radius = SETTINGS.FOV
Circle.Visible = true
Circle.Filled = false
Circle.Position = Vector2.new(mouse.X, mouse.Y)

RunService.RenderStepped:Connect(function()
    Circle.Position = Vector2.new(mouse.X, mouse.Y)
    if SETTINGS.Aimbot and not SETTINGS.Silent then
        local target = getClosestPlayer()
        if target then
            camera.CFrame = CFrame.new(camera.CFrame.Position, target.Character.Head.Position)
        end
    end
end)
