local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local MarketplaceService = game:GetService("MarketplaceService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "CommandInterface"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 600, 0, 360)
mainFrame.Position = UDim2.new(0.5, -300, 0.5, -180)
mainFrame.BackgroundColor3 = Color3.fromRGB(32, 33, 36)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Parent = gui

local commandsList = Instance.new("ScrollingFrame")
commandsList.Name = "CommandsList"
commandsList.Size = UDim2.new(0, 250, 0, 285)
commandsList.Position = UDim2.new(0, 20, 0, 60)
commandsList.BackgroundColor3 = Color3.fromRGB(25, 26, 30)
commandsList.BorderSizePixel = 0
commandsList.ScrollBarThickness = 5
commandsList.ScrollBarImageColor3 = Color3.fromRGB(90, 92, 100)
commandsList.CanvasSize = UDim2.new(0, 0, 0, 0)
commandsList.AutomaticCanvasSize = Enum.AutomaticSize.Y
commandsList.ScrollingDirection = Enum.ScrollingDirection.Y
commandsList.Parent = mainFrame

local commandsCorner = Instance.new("UICorner")
commandsCorner.CornerRadius = UDim.new(0, 8)
commandsCorner.Parent = commandsList

local commandsPadding = Instance.new("UIPadding")
commandsPadding.PaddingTop = UDim.new(0, 8)
commandsPadding.PaddingBottom = UDim.new(0, 8)
commandsPadding.PaddingLeft = UDim.new(0, 10)
commandsPadding.PaddingRight = UDim.new(0, 10)
commandsPadding.Parent = commandsList

local commandsLayout = Instance.new("UIListLayout")
commandsLayout.Padding = UDim.new(0, 5)
commandsLayout.SortOrder = Enum.SortOrder.LayoutOrder
commandsLayout.Parent = commandsList

local commands = {
	"AVAILABLE COMMANDS:",
	"/fly (number)",
	"/unfly",
	"/speed (number)",
	"/jumppower (number)",
	"/spin (number)",
	"/unspin",
	"/noclip",
	"/clip",
	"/fling",
	"/unfling",
	"/emote (ID)",
	"/playmusic (ID)",
	"/stopmusic",
	"/day",
	"/night",
	"/gravity (number)",
	"/nogravity",
	"/sit",
	"/jump",
	"/reset",
	"/rejoin",
}

for index, command in ipairs(commands) do
	local commandLabel = Instance.new("TextLabel")
	commandLabel.Name = "Command_" .. index
	commandLabel.Size = UDim2.new(1, 0, 0, 30)
	commandLabel.BackgroundTransparency = 1
	commandLabel.Text = command
	commandLabel.TextColor3 = Color3.fromRGB(235, 235, 235)
	commandLabel.TextSize = 14
	commandLabel.Font = Enum.Font.Code
	commandLabel.TextXAlignment = Enum.TextXAlignment.Left
	commandLabel.LayoutOrder = index
	commandLabel.Parent = commandsList
end

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(70, 71, 75)
mainStroke.Thickness = 1
mainStroke.Parent = mainFrame

local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 45)
titleBar.BackgroundColor3 = Color3.fromRGB(43, 44, 48)
titleBar.BorderSizePixel = 0
titleBar.Active = true
titleBar.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 10)
titleCorner.Parent = titleBar

