local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")
local Lighting = game:GetService("Lighting")

local VirtualInputManager = pcall(function()
	return game:GetService("VirtualInputManager")
end) and game:GetService("VirtualInputManager") or nil

local LocalPlayer = Players.LocalPlayer or Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui", 15)

local CFG = {
	GuiName = "UtilityMenuGui",
	ToggleKey = Enum.KeyCode.RightShift,
	BlockKey = Enum.KeyCode.F,
	WalkSpeed = 16,
	JumpPower = 50,
	RefreshRate = 0.25,
}

local function notify(msg)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "Utility Hub",
			Text = tostring(msg),
			Duration = 3,
		})
	end)
end

local oldGui = PlayerGui and PlayerGui:FindFirstChild(CFG.GuiName)
if oldGui then
	oldGui:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = CFG.GuiName
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = PlayerGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 320, 0, 210)
mainFrame.Position = UDim2.new(0.5, -160, 0.5, -105)
mainFrame.BackgroundColor3 = Color3.fromRGB(24, 26, 32)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -40, 0, 36)
titleLabel.Position = UDim2.new(0, 12, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "UTILITY HUB v4.23"
titleLabel.TextColor3 = Color3.fromRGB(240, 244, 248)
titleLabel.TextSize = 15
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = mainFrame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -34, 0, 4)
closeBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.TextSize = 13
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = mainFrame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 6)
closeCorner.Parent = closeBtn

local speedBtn = Instance.new("TextButton")
speedBtn.Size = UDim2.new(1, -24, 0, 34)
speedBtn.Position = UDim2.new(0, 12, 0, 48)
speedBtn.BackgroundColor3 = Color3.fromRGB(40, 44, 54)
speedBtn.Text = "Tốc độ: Mặc định (16)"
speedBtn.TextColor3 = Color3.new(1, 1, 1)
speedBtn.TextSize = 13
speedBtn.Font = Enum.Font.GothamSemibold
speedBtn.Parent = mainFrame

local speedCorner = Instance.new("UICorner")
speedCorner.CornerRadius = UDim.new(0, 6)
speedCorner.Parent = speedBtn

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -24, 0, 28)
statusLabel.Position = UDim2.new(0, 12, 1, -36)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Trạng thái: Sẵn sàng (RightShift ẩn/hiện)"
statusLabel.TextColor3 = Color3.fromRGB(160, 170, 185)
statusLabel.TextSize = 12
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = mainFrame

local fastSpeed = false

speedBtn.MouseButton1Click:Connect(function()
	fastSpeed = not fastSpeed
	local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.WalkSpeed = fastSpeed and 32 or CFG.WalkSpeed
	end
	speedBtn.Text = fastSpeed and "Tốc độ: Nhanh (32)" or "Tốc độ: Mặc định (16)"
end)

closeBtn.MouseButton1Click:Connect(function()
	screenGui:Destroy()
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and input.KeyCode == CFG.ToggleKey then
		mainFrame.Visible = not mainFrame.Visible
	end
end)

notify("Utility Hub đã tải xong!")
