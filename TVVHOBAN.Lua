-- [[ TVVHOBAN ULTIMATE MEGA-HUB ]]
-- [[ KEY SYSTEM GATE ]]

local CorrectKey = "TVVHO-GAMES"
local KeyAuth = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local TextBox = Instance.new("TextBox")
local Submit = Instance.new("TextButton")
local TitleLabel = Instance.new("TextLabel")
local UICorner = Instance.new("UICorner")

KeyAuth.Name = "KeyAuth"
KeyAuth.Parent = game.CoreGui
KeyAuth.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

MainFrame.Name = "MainFrame"
MainFrame.Parent = KeyAuth
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -125, 0.5, -75)
MainFrame.Size = UDim2.new(0, 250, 0, 150)
MainFrame.Active = true
MainFrame.Draggable = true

local MainCorner = Instance.new("UICorner", MainFrame)
MainCorner.CornerRadius = UDim.new(0, 8)

TitleLabel.Parent = MainFrame
TitleLabel.Size = UDim2.new(1, 0, 0, 40)
TitleLabel.Text = "TVVHOBAN GATE"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
TitleLabel.TextSize = 18
TitleLabel.Font = Enum.Font.GothamBold

local TitleCorner = Instance.new("UICorner", TitleLabel)

TextBox.Parent = MainFrame
TextBox.Position = UDim2.new(0.1, 0, 0.4, 0)
TextBox.Size = UDim2.new(0.8, 0, 0.25, 0)
TextBox.PlaceholderText = "Enter Key..."
TextBox.Text = ""
TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
TextBox.Font = Enum.Font.Gotham
TextBox.TextSize = 14

Submit.Parent = MainFrame
Submit.Position = UDim2.new(0.2, 0, 0.72, 0)
Submit.Size = UDim2.new(0.6, 0, 0.2, 0)
Submit.Text = "VERIFY"
Submit.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
Submit.TextColor3 = Color3.fromRGB(255, 255, 255)
Submit.Font = Enum.Font.GothamBold
Submit.TextSize = 14

local SubmitCorner = Instance.new("UICorner", Submit)

-- [[ MAIN SCRIPT EXECUTION ]]

local function LoadMainHub()
    local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
    local Window = Library.CreateLib("TVVHOBAN GOD MODE", "DarkTheme")

    -- TABS
    local tabs = {
        Main = Window:NewTab("Player"),
        Combat = Window:NewTab("Combat"),
        Visuals = Window:NewTab("Visuals"),
        World = Window:NewTab("World"),
        Scripts = Window:NewTab("Mega Hubs")
    }

    -- PLAYER SECTION
    local p = tabs.Main:NewSection("Movement")
    p:NewSlider("WalkSpeed", "Default is 16", 500, 16, function(s)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
    end)
    p:NewSlider("JumpPower", "Default is 50", 500, 50, function(s)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = s
    end)
    p:NewButton("Infinite Jump", "Fly up", function()
        game:GetService("UserInputService").JumpRequest:Connect(function()
            game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
        end)
    end)
    p:NewButton("Noclip", "Walk through walls", function()
        game:GetService("RunService").Stepped:Connect(function()
            for _, v in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end)
    end)

    -- COMBAT SECTION
    local c = tabs.Combat:NewSection("Exploits")
    c:NewButton("Hitbox Expander", "Enemy Head Size", function()
        for _, v in pairs(game.Players:GetChildren()) do
            if v.Name ~= game.Players.LocalPlayer.Name then
                pcall(function()
                    v.Character.HumanoidRootPart.Size = Vector3.new(15, 15, 15)
                    v.Character.HumanoidRootPart.Transparency = 0.8
                    v.Character.HumanoidRootPart.CanCollide = false
                end)
            end
        end
    end)
    c:NewButton("Reach (Tools)", "Massive Range", function()
        _G.Reach = true
        while _G.Reach do
            pcall(function()
                local tool = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
                if tool then tool.Handle.Size = Vector3.new(40, 40, 40) end
            end)
            task.wait(0.5)
        end
    end)

    -- VISUALS SECTION
    local v = tabs.Visuals:NewSection("ESP & Tracking")
    v:NewButton("Enable ESP", "Boxes + Tracers", function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Exunys/Exunys-ESP/main/Source.lua"))()
    end)

    -- WORLD SECTION
    local w = tabs.World:NewSection("Server Utils")
    w:NewButton("Anti-AFK", "Stop Disconnects", function()
        local vu = game:GetService("VirtualUser")
        game.Players.LocalPlayer.Idled:Connect(function()
            vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
            task.wait(1)
            vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
        end)
    end)

    -- MEGA HUBS SECTION (The 200+ Functions)
    local s = tabs.Scripts:NewSection("Preloaded Scripts")
    s:NewButton("Infinite Yield (FE)", "450+ Admin Commands", function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end)
    s:NewButton("Dex Explorer V2", "Browse Game Files", function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/infyiff/backup/main/dex.lua"))()
    end)
    s:NewButton("Remote Spy", "Intercept Server Events", function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/78n/SimpleSpy/main/SimpleSpySource.lua"))()
    end)
end

-- AUTH BUTTON CLICK
Submit.MouseButton1Click:Connect(function()
    if TextBox.Text == CorrectKey then
        KeyAuth:Destroy()
        LoadMainHub()
    else
        TextBox.Text = ""
        TextBox.PlaceholderText = "INVALID KEY"
        task.wait(1.5)
        TextBox.PlaceholderText = "Enter Key..."
    end
end)