local titleFix = Instance.new("Frame")
titleFix.Size = UDim2.new(1, 0, 0, 10)
titleFix.Position = UDim2.new(0, 0, 1, -10)
titleFix.BackgroundColor3 = Color3.fromRGB(43, 44, 48)
titleFix.BorderSizePixel = 0
titleFix.Parent = titleBar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(0, 190, 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Cosmora"
title.TextColor3 = Color3.fromRGB(235, 235, 235)
title.TextSize = 16
title.Font = Enum.Font.GothamMedium
title.TextXAlignment = Enum.TextXAlignment.Left
title.Active = false
title.Parent = titleBar

local openButton = Instance.new("TextButton")
openButton.Name = "OpenCommandBar"
openButton.Size = UDim2.new(0, 135, 0, 30)
openButton.Position = UDim2.new(1, -245, 0, 7)
openButton.BackgroundColor3 = Color3.fromRGB(65, 105, 180)
openButton.BorderSizePixel = 0
openButton.Text = "Cmd bar"
openButton.TextColor3 = Color3.fromRGB(255, 255, 255)
openButton.TextSize = 12
openButton.Font = Enum.Font.GothamBold
openButton.AutoButtonColor = false
openButton.Parent = titleBar

local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(0, 7)
openCorner.Parent = openButton

local minimizeButton = Instance.new("TextButton")
minimizeButton.Name = "Minimize"
minimizeButton.Size = UDim2.new(0, 35, 0, 30)
minimizeButton.Position = UDim2.new(1, -105, 0, 7)
minimizeButton.BackgroundColor3 = Color3.fromRGB(55, 56, 60)
minimizeButton.BorderSizePixel = 0
minimizeButton.Text = "—"
minimizeButton.TextColor3 = Color3.fromRGB(235, 235, 235)
minimizeButton.TextSize = 17
minimizeButton.Font = Enum.Font.GothamBold
minimizeButton.AutoButtonColor = false
minimizeButton.Parent = titleBar

local minimizeCorner = Instance.new("UICorner")
minimizeCorner.CornerRadius = UDim.new(0, 7)
minimizeCorner.Parent = minimizeButton

local closeButton = Instance.new("TextButton")
closeButton.Name = "Close"
closeButton.Size = UDim2.new(0, 35, 0, 30)
closeButton.Position = UDim2.new(1, -65, 0, 7)
closeButton.BackgroundColor3 = Color3.fromRGB(65, 40, 44)
closeButton.BorderSizePixel = 0
closeButton.Text = "×"
closeButton.TextColor3 = Color3.fromRGB(255, 125, 130)
closeButton.TextSize = 20
closeButton.Font = Enum.Font.GothamBold
closeButton.AutoButtonColor = false
closeButton.Parent = titleBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 7)
closeCorner.Parent = closeButton

local musicFrame = Instance.new("Frame")
musicFrame.Name = "MusicFrame"
musicFrame.Size = UDim2.new(0, 280, 0, 360)
musicFrame.Position = UDim2.new(0, 620, 0, 0)
musicFrame.BackgroundColor3 = Color3.fromRGB(32, 33, 36)
musicFrame.BorderSizePixel = 0
musicFrame.Active = true
musicFrame.Parent = mainFrame

local musicCorner = Instance.new("UICorner")
musicCorner.CornerRadius = UDim.new(0, 10)
musicCorner.Parent = musicFrame

local musicStroke = Instance.new("UIStroke")
musicStroke.Color = Color3.fromRGB(70, 71, 75)
musicStroke.Thickness = 1
musicStroke.Parent = musicFrame

local musicTitleBar = Instance.new("Frame")
musicTitleBar.Name = "TitleBar"
musicTitleBar.Size = UDim2.new(1, 0, 0, 45)
musicTitleBar.BackgroundColor3 = Color3.fromRGB(43, 44, 48)
musicTitleBar.BorderSizePixel = 0
musicTitleBar.Parent = musicFrame

local musicTitleCorner = Instance.new("UICorner")
musicTitleCorner.CornerRadius = UDim.new(0, 10)
musicTitleCorner.Parent = musicTitleBar

local musicTitleFix = Instance.new("Frame")
musicTitleFix.Size = UDim2.new(1, 0, 0, 10)
musicTitleFix.Position = UDim2.new(0, 0, 1, -10)
musicTitleFix.BackgroundColor3 = Color3.fromRGB(43, 44, 48)
musicTitleFix.BorderSizePixel = 0
musicTitleFix.Parent = musicTitleBar

local musicTitle = Instance.new("TextLabel")
musicTitle.Size = UDim2.new(1, -30, 1, 0)
musicTitle.Position = UDim2.new(0, 15, 0, 0)
musicTitle.BackgroundTransparency = 1
musicTitle.Text = "Music Player"
musicTitle.TextColor3 = Color3.fromRGB(235, 235, 235)
musicTitle.TextSize = 16
musicTitle.Font = Enum.Font.GothamMedium
musicTitle.TextXAlignment = Enum.TextXAlignment.Left
musicTitle.Parent = musicTitleBar

local musicImage = Instance.new("ImageLabel")
musicImage.Name = "MusicImage"
musicImage.Size = UDim2.new(0, 150, 0, 150)
musicImage.Position = UDim2.new(0.5, -75, 0, 65)
musicImage.BackgroundColor3 = Color3.fromRGB(25, 26, 30)
musicImage.BorderSizePixel = 0
musicImage.Image = ""
musicImage.ScaleType = Enum.ScaleType.Crop
musicImage.Parent = musicFrame

