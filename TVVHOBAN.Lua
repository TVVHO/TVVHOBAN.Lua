-- 01_core.lua
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local CFG = {
    accent = Color3.fromRGB(0, 255, 120),
    bg     = Color3.fromRGB(8, 10, 8),
    panel  = Color3.fromRGB(14, 18, 14),
    text   = Color3.fromRGB(200, 255, 200),
    font   = Enum.Font.Code,
}

local State = {
    ESP = false, ESPColor = CFG.accent, ESPTeam = false,
    Chams = false,
    Fullbright = false,
    Aimbot = false, AimFOV = 120, AimSmooth = 0.18, AimPart = "Head",
    SilentAim = false,
    Speed = 16, Jump = 50, Fly = false, Noclip = false, InfJump = false,
    AntiAFK = false, AntiFling = false,
    AutoTP = false, TPPos = Vector3.new(0, 50, 0),
    ClickTP = false,
}

local F = {}

function F.notify(text)
    local sg = Instance.new("ScreenGui")
    sg.Name = "BenchNotify"; sg.ResetOnSpawn = false; sg.DisplayOrder = 200
    sg.Parent = game.CoreGui
    local f = Instance.new("Frame")
    f.Size = UDim2.new(0, 260, 0, 44)
    f.Position = UDim2.new(1, -280, 0, 20)
    f.BackgroundColor3 = CFG.panel; f.BorderSizePixel = 0
    f.Parent = sg
    local s = Instance.new("UIStroke")
    s.Color = CFG.accent; s.Transparency = 0.3; s.Parent = f
    local t = Instance.new("TextLabel")
    t.Size = UDim2.fromScale(1, 1); t.BackgroundTransparency = 1
    t.Text = "> " .. text; t.TextColor3 = CFG.accent
    t.Font = CFG.font; t.TextSize = 13; t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = f
    f.Position = UDim2.new(1, 20, 0, 20)
    TweenService:Create(f, TweenInfo.new(0.25), { Position = UDim2.new(1, -280, 0, 20) }):Play()
    task.delay(2.2, function()
        TweenService:Create(f, TweenInfo.new(0.25), { Position = UDim2.new(1, 20, 0, 20) }):Play()
        task.wait(0.3); sg:Destroy()
    end)
end

function F.getHRP(plr)
    plr = plr or LocalPlayer
    if not plr.Character then return nil end
    return plr.Character:FindFirstChild("HumanoidRootPart")
end

function F.getHum(plr)
    plr = plr or LocalPlayer
    if not plr.Character then return nil end
    return plr.Character:FindFirstChildOfClass("Humanoid")
end

function F.closestPlayer(fov, part)
    local cam = workspace.CurrentCamera
    local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
    local best, bestD = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local hrp = p.Character:FindFirstChild(part or "Head") or F.getHRP(p)
            if hrp then
                local sp, on = cam:WorldToViewportPoint(hrp.Position)
                if on then
                    local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                    if d < bestD and d <= fov then best, bestD = hrp, d end
                end
            end
        end
    end
    return best
end

return { Players = Players, RunService = RunService, TweenService = TweenService,
         UIS = UserInputService, LP = LocalPlayer, CFG = CFG, State = State, F = F }-- 02_ui.lua  (вставить сразу после 01_core, тот же файл)
local C = ... -- если склейка руками: просто используй локальные из 01
-- Здесь локальные уже в области видимости при склейке в один файл.

local UI = {}

