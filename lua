-- LocalScript inside StarterGui

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create the ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GardenGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Create Loading Frame (Square Shape)
local loadingFrame = Instance.new("Frame")
loadingFrame.Size = UDim2.new(0, 250, 0, 150)
loadingFrame.Position = UDim2.new(0.5, -125, 0.5, -75)
loadingFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
loadingFrame.BackgroundTransparency = 0.5
loadingFrame.Parent = screenGui

local loadingCorner = Instance.new("UICorner")
loadingCorner.CornerRadius = UDim.new(0, 12)
loadingCorner.Parent = loadingFrame

-- Create Loading Label
local loadingLabel = Instance.new("TextLabel")
loadingLabel.Text = "🧊 Loading Freeze Trader 🧊\n0%"
loadingLabel.Size = UDim2.new(1, 0, 1, 0)
loadingLabel.BackgroundTransparency = 1
loadingLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
loadingLabel.TextScaled = true
loadingLabel.Font = Enum.Font.GothamBold
loadingLabel.Parent = loadingFrame

-- Percent Loading (1% to 100% in 3 seconds)
for i = 1, 100 do
    loadingLabel.Text = "🧊 Loading Freeze Trader 🧊\n" .. i .. "%"
    task.wait(3 / 100) -- 3 seconds total
end

-- Fade-out effect (0.5s)
for t = 0, 1, 0.1 do
    loadingFrame.BackgroundTransparency = 0.5 + (0.5 * t)
    loadingLabel.TextTransparency = t
    task.wait(0.05)
end

-- Remove loading frame
loadingFrame:Destroy()

-- Create Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 300, 0, 260)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -130)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(0, 8)
uiCorner.Parent = mainFrame

-- Title Label
local titleLabel = Instance.new("TextLabel")
titleLabel.Text = "🧊 Grow A Garden Freeze Trader 🧊"
titleLabel.Size = UDim2.new(1, 0, 0, 40)
titleLabel.BackgroundTransparency = 1
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 16
titleLabel.Parent = mainFrame

-- Store toggle states
local toggles = {
    FreezeTrader = false,
    AutoAccept = false,
    ForceTrade = false
}

-- Function to create a toggle button
local function createToggleButton(name, text, position, toggleKey, defaultColor)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Text = text .. " [OFF]"
    button.Size = UDim2.new(0.8, 0, 0, 40)
    button.Position = position
    button.BackgroundColor3 = defaultColor
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.Gotham
    button.TextSize = 14
    button.TextScaled = true
    button.Parent = mainFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = button

    button.MouseButton1Click:Connect(function()
        toggles[toggleKey] = not toggles[toggleKey]
        if toggles[toggleKey] then
            button.Text = text .. " [ON]"
            button.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
            print(toggleKey .. " ENABLED")
        else
            button.Text = text .. " [OFF]"
            button.BackgroundColor3 = defaultColor
            print(toggleKey .. " DISABLED")
        end
    end)
end

-- Create buttons
createToggleButton("FreezeButton", "🧊 Freeze Trader", UDim2.new(0.1, 0, 0, 60), "FreezeTrader", Color3.fromRGB(135, 206, 250)) -- Sky Blue
createToggleButton("AcceptButton", "✅ Auto Accept", UDim2.new(0.1, 0, 0, 120), "AutoAccept", Color3.fromRGB(50, 50, 50))
createToggleButton("ForceTradeButton", "💰 Force Trade", UDim2.new(0.1, 0, 0, 180), "ForceTrade", Color3.fromRGB(255, 165, 0)) -- Orange