local musicImageCorner = Instance.new("UICorner")
musicImageCorner.CornerRadius = UDim.new(0, 10)
musicImageCorner.Parent = musicImage

local musicImageStroke = Instance.new("UIStroke")
musicImageStroke.Color = Color3.fromRGB(70, 71, 75)
musicImageStroke.Thickness = 1
musicImageStroke.Parent = musicImage

local musicName = Instance.new("TextLabel")
musicName.Name = "MusicName"
musicName.Size = UDim2.new(1, -30, 0, 40)
musicName.Position = UDim2.new(0, 15, 0, 225)
musicName.BackgroundTransparency = 1
musicName.Text = "No music loaded"
musicName.TextColor3 = Color3.fromRGB(235, 235, 235)
musicName.TextSize = 14
musicName.Font = Enum.Font.GothamMedium
musicName.TextTruncate = Enum.TextTruncate.AtEnd
musicName.Parent = musicFrame

local musicIdBox = Instance.new("TextBox")
musicIdBox.Name = "MusicIdBox"
musicIdBox.Size = UDim2.new(1, -30, 0, 40)
musicIdBox.Position = UDim2.new(0, 15, 0, 265)
musicIdBox.BackgroundColor3 = Color3.fromRGB(39, 40, 45)
musicIdBox.BorderSizePixel = 0
musicIdBox.PlaceholderText = "Roblox Audio ID"
musicIdBox.PlaceholderColor3 = Color3.fromRGB(110, 112, 120)
musicIdBox.Text = ""
musicIdBox.TextColor3 = Color3.fromRGB(240, 240, 240)
musicIdBox.TextSize = 13
musicIdBox.Font = Enum.Font.Code
musicIdBox.ClearTextOnFocus = false
musicIdBox.TextXAlignment = Enum.TextXAlignment.Left
musicIdBox.Parent = musicFrame

local musicIdCorner = Instance.new("UICorner")
musicIdCorner.CornerRadius = UDim.new(0, 7)
musicIdCorner.Parent = musicIdBox

local musicIdPadding = Instance.new("UIPadding")
musicIdPadding.PaddingLeft = UDim.new(0, 10)
musicIdPadding.Parent = musicIdBox

local loadMusicButton = Instance.new("TextButton")
loadMusicButton.Name = "Load"
loadMusicButton.Size = UDim2.new(0, 75, 0, 35)
loadMusicButton.Position = UDim2.new(0, 15, 0, 312)
loadMusicButton.BackgroundColor3 = Color3.fromRGB(65, 105, 180)
loadMusicButton.BorderSizePixel = 0
loadMusicButton.Text = "LOAD"
loadMusicButton.TextColor3 = Color3.fromRGB(255, 255, 255)
loadMusicButton.TextSize = 11
loadMusicButton.Font = Enum.Font.GothamBold
loadMusicButton.AutoButtonColor = false
loadMusicButton.Parent = musicFrame

local loadMusicCorner = Instance.new("UICorner")
loadMusicCorner.CornerRadius = UDim.new(0, 7)
loadMusicCorner.Parent = loadMusicButton

local playMusicButton = Instance.new("TextButton")
playMusicButton.Name = "Play"
playMusicButton.Size = UDim2.new(0, 75, 0, 35)
playMusicButton.Position = UDim2.new(0, 100, 0, 312)
playMusicButton.BackgroundColor3 = Color3.fromRGB(55, 120, 75)
playMusicButton.BorderSizePixel = 0
playMusicButton.Text = "PLAY"
playMusicButton.TextColor3 = Color3.fromRGB(255, 255, 255)
playMusicButton.TextSize = 11
playMusicButton.Font = Enum.Font.GothamBold
playMusicButton.AutoButtonColor = false
playMusicButton.Parent = musicFrame

local playMusicCorner = Instance.new("UICorner")
playMusicCorner.CornerRadius = UDim.new(0, 7)
playMusicCorner.Parent = playMusicButton