function UI.build(modules)
    local sg = Instance.new("ScreenGui")
    sg.Name = "BenchMenu"; sg.ResetOnSpawn = false; sg.DisplayOrder = 100
    sg.Parent = game.CoreGui

    local win = Instance.new("Frame")
    win.Size = UDim2.new(0, 560, 0, 400)
    win.Position = UDim2.new(0.5, -280, 0.5, -200)
    win.BackgroundColor3 = CFG.bg; win.BorderSizePixel = 0
    win.Parent = sg
    local st = Instance.new("UIStroke")
    st.Color = CFG.accent; st.Thickness = 1; st.Transparency = 0.35; st.Parent = win

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, 0, 0, 32); bar.BackgroundColor3 = CFG.panel
    bar.BorderSizePixel = 0; bar.Parent = win

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -80, 1, 0); title.Position = UDim2.new(0, 12, 0, 0)
    title.BackgroundTransparency = 1
    title.Text = "[ BENCH ] :: delta interface"
    title.TextColor3 = CFG.accent; title.Font = CFG.font; title.TextSize = 14
    title.TextXAlignment = Enum.TextXAlignment.Left; title.Parent = bar

    local drag, ds, sp
    bar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then
            drag = true; ds = i.Position; sp = win.Position
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if drag and i.UserInputType == Enum.UserInputType.MouseMovement then
            local d = i.Position - ds
            win.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end
    end)

    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0, 24, 0, 24); close.Position = UDim2.new(1, -32, 0, 4)
    close.BackgroundColor3 = Color3.fromRGB(50, 20, 20); close.Text = "X"
    close.TextColor3 = Color3.fromRGB(255, 100, 100); close.Font = CFG.font
    close.TextSize = 12; close.BorderSizePixel = 0; close.Parent = bar
    close.MouseButton1Click:Connect(function() sg:Destroy() end)

    local rail = Instance.new("Frame")
    rail.Size = UDim2.new(0, 140, 1, -32); rail.Position = UDim2.new(0, 0, 0, 32)
    rail.BackgroundColor3 = CFG.panel; rail.BorderSizePixel = 0; rail.Parent = win

    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, -140, 1, -32); content.Position = UDim2.new(0, 140, 0, 32)
    content.BackgroundTransparency = 1; content.Parent = win

    local pages, tabs = {}, {}
    local function show(n)
        for k, p in pairs(pages) do p.Visible = (k == n) end
        for k, t in pairs(tabs) do
            t.BackgroundColor3 = (k == n) and CFG.accent or CFG.panel
            t.TextColor3 = (k == n) and CFG.bg or CFG.text
        end
    end

    local function addTab(name)
        local i = #tabs + 1
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, 0, 0, 34); b.Position = UDim2.new(0, 0, 0, (i - 1) * 34)
        b.BackgroundColor3 = CFG.panel; b.Text = "  " .. name
        b.TextColor3 = CFG.text; b.Font = CFG.font; b.TextSize = 13
        b.TextXAlignment = Enum.TextXAlignment.Left; b.BorderSizePixel = 0; b.Parent = rail
        b.MouseButton1Click:Connect(function() show(name) end)
        tabs[name] = b
        local p = Instance.new("ScrollingFrame")
        p.Size = UDim2.fromScale(1, 1); p.BackgroundTransparency = 1
        p.BorderSizePixel = 0; p.ScrollBarThickness = 4
        p.ScrollBarImageColor3 = CFG.accent
        p.CanvasSize = UDim2.new(0, 0, 0, 0)
        p.AutomaticCanvasSize = Enum.AutomaticSize.Y
        p.Parent = content
        pages[name] = p
        return p
    end

    local function toggle(page, text, state, setter, y)
        local row = Instance.new("TextButton")
        row.Size = UDim2.new(1, -16, 0, 28); row.Position = UDim2.new(0, 8, 0, y)
        row.BackgroundColor3 = CFG.panel; row.BorderSizePixel = 0
        row.Text = ""; row.Parent = page
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -70, 1, 0); lbl.Position = UDim2.new(0, 8, 0, 0)
        lbl.BackgroundTransparency = 1; lbl.Text = text; lbl.TextColor3 = CFG.text
        lbl.Font = CFG.font; lbl.TextSize = 12; lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Parent = row
        local ind = Instance.new("TextLabel")
        ind.Size = UDim2.new(0, 50, 1, 0); ind.Position = UDim2.new(1, -58, 0, 0)
        ind.BackgroundTransparency = 1; ind.Text = state and "ON" or "OFF"
        ind.TextColor3 = state and CFG.accent or Color3.fromRGB(120, 60, 60)
        ind.Font = CFG.font; ind.TextSize = 12; ind.Parent = row
        row.MouseButton1Click:Connect(function()
            local v = not state
            state = v
            setter(v)
            ind.Text = v and "ON" or "OFF"
            ind.TextColor3 = v and CFG.accent or Color3.fromRGB(120, 60, 60)
        end)
        return row
    end

    return addTab, toggle, sg, win
