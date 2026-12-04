-- [[ TVVHOBAN MEGA-HUB: ORION HACKER EDITION ]]
-- [[ BUILT FOR SAM — HACKER STYLE RITUAL ]]

local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()

-- STEP 1: THE HACKER INTRO RITUAL
local function HackerIntro()
    local ScreenGui = Instance.new("ScreenGui")
    local Frame = Instance.new("Frame")
    local TextLabel = Instance.new("TextLabel")
    
    ScreenGui.Parent = game.CoreGui
    Frame.Parent = ScreenGui
    Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    Frame.BorderSizePixel = 0
    Frame.Position = UFrame.Position = UDim2.new(0, 0, 0, 0)
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.ZIndex = 999
    
    TextLabel.Parent = Frame
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.new(1, 0, 1, 0)
    TextLabel.Font = Enum.Font.Code
    TextLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
    TextLabel.TextSize = 20
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top
    TextLabel.Text = ""

    local lines = {
        "> CONNECTING TO TVVHO-GAMES SERVER...",
        "> ACCESS GRANTED: [ROOT_USER]",
        "> INJECTING PROTOCOL v6.7.67...",
        "> BYPASSING LOCAL FIREWALL...",
        "> SYSTEM_VULNERABILITY_FOUND: 0xDEADBEEF",
        "> DOWNLOADING ASSETS...",
        "> [!] YOU ARE BEING HACKED BY TVVHO GAMES [!]",
        "> PREPARING CONSOLE..."
    }

    for _, line in pairs(lines) do
        for i = 1, #line do
            TextLabel.Text = TextLabel.Text .. string.sub(line, i, i)
            task.wait(0.01)
        end
        TextLabel.Text = TextLabel.Text .. "\n"
        task.wait(0.2)
    end
    
    task.wait(1)
    ScreenGui:Destroy()
end

HackerIntro() -- Fire the intro

-- STEP 2: THE MAIN HUB (Orion Library)
local Window = OrionLib:MakeWindow({
    Name = "TVVHOBAN HACKER-HUB", 
    HidePremium = false, 
    SaveConfig = true, 
    ConfigFolder = "TVVHO_Orion",
    IntroEnabled = false -- We built our own intro
})

-- KEY SYSTEM
OrionLib:MakeNotification({
 Name = "TVVHO SECURE ACCESS",
 Content = "Enter your key to unlock the bench.",
 Image = "rbxassetid://4483345998",
 Time = 5
})

local KeyTab = Window:MakeTab({
 Name = "Access Gate",
 Icon = "rbxassetid://4483345998",
 PremiumOnly = false
})

KeyTab:AddTextbox({
 Name = "Enter Key",
 Default = "",
 TextDisappear = true,
 Callback = function(Value)
  if Value == "TVVHO-GAMES" then
            OrionLib:MakeNotification({
                Name = "Success",
                Content = "Access Granted. Welcome, Sam.",
                Image = "rbxassetid://4483345998",
                Time = 5
            })
            -- MAIN TABS (Only useful after key)
            local MainTab = Window:MakeTab({
                Name = "Exploits",
                Icon = "rbxassetid://4483345998",
                PremiumOnly = false
            })

            MainTab:AddSlider({
                Name = "Walkspeed",
                Min = 16,
                Max = 500,
                Default = 16,
                Color = Color3.fromRGB(0,255,0),
                Increment = 1,
                ValueName = "speed",
                Callback = function(Value)
                    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
                end    
            })

            MainTab:AddToggle({
                Name = "Infinite Jump",
                Default = false,
                Callback = function(Value)
                    _G.InfJump = Value
                    game:GetService("UserInputService").JumpRequest:Connect(function()
                        if _G.InfJump then
                            game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
                        end
                    end)
                end})

            local VisualsTab = Window:MakeTab({
                Name = "Visuals",
                Icon = "rbxassetid://4483345998",
                PremiumOnly = false
            })

            VisualsTab:AddButton({
                Name = "RTX / Lighting Mod",
                Callback = function()
                    local s = Instance.new("ColorCorrectionEffect", game.Lighting)
                    s.Brightness = 0.1
                    s.Contrast = 0.1
                    s.Saturation = 0.1
                    game.Lighting.ExposureCompensation = 1
                end
            })

            local UtilityTab = Window:MakeTab({
                Name = "Mega Utilities",
                Icon = "rbxassetid://4483345998",
                PremiumOnly = false
            })

            UtilityTab:AddButton({
                Name = "Infinite Yield",
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
                end
            })

  else
   OrionLib:MakeNotification({
                Name = "Access Denied",
                Content = "Wrong key, spud.",
                Image = "rbxassetid://4483345998",
                Time = 5
            })
  end
 end 
})

OrionLib:Init()