local stopMusicButton = Instance.new("TextButton")
stopMusicButton.Name = "Stop"
stopMusicButton.Size = UDim2.new(0, 75, 0, 35)
stopMusicButton.Position = UDim2.new(0, 185, 0, 312)
stopMusicButton.BackgroundColor3 = Color3.fromRGB(150, 55, 65)
stopMusicButton.BorderSizePixel = 0
stopMusicButton.Text = "STOP"
stopMusicButton.TextColor3 = Color3.fromRGB(255, 255, 255)
stopMusicButton.TextSize = 11
stopMusicButton.Font = Enum.Font.GothamBold
stopMusicButton.AutoButtonColor = false
stopMusicButton.Parent = musicFrame

local stopMusicCorner = Instance.new("UICorner")
stopMusicCorner.CornerRadius = UDim.new(0, 7)
stopMusicCorner.Parent = stopMusicButton

local commandBar = Instance.new("Frame")
commandBar.Name = "CommandBar"
commandBar.Size = UDim2.new(0, 520, 0, 58)
commandBar.Position = UDim2.new(1, -540, 1, -78)
commandBar.BackgroundColor3 = Color3.fromRGB(25, 26, 30)
commandBar.BorderSizePixel = 0
commandBar.Visible = false
commandBar.Active = true
commandBar.ZIndex = 10
commandBar.Parent = gui

local commandCorner = Instance.new("UICorner")
commandCorner.CornerRadius = UDim.new(0, 10)
commandCorner.Parent = commandBar

local commandStroke = Instance.new("UIStroke")
commandStroke.Color = Color3.fromRGB(70, 72, 78)
commandStroke.Thickness = 1
commandStroke.Parent = commandBar

local commandDragArea = Instance.new("TextButton")
commandDragArea.Name = "DragArea"
commandDragArea.Size = UDim2.new(0, 58, 1, 0)
commandDragArea.Position = UDim2.new(0, 0, 0, 0)
commandDragArea.BackgroundTransparency = 1
commandDragArea.Text = "CMD"
commandDragArea.TextColor3 = Color3.fromRGB(150, 153, 160)
commandDragArea.TextSize = 12
commandDragArea.Font = Enum.Font.GothamBold
commandDragArea.AutoButtonColor = false
commandDragArea.ZIndex = 11
commandDragArea.Parent = commandBar

local commandBox = Instance.new("TextBox")
commandBox.Name = "CommandBox"
commandBox.Size = UDim2.new(1, -170, 0, 40)
commandBox.Position = UDim2.new(0, 60, 0, 9)
commandBox.BackgroundColor3 = Color3.fromRGB(39, 40, 45)
commandBox.BorderSizePixel = 0
commandBox.PlaceholderText = "Da command bar : "
commandBox.PlaceholderColor3 = Color3.fromRGB(110, 112, 120)
commandBox.Text = ""
commandBox.TextColor3 = Color3.fromRGB(240, 240, 240)
commandBox.TextSize = 14
commandBox.Font = Enum.Font.Code
commandBox.TextXAlignment = Enum.TextXAlignment.Left
commandBox.ClearTextOnFocus = false
commandBox.ZIndex = 11
commandBox.Parent = commandBar

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 7)
boxCorner.Parent = commandBox

local boxPadding = Instance.new("UIPadding")
boxPadding.PaddingLeft = UDim.new(0, 10)
boxPadding.Parent = commandBox

local runButton = Instance.new("TextButton")
runButton.Name = "Run"
runButton.Size = UDim2.new(0, 65, 0, 40)
runButton.Position = UDim2.new(1, -105, 0, 9)
runButton.BackgroundColor3 = Color3.fromRGB(65, 105, 180)
runButton.BorderSizePixel = 0
runButton.Text = "RUN"
runButton.TextColor3 = Color3.fromRGB(255, 255, 255)
runButton.TextSize = 11
runButton.Font = Enum.Font.GothamBold
runButton.AutoButtonColor = false
runButton.ZIndex = 11
runButton.Parent = commandBar

local runCorner = Instance.new("UICorner")
runCorner.CornerRadius = UDim.new(0, 7)
runCorner.Parent = runButton

local commandClose = Instance.new("TextButton")
commandClose.Name = "Close"
commandClose.Size = UDim2.new(0, 28, 0, 28)
commandClose.Position = UDim2.new(1, -34, 0, 3)
commandClose.BackgroundColor3 = Color3.fromRGB(65, 40, 44)
commandClose.BorderSizePixel = 0
commandClose.Text = "×"
commandClose.TextColor3 = Color3.fromRGB(255, 125, 130)
commandClose.TextSize = 18
commandClose.Font = Enum.Font.GothamBold
commandClose.AutoButtonColor = false
commandClose.ZIndex = 12
commandClose.Parent = commandBar

