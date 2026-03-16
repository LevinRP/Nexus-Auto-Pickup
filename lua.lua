-- Nexus GUI + Auto Pickup

local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")

local autoPickup = false

-- GUI erstellen
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "NexusGUI"
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 120)
frame.Position = UDim2.new(0.5, -110, 0.5, -60)
frame.BackgroundColor3 = Color3.fromRGB(60, 0, 120)
frame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "NEXUS"
title.TextColor3 = Color3.fromRGB(200,150,255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

local button = Instance.new("TextButton")
button.Size = UDim2.new(0.8,0,0,40)
button.Position = UDim2.new(0.1,0,0.55,0)
button.Text = "Auto Pickup: OFF"
button.BackgroundColor3 = Color3.fromRGB(120,60,200)
button.TextColor3 = Color3.new(1,1,1)
button.Font = Enum.Font.Gotham
button.TextScaled = true
button.Parent = frame

-- Button Funktion
button.MouseButton1Click:Connect(function()
	autoPickup = not autoPickup
	
	if autoPickup then
		button.Text = "Auto Pickup: ON"
	else
		button.Text = "Auto Pickup: OFF"
	end
end)

-- Auto Pickup Loop
while true do
	task.wait()

	if autoPickup then
		VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
		task.wait(5)
		VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
	end
end