end

return UI-- 03_features.lua (продолжение того же файла)
local Modules = {}

-- ===== ESP =====
local espDrawings = {}
local espConn
function Modules.startESP()
    if espConn then return end
    local function clear()
        for _, d in pairs(espDrawings) do d:Remove() end
        espDrawings = {}
    end
    clear()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local b = Drawing.new("Square")
            b.Thickness = 1; b.Color = State.ESPColor; b.Filled = false; b.Visible = false
            espDrawings[p] = b
        end
    end
    espConn = RunService.RenderStepped:Connect(function()
        if not State.ESP then return end
        for p, box in pairs(espDrawings) do
            local hrp = F.getHRP(p)
            if not hrp then box.Visible = false; continue end
            local cam = workspace.CurrentCamera
            local top = hrp.Position + Vector3.new(0, 2.5, 0)
            local bot = hrp.Position - Vector3.new(0, 3, 0)
            local st, onT = cam:WorldToViewportPoint(top)
            local sb, onB = cam:WorldToViewportPoint(bot)
            if not onT or not onB then box.Visible = false; continue end
            local h = math.abs(sb.Y - st.Y)
            local w = h * 0.55
            box.Size = Vector2.new(w, h)
            box.Position = Vector2.new(st.X - w / 2, st.Y)
            box.Visible = true
        end
    end)
end
function Modules.stopESP()
    if espConn then espConn:Disconnect(); espConn = nil end
    for _, d in pairs(espDrawings) do d:Remove() end
    espDrawings = {}
end

-- ===== FULLBRIGHT =====
local fbConn
function Modules.setFullbright(on)
    if on then
        fbConn = RunService.RenderStepped:Connect(function()
            local l = game:GetService("Lighting")
            l.Ambient = Color3.fromRGB(200, 200, 200)
            l.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
            l.Brightness = 2
        end)
    else
        if fbConn then fbConn:Disconnect(); fbConn = nil end
    end
end

-- ===== AIMBOT =====
local aimConn
function Modules.startAim()
    if aimConn then return end
    local cam = workspace.CurrentCamera
    aimConn = RunService.RenderStepped:Connect(function()
        if not State.Aimbot then return end
        local target = F.closestPlayer(State.AimFOV, State.AimPart)
        if target then
            local goal = CFrame.new(cam.CFrame.Position, target.Position)
            cam.CFrame = cam.CFrame:Lerp(goal, State.AimSmooth)
        end
    end)
end
function Modules.stopAim()
    if aimConn then aimConn:Disconnect(); aimConn = nil end
end

-- ===== SILENT AIM =====
local function hookSilent()
    local old
    old = hookmetamethod(game, "__index", function(self, k)
        if State.SilentAim and k == "Hit" and tostring(self):find("Mouse") then
            local t = F.closestPlayer(State.AimFOV, State.AimPart)
            if t then return CFrame.new(t.Position) end
        end
        return old(self, k)
    end)
end
pcall(hookSilent)

-- ===== SPEED / JUMP =====
function Modules.applySpeed(v)
    local h = F.getHum()
    if h then h.WalkSpeed = v end
end
function Modules.applyJump(v)
    local h = F.getHum()
    if h then h.JumpPower = v; h.UseJumpPower = true end
end