local commandCloseCorner = Instance.new("UICorner")
commandCloseCorner.CornerRadius = UDim.new(0, 7)
commandCloseCorner.Parent = commandClose

local warning = Instance.new("Frame")
warning.Name = "CloseWarning"
warning.Size = UDim2.new(0, 400, 0, 190)
warning.Position = UDim2.new(0.5, -200, 0.5, -95)
warning.BackgroundColor3 = Color3.fromRGB(35, 36, 40)
warning.BorderSizePixel = 0
warning.Visible = false
warning.ZIndex = 50
warning.Parent = gui

local warningCorner = Instance.new("UICorner")
warningCorner.CornerRadius = UDim.new(0, 12)
warningCorner.Parent = warning

local warningStroke = Instance.new("UIStroke")
warningStroke.Color = Color3.fromRGB(80, 81, 87)
warningStroke.Thickness = 1
warningStroke.Parent = warning

local warningTitle = Instance.new("TextLabel")
warningTitle.Size = UDim2.new(1, -40, 0, 35)
warningTitle.Position = UDim2.new(0, 20, 0, 18)
warningTitle.BackgroundTransparency = 1
warningTitle.Text = "Close Command Center?"
warningTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
warningTitle.TextSize = 18
warningTitle.Font = Enum.Font.GothamBold
warningTitle.TextXAlignment = Enum.TextXAlignment.Left
warningTitle.ZIndex = 51
warningTitle.Parent = warning

local warningText = Instance.new("TextLabel")
warningText.Size = UDim2.new(1, -40, 0, 55)
warningText.Position = UDim2.new(0, 20, 0, 58)
warningText.BackgroundTransparency = 1
warningText.Text = "Are you sure you want to close this window?"
warningText.TextColor3 = Color3.fromRGB(160, 162, 168)
warningText.TextSize = 13
warningText.Font = Enum.Font.Gotham
warningText.TextXAlignment = Enum.TextXAlignment.Left
warningText.ZIndex = 51
warningText.Parent = warning

local cancelButton = Instance.new("TextButton")
cancelButton.Size = UDim2.new(0, 110, 0, 40)
cancelButton.Position = UDim2.new(1, -240, 1, -55)
cancelButton.BackgroundColor3 = Color3.fromRGB(55, 56, 61)
cancelButton.BorderSizePixel = 0
cancelButton.Text = "CANCEL"
cancelButton.TextColor3 = Color3.fromRGB(230, 230, 230)
cancelButton.TextSize = 11
cancelButton.Font = Enum.Font.GothamBold
cancelButton.ZIndex = 51
cancelButton.Parent = warning

local cancelCorner = Instance.new("UICorner")
cancelCorner.CornerRadius = UDim.new(0, 7)
cancelCorner.Parent = cancelButton

local confirmButton = Instance.new("TextButton")
confirmButton.Size = UDim2.new(0, 110, 0, 40)
confirmButton.Position = UDim2.new(1, -120, 1, -55)
confirmButton.BackgroundColor3 = Color3.fromRGB(150, 55, 65)
confirmButton.BorderSizePixel = 0
confirmButton.Text = "CLOSE"
confirmButton.TextColor3 = Color3.fromRGB(255, 255, 255)
confirmButton.TextSize = 11
confirmButton.Font = Enum.Font.GothamBold
confirmButton.ZIndex = 51
confirmButton.Parent = warning

local confirmCorner = Instance.new("UICorner")
confirmCorner.CornerRadius = UDim.new(0, 7)
confirmCorner.Parent = confirmButton

local flinging = false
local flingPower = 100
local flingConnection
local walkFlinging = false
local walkFlingConnection
local spinning = false
local spinSpeed = 0
local minimized = false
local noclip = false
local noclipConnection

local flying = false
local flySpeed = 50
local flyConnection
local flyVelocity
local flyOrientation
local flyAttachment

local musicSound = Instance.new("Sound")
musicSound.Name = "CosmoraMusic"
musicSound.Volume = 0.5
musicSound.Looped = true
musicSound.Parent = gui

local currentMusicId = nil
local currentEmoteTrack = nil

local function getMusicId()
	local text = musicIdBox.Text
	local id = text:match("%d+")

	if not id then
		return nil
	end

	return tonumber(id)
