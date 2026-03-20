-- Simple UI Library Setup
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local FeatureList = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")

-- Properties
ScreenGui.Parent = game.CoreGui
MainFrame.Name = "BlueHub"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 50) -- Dark Blue
MainFrame.Position = UDim2.new(0.5, -100, 0.5, -150)
MainFrame.Size = UDim2.new(0, 200, 0, 300)
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(0, 170, 255) -- Neon Blue

Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Text = "BLADE CONTROL"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundColor3 = Color3.fromRGB(0, 120, 255)

FeatureList.Parent = MainFrame
FeatureList.Position = UDim2.new(0, 5, 0, 40)
FeatureList.Size = UDim2.new(0, 190, 0, 250)
FeatureList.BackgroundTransparency = 1

UIListLayout.Parent = FeatureList
UIListLayout.Padding =集中 (0, 5)

-- Logic Variables
local VirtualInputManager = game:GetService("VirtualInputManager")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function clickScreen()
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
end

-- 1. AutoParry Logic (5 Studs)
task.spawn(function()
    while task.wait() do
        -- This requires finding the ball object in your specific game version
        local ball = Workspace:FindFirstChild("Ball") -- Adjust name if necessary
        if ball and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local distance = (ball.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
            if distance <= 5 then
                clickScreen()
            end
        end
    end
end)

-- 2. AutoSpam Logic (Clash Detection)
-- Logic would monitor the 'Clash' state or rapid ball velocity changes
-- Example: if ball.Velocity.Magnitude > threshold then clickScreen() end

-- 3. Manual Spam UI Toggle
local ManualEnabled = false
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Parent = FeatureList
ToggleBtn.Size = UDim2.new(1, 0, 0, 40)
ToggleBtn.Text = "Manual Spam: OFF"
ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 80, 200)

ToggleBtn.MouseButton1Click:Connect(function()
    ManualEnabled = not ManualEnabled
    ToggleBtn.Text = ManualEnabled and "Manual Spam: ON" or "Manual Spam: OFF"
end)

task.spawn(function()
    while task.wait(0.01) do
        if ManualEnabled then
            clickScreen()
        end
    end
end)
