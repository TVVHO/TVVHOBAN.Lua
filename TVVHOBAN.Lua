-- DROPPROMPT ULTIMATE HUB for Delta / Mobile
local LPH_NO_VIRTUALIZE = function(...) return ... end
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- UI Core
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DropPromptHub"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Parent = ScreenGui
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Main.BorderSizePixel = 0
Main.Position = UDim2.new(0.5, -200, 0.5, -125)
Main.Size = UDim2.new(0, 400, 0, 250)
Main.Active = true
Main.Draggable = true -- Mobile drag support

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = Main

local LeftPanel = Instance.new("Frame")
LeftPanel.Size = UDim2.new(0, 100, 1, 0)
LeftPanel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
LeftPanel.Parent = Main

local TabContainer = Instance.new("ScrollingFrame")
TabContainer.Size = UDim2.new(1, 0, 1, -40)
TabContainer.Position = UDim2.new(0, 0, 0, 40)
TabContainer.BackgroundTransparency = 1
TabContainer.Parent = LeftPanel
TabContainer.ScrollBarThickness = 0

local Container = Instance.new("Frame")
Container.Size = UDim2.new(1, -110, 1, -10)
Container.Position = UDim2.new(0, 105, 0, 5)
Container.BackgroundTransparency = 1
Container.Parent = Main

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Parent = TabContainer

-- Functions Library
local function AddTab(name)
    local TabBtn = Instance.new("TextButton")
    TabBtn.Size = UDim2.new(1, 0, 0, 30)
    TabBtn.BackgroundTransparency = 1
    TabBtn.Text = name
    TabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    TabBtn.Font = Enum.Font.GothamBold
    TabBtn.TextSize = 12
    TabBtn.Parent = TabContainer
    
    local Content = Instance.new("ScrollingFrame")
    Content.Size = UDim2.new(1, 0, 1, 0)
    Content.Visible = false
    Content.BackgroundTransparency = 1
    Content.ScrollBarThickness = 2
    Content.Parent = Container
    
    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 5)
    Layout.Parent = Content
    
    TabBtn.MouseButton1Click:Connect(function()
        for _, v in pairs(Container:GetChildren()) do v.Visible = false end
        Content.Visible = true
    end)
    return Content
end

local function AddButton(tab, name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -5, 0, 30)
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 12
    btn.Parent = tab
    Instance.new("UICorner").Parent = btn
    btn.MouseButton1Click:Connect(callback)
end

-- TABS SETUP
local MainTab = AddTab("Main")
local VisualsTab = AddTab("Visuals")
local MiscTab = AddTab("Misc")

-- FUNCTIONS: MAIN
AddButton(MainTab, "Speed Hack (x100)", function()
    LocalPlayer.Character.Humanoid.WalkSpeed = 100
end)

AddButton(MainTab, "Infinite Jump", function()
    game:GetService("UserInputService").JumpRequest:Connect(function()
        LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState("Jumping")
    end)
end)

AddButton(MainTab, "Noclip (Walk through walls)", function()
    RunService.Stepped:Connect(function()
        for _, v in pairs(LocalPl           if v:IsA("BasePart") then v.CanCollide = false end
        end
    end)
end)

-- FUNCTIONS: VISUALS
AddButton(VisualsTab, "ESP (Box)", function()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local highlight = Instance.new("Highlight")
            highlight.Parent = player.Character
            highlight.FillColor = Color3.fromRGB(255, 0, 0)
        end
    end
end)

-- FUNCTIONS: MISC
AddButton(MiscTab, "Fly (Mobile Ready)", function()
    local BV = Instance.new("BodyVelocity", LocalPlayer.Character.HumanoidRootPart)
    BV.Velocity = Vector3.new(0, 50, 0) -- Simple float, better than complex fly on Delta
end)

AddButton(MiscTab, "Destroy UI", function()
    ScreenGui:Destroy()
end)

-- Default Tab
Container:GetChildren()[2].Visible = true
