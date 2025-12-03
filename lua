-- Modded Game Panel GUI by Calzone0131

local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local RunService = game:GetService("RunService")
local PlayerGui = Player:WaitForChild("PlayerGui")

local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ModdedGamePanel"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

-- MAIN FRAME (smaller now)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 260, 0, 300) -- smaller height
MainFrame.Position = UDim2.new(0.03, 0, 0.32, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(80, 80, 80)
UIStroke.Thickness = 2
UIStroke.Parent = MainFrame

-- TITLE LABEL
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -50, 0, 36)
TitleLabel.Position = UDim2.new(0, 10, 0, 5)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Modded Game Panel"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextScaled = true
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = MainFrame

-- MINIMIZE BUTTON (smaller and centered)
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 20, 0, 20) -- smaller
MinBtn.Position = UDim2.new(1, -35, 0, 10) -- vertically centered with title
MinBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
MinBtn.Text = "˅"
MinBtn.TextScaled = true
MinBtn.Parent = MainFrame
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 5)

-- BUTTON HOLDER
local ButtonFrame = Instance.new("Frame")
ButtonFrame.Size = UDim2.new(1, -20, 1, -70)
ButtonFrame.Position = UDim2.new(0, 10, 0, 60)
ButtonFrame.BackgroundTransparency = 1
ButtonFrame.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout", ButtonFrame)
UIListLayout.Padding = UDim.new(0, 6)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- BUTTON CREATOR
local function CreateBtn(name, isToggle)
	local b = Instance.new("TextButton")
	b.Name = name
	b.Size = UDim2.new(1, 0, 0, 36)
	b.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.TextScaled = true
	b.Text = isToggle and (name.." (Off)") or name
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
	b.Parent = ButtonFrame
	return b
end

-- MAIN BUTTONS
local SpeedBtn = CreateBtn("Speed Boost", true)
local NoClipBtn = CreateBtn("NoClip", true)
local SaveMenuBtn = CreateBtn("Save Position", false)
local TPMenuBtn = CreateBtn("Teleport to Saved Position", false)

-- SUB MENU CREATOR
local function createSubMenu()
	local f = Instance.new("Frame")
	f.Size = UDim2.new(1, -20, 1, -70)
	f.Position = UDim2.new(0, 10, 0, 60)
	f.BackgroundTransparency = 1
	f.Visible = false
	f.Parent = MainFrame
	local l = Instance.new("UIListLayout", f)
	l.Padding = UDim.new(0, 6)
	return f
end

local SaveMenu = createSubMenu()
local TeleportMenu = createSubMenu()

local function AddSubBtn(parent, name)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, 36)
	b.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.TextScaled = true
	b.Text = name
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
	b.Parent = parent
	return b
end

local Save1 = AddSubBtn(SaveMenu, "Save Position 1")
local Save2 = AddSubBtn(SaveMenu, "Save Position 2")
local Save3 = AddSubBtn(SaveMenu, "Save Position 3")
local SaveBack = AddSubBtn(SaveMenu, "< Back")

local Tele1 = AddSubBtn(TeleportMenu, "Teleport Position 1")
local Tele2 = AddSubBtn(TeleportMenu, "Teleport Position 2")
local Tele3 = AddSubBtn(TeleportMenu, "Teleport Position 3")
local TeleBack = AddSubBtn(TeleportMenu, "< Back")

-- MADE BY LABEL
local MadeBy = Instance.new("TextLabel")
MadeBy.Size = UDim2.new(1, -20, 0, 25)
MadeBy.Position = UDim2.new(0, 10, 1, -30)
MadeBy.BackgroundTransparency = 1
MadeBy.Text = "Made by Calzone0131"
MadeBy.TextScaled = true
MadeBy.TextColor3 = Color3.fromRGB(200, 200, 200)
MadeBy.Parent = MainFrame

-- MINIMIZE (NO DISABLING ANYTHING)
local minimized = false
MinBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	MainFrame.Size = minimized and UDim2.new(0, 80, 0, 40) or UDim2.new(0, 260, 0, 300)
	ButtonFrame.Visible = not minimized
	SaveMenu.Visible = false
	TeleportMenu.Visible = false
	MadeBy.Visible = not minimized
	MinBtn.Text = minimized and "˄" or "˅"
end)

-- MENU SWITCHING
SaveMenuBtn.MouseButton1Click:Connect(function()
	ButtonFrame.Visible = false
	SaveMenu.Visible = true
end)
TPMenuBtn.MouseButton1Click:Connect(function()
	ButtonFrame.Visible = false
	TeleportMenu.Visible = true
end)
SaveBack.MouseButton1Click:Connect(function()
	SaveMenu.Visible = false
	ButtonFrame.Visible = true
end)
TeleBack.MouseButton1Click:Connect(function()
	TeleportMenu.Visible = false
	ButtonFrame.Visible = true
end)

-- SPEED BOOST (VERY FAST)
local speedOn = false
local defaultSpeed = Humanoid.WalkSpeed

SpeedBtn.MouseButton1Click:Connect(function()
	speedOn = not speedOn
	Humanoid.WalkSpeed = speedOn and 70 or defaultSpeed
	SpeedBtn.Text = "Speed Boost (" .. (speedOn and "On" or "Off") .. ")"
end)

-- NOCLIP (NO MORE SHAKY WALK)
local noClip = false

NoClipBtn.MouseButton1Click:Connect(function()
	noClip = not noClip
	NoClipBtn.Text = "NoClip (" .. (noClip and "On" or "Off") .. ")"
end)

RunService.Stepped:Connect(function()
	if noClip then
		Character = Player.Character
		if Character then
			for _, v in ipairs(Character:GetDescendants()) do
				if v:IsA("BasePart") then v.CanCollide = false end
			end
		end
	end
end)

-- SAVE / TELEPORT
local savedPositions = {}

local function savePos(slot)
	local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
	if root then savedPositions[slot] = root.Position end
end

local function tpTo(slot)
	local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
	if root and savedPositions[slot] then
		root.CFrame = CFrame.new(savedPositions[slot])
	end
end

Save1.MouseButton1Click:Connect(function() savePos(1) end)
Save2.MouseButton1Click:Connect(function() savePos(2) end)
Save3.MouseButton1Click:Connect(function() savePos(3) end)

Tele1.MouseButton1Click:Connect(function() tpTo(1) end)
Tele2.MouseButton1Click:Connect(function() tpTo(2) end)
Tele3.MouseButton1Click:Connect(function() tpTo(3) end)
