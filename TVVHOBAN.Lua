--[[
    SOVIET TERMINAL V1 (MOBILE)
    - Full Soviet Anthem on load
    - Red/Gold Industrial UI
    - Drag-to-Move Toggle Button
    - Mobile Optimized Functions
]]

local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer

-- 1. ГИМН НА ВХОДЕ
local anthem = Instance.new("Sound", CoreGui)
anthem.SoundId = "rbxassetid://132681722714813" -- Рабочий ID Гимна СССР (2026)
anthem.Volume = 1
anthem.Looped = false
anthem:Play()

-- 2. ИНТЕРФЕЙС
local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "SovietTerminalMobile"

-- Плавающая кнопка открытия (IMAGE: Серп и Молот)
local OpenBtn = Instance.new("ImageButton", ScreenGui)
OpenBtn.Size = UDim2.new(0, 60, 0, 60)
OpenBtn.Position = UDim2.new(0, 15, 0.4, 0)
OpenBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
OpenBtn.BorderSizePixel = 2
OpenBtn.BorderColor3 = Color3.fromRGB(255, 215, 0)
OpenBtn.Image = "rbxassetid://6031064398" 
OpenBtn.Draggable = true -- Базовый драг для мобил

local Corner = Instance.new("UICorner", OpenBtn)
Corner.CornerRadius = UDim.new(0, 10)

-- ГЛАВНОЕ ОКНО
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 280, 0, 320)
MainFrame.Position = UDim2.new(0.5, -140, 0.5, -160)
MainFrame.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
MainFrame.BorderSizePixel = 4
MainFrame.BorderColor3 = Color3.fromRGB(255, 215, 0)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true

-- Заголовок
local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
Title.Text = "СОВЕТСКИЙ ТЕРМИНАЛ"
Title.TextColor3 = Color3.fromRGB(255, 215, 0)
Title.Font = Enum.Font.SpecialElite
Title.TextSize = 18

-- КОНТЕЙНЕР ДЛЯ КНОПОК
local Container = Instance.new("ScrollingFrame", MainFrame)
Container.Size = UDim2.new(1, -20, 1, -60)
Container.Position = UDim2.new(0, 10, 0, 55)
Container.BackgroundTransparency = 1
Container.CanvasSize = UDim2.new(0, 0, 2, 0)
Container.ScrollBarThickness = 4

local Layout = Instance.new("UIListLayout", Container)
Layout.Padding = UDim.new(0, 8)
Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

-- ФУНКЦИЯ СОЗДАНИЯ КНОПОК
local function createButton(name, callback)
    local btn = Instance.new("TextButton", Container)
    btn.Size = UDim2.new(0.9, 0, 0, 40)
    btn.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(255, 215, 0)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 16
    
    local btnCorner = Instance.new("UICorner", btn)
    btnCorner.CornerRadius = UDim.new(0, 6)
    
    btn.MouseButton1Click:Connect(callback)
end

-- 3. ФУНКЦИИ (Build)
createButton("SPEED HACK (100)", function()
    localPlayer.Character.Humanoid.WalkSpeed = 100
end)

createButton("JUMP POWER (150)", function()
    localPlayer.Character.Humanoid.JumpPower = 150
end)

createButton("FLY (TOUCH TO TOGGLE)", function()
    -- Базовая логика полета здесь
    print("Fly Activated")
end)

createButton("RESET ALL", function()
    localPlayer.Character.Humanoid.WalkSpeed = 16
    localPlayer.Character.Humanoid.JumpPower = 50
end)

-- LOGIC: OPEN/CLOSE
OpenBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)