end

local function loadMusic()
	local musicId = getMusicId()

	if not musicId then
		musicName.Text = "Invalid audio ID"
		musicImage.Image = ""
		currentMusicId = nil
		return
	end

	musicName.Text = "Loading..."
	musicImage.Image = "rbxthumb://type=Asset&id=" .. musicId .. "&w=420&h=420"

	local success, result = pcall(function()
		return MarketplaceService:GetProductInfo(musicId, Enum.InfoType.Asset)
	end)

	if success and result then
		if result.AssetTypeId == Enum.AssetType.Audio or result.AssetTypeId == 3 then
			musicName.Text = result.Name or "Unknown audio"
			currentMusicId = musicId
			musicSound.SoundId = "rbxassetid://" .. musicId
		else
			musicName.Text = "This is not an audio"
			currentMusicId = nil
			musicSound:Stop()
		end
	else
		musicName.Text = "Unable to load audio"
		currentMusicId = nil
		musicImage.Image = ""
		musicSound:Stop()
	end
end

local function playMusic()
	local musicId = currentMusicId or getMusicId()

	if not musicId then
		musicName.Text = "Load an audio first"
		return
	end

	if currentMusicId ~= musicId then
		loadMusic()
		task.wait(0.2)
	end

	musicSound.SoundId = "rbxassetid://" .. musicId
	musicSound:Play()
end

local function stopMusic()
	musicSound:Stop()
end

local function playEmote(animationId)
	local character = player.Character

	if not character then
		return
	end

	local humanoid = character:FindFirstChildOfClass("Humanoid")

	if not humanoid then
		return
	end

	local animator = humanoid:FindFirstChildOfClass("Animator")

	if not animator then
		animator = Instance.new("Animator")
		animator.Parent = humanoid
	end

	if currentEmoteTrack then
		pcall(function()
			currentEmoteTrack:Stop()
			currentEmoteTrack:Destroy()
		end)

		currentEmoteTrack = nil
	end

	local animation = Instance.new("Animation")
	animation.AnimationId = "rbxassetid://" .. animationId

	local success, track = pcall(function()
		return animator:LoadAnimation(animation)
	end)

	if success and track then
		currentEmoteTrack = track

		local playSuccess = pcall(function()
			track:Play()
		end)

		if not playSuccess then
			currentEmoteTrack = nil
			track:Destroy()
		end
	end

	animation:Destroy()
end

loadMusicButton.MouseButton1Click:Connect(loadMusic)
playMusicButton.MouseButton1Click:Connect(playMusic)
stopMusicButton.MouseButton1Click:Connect(stopMusic)

musicIdBox.FocusLost:Connect(function(enterPressed)
	if enterPressed then
		loadMusic()
	end
end)