-- ===== FLY =====
local flyConn, flyBV, flyBG
function Modules.startFly()
    if flyConn then return end
    local hrp = F.getHRP()
    if not hrp then return end
    flyBV = Instance.new("BodyVelocity")
    flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    flyBV.Velocity = Vector3.zero
    flyBV.Parent = hrp
    flyBG = Instance.new("BodyGyro")
    flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
    flyBG.P = 1000
    flyBG.Parent = hrp
    local cam = workspace.CurrentCamera
    flyConn = RunService.RenderStepped:Connect(function()
        if not State.Fly then return end
        local move = Vector3.zero
        local dir = cam.CFrame.LookVector
        if UIS:IsKeyDown(Enum.KeyCode.W) then move = move + dir end
        if UIS:IsKeyDown(Enum.KeyCode.S) then move = move - dir end
        if UIS:IsKeyDown(Enum.KeyCode.A) then move = move - cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then move = move + cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then move = move - Vector3.new(0, 1, 0) end
        flyBV.Velocity = move * 60
        flyBG.CFrame = cam.CFrame
    end)
end
function Modules.stopFly()
    if flyConn then flyConn:Disconnect(); flyConn = nil end
    if flyBV then flyBV:Destroy(); flyBV = nil end
    if flyBG then flyBG:Destroy(); flyBG = nil end
end

-- ===== NOCLIP =====
local ncConn
function Modules.startNoclip()
    if ncConn then return end
    ncConn = RunService.Stepped:Connect(function()
        if not State.Noclip then return end
        local c = LocalPlayer.Character
        if c then
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
            end
        end
    end)
end
function Modules.stopNoclip()
    if ncConn then ncConn:Disconnect(); ncConn = nil end
end

