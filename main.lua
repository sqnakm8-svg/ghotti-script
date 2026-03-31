-- Ghoti Ultimate Script ©

local player = game.Players.LocalPlayer
local uis = game:GetService("UserInputService")
local runService = game:GetService("RunService")

-- القيم
local speed = 1.5
local fly = false
local noclip = false
local infiniteJump = false

-- GUI
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "GhotiUI"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 320, 0, 300)
frame.Position = UDim2.new(0.5, -160, 0.5, -150)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.Active = true
frame.Draggable = true
frame.Visible = false

-- زر فتح/غلق
local toggle = Instance.new("TextButton", gui)
toggle.Size = UDim2.new(0,100,0,30)
toggle.Position = UDim2.new(0,10,0,10)
toggle.Text = "Ghoti Menu"
toggle.BackgroundColor3 = Color3.fromRGB(120,0,255)
toggle.TextColor3 = Color3.new(1,1,1)

toggle.MouseButton1Click:Connect(function()
	frame.Visible = not frame.Visible
end)

-- Rainbow UI
spawn(function()
	while true do
		for i = 0,1,0.01 do
			frame.BackgroundColor3 = Color3.fromHSV(i,1,1)
			wait(0.03)
		end
	end
end)

-- Speed Box
local speedBox = Instance.new("TextBox", frame)
speedBox.Size = UDim2.new(0,300,0,30)
speedBox.Position = UDim2.new(0,10,0,10)
speedBox.Text = "Speed: 1.5"

speedBox.FocusLost:Connect(function()
	local val = tonumber(speedBox.Text:match("%d+%.?%d*"))
	if val then
		speed = val
	end
end)

-- Fly
local flyBtn = Instance.new("TextButton", frame)
flyBtn.Size = UDim2.new(0,300,0,35)
flyBtn.Position = UDim2.new(0,10,0,50)
flyBtn.Text = "Fly OFF"

flyBtn.MouseButton1Click:Connect(function()
	fly = not fly
	flyBtn.Text = fly and "Fly ON" or "Fly OFF"
end)

-- Noclip
local noclipBtn = Instance.new("TextButton", frame)
noclipBtn.Size = UDim2.new(0,300,0,35)
noclipBtn.Position = UDim2.new(0,10,0,90)
noclipBtn.Text = "Noclip OFF"

noclipBtn.MouseButton1Click:Connect(function()
	noclip = not noclip
	noclipBtn.Text = noclip and "Noclip ON" or "Noclip OFF"
end)

-- Infinite Jump
local jumpBtn = Instance.new("TextButton", frame)
jumpBtn.Size = UDim2.new(0,300,0,35)
jumpBtn.Position = UDim2.new(0,10,0,130)
jumpBtn.Text = "Inf Jump OFF"

jumpBtn.MouseButton1Click:Connect(function()
	infiniteJump = not infiniteJump
	jumpBtn.Text = infiniteJump and "Inf Jump ON" or "Inf Jump OFF"
end)

uis.JumpRequest:Connect(function()
	if infiniteJump and player.Character then
		player.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
	end
end)

-- Teleport Tool
local tpBtn = Instance.new("TextButton", frame)
tpBtn.Size = UDim2.new(0,300,0,35)
tpBtn.Position = UDim2.new(0,10,0,170)
tpBtn.Text = "Click TP Tool"

tpBtn.MouseButton1Click:Connect(function()
	local tool = Instance.new("Tool")
	tool.RequiresHandle = false
	tool.Name = "ClickTP"
	tool.Activated:Connect(function()
		local mouse = player:GetMouse()
		if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
			player.Character.HumanoidRootPart.CFrame = CFrame.new(mouse.Hit.p + Vector3.new(0,5,0))
		end
	end)
	tool.Parent = player.Backpack
end)

-- FPS Boost
local fpsBtn = Instance.new("TextButton", frame)
fpsBtn.Size = UDim2.new(0,300,0,35)
fpsBtn.Position = UDim2.new(0,10,0,210)
fpsBtn.Text = "FPS Boost"

fpsBtn.MouseButton1Click:Connect(function()
	for _,v in pairs(game:GetDescendants()) do
		if v:IsA("BasePart") then
			v.Material = "Plastic"
			v.Reflectance = 0
		end
	end
	game.Lighting.GlobalShadows = false
	game.Lighting.FogEnd = 9e9
end)

-- ESP بسيط
local espBtn = Instance.new("TextButton", frame)
espBtn.Size = UDim2.new(0,300,0,35)
espBtn.Position = UDim2.new(0,10,0,250)
espBtn.Text = "ESP Players"

espBtn.MouseButton1Click:Connect(function()
	for _,plr in pairs(game.Players:GetPlayers()) do
		if plr ~= player and plr.Character then
			local highlight = Instance.new("Highlight", plr.Character)
			highlight.FillColor = Color3.fromRGB(255,0,0)
		end
	end
end)

-- الحركة
runService.RenderStepped:Connect(function()
	if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
		local hrp = player.Character.HumanoidRootPart

		-- Speed
		if player.Character:FindFirstChild("Humanoid") then
			player.Character.Humanoid.WalkSpeed = speed * 16
		end

		-- Fly
		if fly then
			local move = Vector3.new()
			if uis:IsKeyDown(Enum.KeyCode.W) then move = move + hrp.CFrame.LookVector end
			if uis:IsKeyDown(Enum.KeyCode.S) then move = move - hrp.CFrame.LookVector end
			if uis:IsKeyDown(Enum.KeyCode.A) then move = move - hrp.CFrame.RightVector end
			if uis:IsKeyDown(Enum.KeyCode.D) then move = move + hrp.CFrame.RightVector end
			if uis:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0,1,0) end
			if uis:IsKeyDown(Enum.KeyCode.LeftShift) then move = move - Vector3.new(0,1,0) end
			hrp.CFrame = hrp.CFrame + move * speed
		end

		-- Noclip
		if noclip then
			for _,v in pairs(player.Character:GetDescendants()) do
				if v:IsA("BasePart") then
					v.CanCollide = false
				end
			end
		end
	end
end)

print("Ghoti Ultimate Loaded 🔥")