local function executeCommand()
	local text = commandBox.Text

	local command, argument = text:match("^%s*(/%S+)%s*(.-)%s*$")

	if not command then
		return
	end

	command = command:lower()

	if command == "/spin" then
		local speed = tonumber(argument)

		if speed then
			spinSpeed = speed
			spinning = true
		end

	elseif command == "/unspin" then
		spinning = false
		spinSpeed = 0

	elseif command == "/speed" then
		local speed = tonumber(argument)

		if speed then
			local character = player.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid.WalkSpeed = speed
			end
		end

	elseif command == "/jumppower" then
		local jp = tonumber(argument)

		if jp then
			local character = player.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid.JumpPower = jp
			end
		end

	elseif command == "/fly" then
		local speed = tonumber(argument)

		if speed then
			flySpeed = speed
		else
			flySpeed = 50
		end

		flying = true

		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local root = character and character:FindFirstChild("HumanoidRootPart")

		if root and humanoid then
			if flyConnection then
				flyConnection:Disconnect()
			end

			if flyVelocity then
				flyVelocity:Destroy()
			end

			if flyOrientation then
				flyOrientation:Destroy()
			end

			if flyAttachment then
				flyAttachment:Destroy()
			end

			humanoid.AutoRotate = false

			flyAttachment = Instance.new("Attachment")
			flyAttachment.Name = "FlyAttachment"
			flyAttachment.Parent = root

			flyVelocity = Instance.new("LinearVelocity")
			flyVelocity.Name = "FlyVelocity"
			flyVelocity.Attachment0 = flyAttachment
			flyVelocity.MaxForce = math.huge
			flyVelocity.VectorVelocity = Vector3.zero
			flyVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
			flyVelocity.Parent = root

			flyOrientation = Instance.new("AlignOrientation")
			flyOrientation.Name = "FlyOrientation"
			flyOrientation.Attachment0 = flyAttachment
			flyOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
			flyOrientation.MaxTorque = math.huge
			flyOrientation.Responsiveness = 25
			flyOrientation.Parent = root

			flyConnection = RunService.RenderStepped:Connect(function()
				if not flying or not root.Parent then
					return
				end

				local camera = workspace.CurrentCamera
				local cameraCFrame = camera.CFrame

				local direction = Vector3.zero

				if UserInputService:IsKeyDown(Enum.KeyCode.W) then
					direction += cameraCFrame.LookVector
				end

				if UserInputService:IsKeyDown(Enum.KeyCode.S) then
					direction -= cameraCFrame.LookVector
				end

				if UserInputService:IsKeyDown(Enum.KeyCode.A) then
					direction -= cameraCFrame.RightVector
				end

				if UserInputService:IsKeyDown(Enum.KeyCode.D) then
					direction += cameraCFrame.RightVector
				end

				if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
					direction += Vector3.yAxis
				end

				if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
					direction -= Vector3.yAxis
				end

				if direction.Magnitude > 0 then
					direction = direction.Unit
				end

				flyVelocity.VectorVelocity = direction * flySpeed

				local lookDirection = cameraCFrame.LookVector

				if lookDirection.Magnitude > 0 then
					flyOrientation.CFrame = CFrame.lookAt(
						Vector3.zero,
						lookDirection
					)
				end
			end)
		end

	elseif command == "/unfly" then
		flying = false

		if flyConnection then
			flyConnection:Disconnect()
			flyConnection = nil
		end

		if flyVelocity then
			flyVelocity:Destroy()
			flyVelocity = nil
		end

		if flyOrientation then
			flyOrientation:Destroy()
			flyOrientation = nil
		end

		if flyAttachment then
			flyAttachment:Destroy()
			flyAttachment = nil
		end

		local character = player.Character

		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid.AutoRotate = true
			end
		end

	elseif command == "/noclip" then
		noclip = true

		if noclipConnection then
			noclipConnection:Disconnect()
		end

		noclipConnection = RunService.Stepped:Connect(function()
			if not noclip then
				return
			end

			local character = player.Character

			if not character then
				return
			end

			for _, part in ipairs(character:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = false
				end
			end
		end)

	elseif command == "/clip" then
		noclip = false

		if noclipConnection then
			noclipConnection:Disconnect()
			noclipConnection = nil
		end

		local character = player.Character

		if character then
			for _, part in ipairs(character:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = true
				end
			end
		end

	elseif command == "/fling" then
		local LocalPlayer = Players.LocalPlayer

		local function startWalkFling(char)
			local Root = char:WaitForChild("HumanoidRootPart")
			local Humanoid = char:WaitForChild("Humanoid")

			walkFlinging = true
			Root.CanCollide = false

			task.spawn(function()
				while walkFlinging and Root and Root.Parent and Humanoid and Humanoid.Parent do
					RunService.Heartbeat:Wait()

					local state = Humanoid:GetState()

					if state ~= Enum.HumanoidStateType.Jumping
						and state ~= Enum.HumanoidStateType.Freefall then

						local vel = Root.Velocity

						Root.Velocity = vel * 99999999

						RunService.RenderStepped:Wait()

						Root.Velocity = vel

						RunService.Stepped:Wait()

						Root.Velocity = vel
					end
				end
			end)
		end

		if LocalPlayer.Character then
			startWalkFling(LocalPlayer.Character)
		end

	elseif command == "/unfling" then
		walkFlinging = false

		if walkFlingConnection then
			walkFlingConnection:Disconnect()
			walkFlingConnection = nil
		end

		local character = player.Character
		local root = character and character:FindFirstChild("HumanoidRootPart")

		if root then
			root.CanCollide = true
		end

	elseif command == "/emote" then
		local animationId = argument:match("%d+")

		if animationId then
			playEmote(tonumber(animationId))
		end

	elseif command == "/playmusic" then
		local musicId = argument:match("%d+")

		if musicId then
			musicIdBox.Text = musicId
			loadMusic()

			task.wait(0.2)

			if currentMusicId then
				playMusic()
			end
		end

	elseif command == "/stopmusic" then
		stopMusic()

	elseif command == "/day" then
		Lighting.ClockTime = 14

	elseif command == "/night" then
		Lighting.ClockTime = 0

	elseif command == "/gravity" then
		local gravity = tonumber(argument)

		if gravity then
			workspace.Gravity = gravity
		end

	elseif command == "/nogravity" then
		workspace.Gravity = 0

	elseif command == "/sit" then
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")

		if humanoid then
			humanoid.Sit = true
		end

	elseif command == "/jump" then
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")

		if humanoid then
			humanoid.Jump = true
		end

	elseif command == "/reset" then
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")

		if humanoid then
			humanoid.Health = 0
		end

	elseif command == "/rejoin" then
		TeleportService:Teleport(game.PlaceId, player)
	end
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end

	if (input.KeyCode == Enum.KeyCode.M or input.KeyCode == Enum.KeyCode.Semicolon) and commandBar.Visible then
		task.wait(0.1)
		commandBox:CaptureFocus()
		commandBox.Text = ""
	end
end)

openButton.MouseButton1Click:Connect(function()
	commandBar.Visible = true
	openButton.Visible = false
	commandBox:CaptureFocus()
end)

commandClose.MouseButton1Click:Connect(function()
	commandBar.Visible = false

	if not minimized then
		openButton.Visible = true
	end
end)

runButton.MouseButton1Click:Connect(executeCommand)

commandBox.FocusLost:Connect(function(enterPressed)
	if enterPressed then
		executeCommand()
	end
end)

minimizeButton.MouseButton1Click:Connect(function()
	minimized = not minimized

	if minimized then
		mainFrame.Size = UDim2.new(0, 600, 0, 45)
		commandsList.Visible = false
		musicFrame.Visible = false
		openButton.Visible = false
	else
		mainFrame.Size = UDim2.new(0, 600, 0, 360)
		commandsList.Visible = true
		musicFrame.Visible = true

		if not commandBar.Visible then
			openButton.Visible = true
		end
	end
end)

closeButton.MouseButton1Click:Connect(function()
	warning.Visible = true
end)

cancelButton.MouseButton1Click:Connect(function()
	warning.Visible = false
end)

confirmButton.MouseButton1Click:Connect(function()
	spinning = false
	flying = false
	noclip = false
	walkFlinging = false

	if flyConnection then
		flyConnection:Disconnect()
	end

	if noclipConnection then
		noclipConnection:Disconnect()
	end

	musicSound:Stop()

	if currentEmoteTrack then
		pcall(function()
			currentEmoteTrack:Stop()
			currentEmoteTrack:Destroy()
		end)
	end

	gui:Destroy()
end)

local mainDragging = false
local mainDragStart
local mainStartPosition

titleBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		mainDragging = true
		mainDragStart = input.Position
		mainStartPosition = mainFrame.Position
	end
end)