-- ===== INF JUMP =====
UIS.JumpRequest:Connect(function()
    if State.InfJump then
        local h = F.getHum()
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- ===== ANTI-AFK =====
local afkConn
function Modules.startAntiAFK()
    if afkConn then return end
    afkConn = LocalPlayer.Idled:Connect(function()
        if State.AntiAFK then
            local vu = game:GetService("VirtualUser")
            vu:CaptureController()
            vu:ClickButton2(Vector2.new())
        end
    end)
end

-- ===== CLICK TP =====
UIS.InputBegan:Connect(function(i, gpe)
    if gpe then return end
    if State.ClickTP and i.UserInputType == Enum.UserInputType.MouseButton1 then
        local cam = workspace.CurrentCamera
        local m = UIS:GetMouseLocation()
        local ray = cam:ViewportPointToRay(m.X, m.Y)
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = { LocalPlayer.Character }
        local hit = workspace:Raycast(ray.Origin, ray.Direction * 2000, params)
        local hrp = F.getHRP()
        if hit and hrp then hrp.CFrame = CFrame.new(hit.Position + Vector3.new(0, 3, 0)) end
    end
end)

-- ===== AUTO TP =====
RunService.Heartbeat:Connect(function()
    if State.AutoTP then
        local hrp = F.getHRP()
        if hrp then hrp.CFrame = CFrame.new(State.TPPos) end
    end
end)

return Modules-- 04_run.lua (хвост, тот же файл)
local Modules = ...

local addTab, toggle = UI.build()

-- ==== PLAYER ====
local pPlayer = addTab("PLAYER")
local y = 8
toggle(pPlayer, "Speed", false, function() end, y); y = y + 34
-- слайдер скорости
local spRow = Instance.new("Frame")
spRow.Size = UDim2.new(1, -16, 0, 28); spRow.Position = UDim2.new(0, 8, 0, y)
spRow.BackgroundColor3 = CFG.panel; spRow.BorderSizePixel = 0; spRow.Parent = pPlayer
local spLbl = Instance.new("TextLabel")
spLbl.Size = UDim2.new(0, 90, 1, 0); spLbl.Position = UDim2.new(0, 8, 0, 0)
spLbl.BackgroundTransparency = 1; spLbl.Text = "Speed: 16"
spLbl.TextColor3 = CFG.text; spLbl.Font = CFG.font; spLbl.TextSize = 12
spLbl.TextXAlignment = Enum.TextXAlignment.Left; spLbl.Parent = spRow
local spBox = Instance.new("TextBox")
spBox.Size = UDim2.new(0, 60, 0, 22); spBox.Position = UDim2.new(1, -68, 0, 3)
spBox.BackgroundColor3 = CFG.bg; spBox.Text = "16"; spBox.TextColor3 = CFG.accent
spBox.Font = CFG.font; spBox.TextSize = 12; spBox.BorderSizePixel = 0; spBox.Parent = spRow
spBox.FocusLost:Connect(function()
    local v = tonumber(spBox.Text) or 16
    State.Speed = v; Modules.applySpeed(v); spLbl.Text = "Speed: " .. v
end)
y = y + 34
toggle(pPlayer, "Fly", false, function(v) State.Fly = v
    if v then Modules.startFly() else Modules.stopFly() end end, y); y = y + 34
toggle(pPlayer, "Noclip", false, function(v) State.Noclip = v
    if v then Modules.startNoclip() else Modules.stopNoclip() end end, y); y = y + 34
toggle(pPlayer, "Inf Jump", false, function(v) State.InfJump = v end, y); y = y + 34
toggle(pPlayer, "Anti-AFK", false, function(v) State.AntiAFK = v
    if v then Modules.startAntiAFK() end end, y); y = y + 34

-- ==== COMBAT ====
local pCombat = addTab("COMBAT")
y = 8
toggle(pCombat, "Aimbot", false, function(v) State.Aimbot = v
    if v then Modules.startAim() else Modules.stopAim() end end, y); y = y + 34
toggle(pCombat, "Silent Aim", false, function(v) State.SilentAim = v end, y); y = y + 34
local fovRow = Instance.new("Frame")
fovRow.Size = UDim2.new(1, -16, 0, 28); fovRow.Position = UDim2.new(0, 8, 0, y)
fovRow.BackgroundColor3 = CFG.panel; fovRow.BorderSizePixel = 0; fovRow.Parent = pCombat
local fovLbl = Instance.new("TextLabel")
fovLbl.Size = UDim2.new(0, 90, 1, 0); fovLbl.Position = UDim2.new(0, 8, 0, 0)
fovLbl.BackgroundTransparency = 1; fovLbl.Text = "FOV: 120"
fovLbl.TextColor3 = CFG.text; fovLbl.Font = CFG.font; fovLbl.TextSize = 12
fovLbl.TextXAlignment = Enum.TextXAlignment.Left; fovLbl.Parent = fovRow
local fovBox = Instance.new("TextBox")
fovBox.Size = UDim2.new(0, 60, 0, 22); fovBox.Position = UDim2.new(1, -68, 0, 3)
fovBox.BackgroundColor3 = CFG.bg; fovBox.Text = "120"; fovBox.TextColor3 = CFG.accent
fovBox.Font = CFG.font; fovBox.TextSize = 12; fovBox.BorderSizePixel = 0; fovBox.Parent = fovRow
fovBox.FocusLost:Connect(function()
    State.AimFOV = tonumber(fovBox.Text) or 120
    fovLbl.Text = "FOV: " .. State.AimFOV
end)

-- ==== VISUAL ====
local pVis = addTab("VISUAL")
y = 8
toggle(pVis, "ESP", false, function(v) State.ESP = v
    if v then Modules.startESP() else Modules.stopESP() end end, y); y = y + 34
toggle(pVis, "Fullbright", false, function(v) State.Fullbright = v
    Modules.setFullbright(v) end, y); y = y + 34

-- ==== TELEPORT ====
local pTP = addTab("TELEPORT")
y = 8
toggle(pTP, "Click TP", false, function(v) State.ClickTP = v end, y); y = y + 34
toggle(pTP, "Auto TP", false, function(v) State.AutoTP = v end, y)

F.notify("bench online, Operator")
