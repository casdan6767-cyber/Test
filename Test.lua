local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "DeveloperPanel"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 350, 0, 300)
main.Position = UDim2.new(0.5, -175, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(30,30,30)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,40)
title.Text = "🛠 Developer Panel"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundColor3 = Color3.fromRGB(20,20,20)
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.Parent = main


local function createButton(text, position)
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(0,150,0,40)
	button.Position = position
	button.Text = text
	button.Font = Enum.Font.GothamBold
	button.TextSize = 16
	button.BackgroundColor3 = Color3.fromRGB(0,150,255)
	button.TextColor3 = Color3.new(1,1,1)
	button.Parent = main
	return button
end


local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(0,150,0,40)
speedBox.Position = UDim2.new(0,20,0,60)
speedBox.PlaceholderText = "WalkSpeed"
speedBox.Text = ""
speedBox.Font = Enum.Font.Gotham
speedBox.TextSize = 16
speedBox.Parent = main


local jumpBox = Instance.new("TextBox")
jumpBox.Size = UDim2.new(0,150,0,40)
jumpBox.Position = UDim2.new(0,180,0,60)
jumpBox.PlaceholderText = "JumpPower"
jumpBox.Text = ""
jumpBox.Font = Enum.Font.Gotham
jumpBox.TextSize = 16
jumpBox.Parent = main


local apply = createButton("Apply Stats", UDim2.new(0,100,0,120))
local heal = createButton("Heal", UDim2.new(0,20,0,180))
local reset = createButton("Reset", UDim2.new(0,180,0,180))


local function getHumanoid()
	local char = player.Character or player.CharacterAdded:Wait()
	return char:FindFirstChildOfClass("Humanoid")
end


apply.MouseButton1Click:Connect(function()
	local hum = getHumanoid()

	if hum then
		local speed = tonumber(speedBox.Text)
		local jump = tonumber(jumpBox.Text)

		if speed then
			hum.WalkSpeed = math.clamp(speed, 0, 100)
		end

		if jump then
			hum.JumpPower = math.clamp(jump, 0, 200)
		end
	end
end)


heal.MouseButton1Click:Connect(function()
	local hum = getHumanoid()
	if hum then
		hum.Health = hum.MaxHealth
	end
end)


reset.MouseButton1Click:Connect(function()
	local hum = getHumanoid()
	if hum then
		hum.Health = 0
	end
end)