titleBar.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		mainDragging = false
	end
end)

local commandDragging = false
local commandDragStart
local commandStartPosition

commandDragArea.MouseButton1Down:Connect(function()
	commandDragging = true
	commandDragStart = UserInputService:GetMouseLocation()
	commandStartPosition = commandBar.Position
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		commandDragging = false
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.MouseMovement then
		return
	end

	if mainDragging then
		local delta = input.Position - mainDragStart

		mainFrame.Position = UDim2.new(
			mainStartPosition.X.Scale,
			mainStartPosition.X.Offset + delta.X,
			mainStartPosition.Y.Scale,
			mainStartPosition.Y.Offset + delta.Y
		)
	end

	if commandDragging then
		local mousePosition = UserInputService:GetMouseLocation()
		local delta = mousePosition - commandDragStart

		commandBar.Position = UDim2.new(
			commandStartPosition.X.Scale,
			commandStartPosition.X.Offset + delta.X,
			commandStartPosition.Y.Scale,
			commandStartPosition.Y.Offset + delta.Y
		)
	end
end)

RunService.RenderStepped:Connect(function(deltaTime)
	if not spinning then
		return
	end

	local character = player.Character

	if not character then
		return
	end

	local root = character:FindFirstChild("HumanoidRootPart")

	if not root then
		return
	end

	root.CFrame = root.CFrame * CFrame.Angles(
		0,
		math.rad(spinSpeed) * deltaTime * 60,
		0
	)
end)
