local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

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

local function executeCommand()
	local text = commandBox.Text
	local command, value = text:match("^%s*(/%S+)%s*(%-?[%d%.]*)%s*$")

	if not command then
		return
	end

	command = command:lower()

	if command == "/spin" then
		local speed = tonumber(value)

		if speed then
			spinSpeed = speed
			spinning = true
		end

	elseif command == "/unspin" then
		spinning = false
		spinSpeed = 0

	elseif command == "/speed" then
		local speed = tonumber(value)

		if speed then
			local character = player.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid.WalkSpeed = speed
			end
        end

	elseif command == "/jumppower" then
		local jp = tonumber(value)

		if jp then
			local character = player.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")

			if humanoid then
				humanoid.JumpPower = jp
			end
		end


    elseif command == "/fly" then
        local speed = tonumber(value)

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
		local Players = game:GetService("Players")
		local RunService = game:GetService("RunService")
		local LocalPlayer = Players.LocalPlayer

		local function startWalkFling(char)
			local Root = char:WaitForChild("HumanoidRootPart")
			local Humanoid = char:WaitForChild("Humanoid")
			
			-- Godmode setup
			Humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
			Humanoid.BreakJointsOnDeath = false
			
			-- Keep health maxed
			game:GetService("RunService").Stepped:Connect(function()
				Humanoid.Health = math.huge
				Humanoid.MaxHealth = math.huge
			end)
			
			walkflinging = true
			Root.CanCollide = false
			Humanoid:ChangeState(11)
			
			spawn(function()
				while walkflinging and Root and Root.Parent do
					RunService.Heartbeat:Wait()
					local vel = Root.Velocity
					Root.Velocity = vel * 99999999 + Vector3.new(0, 99999999, 0)
					RunService.RenderStepped:Wait()
					Root.Velocity = vel
					RunService.Stepped:Wait()
					Root.Velocity = vel + Vector3.new(0, 0.1, 0)
				end
			end)
		end

		if LocalPlayer.Character then
			startWalkFling(LocalPlayer.Character)
		end

		LocalPlayer.CharacterAdded:Connect(startWalkFling)


	elseif command == "/unfling" then
		walkflinging = false

		if walkFlingConnection then
			walkFlingConnection:Disconnect()
			walkFlingConnection = nil
		end

		local character = player.Character
		local root = character and character:FindFirstChild("HumanoidRootPart")

		if root then
			root.CanCollide = true
		end


















    end
end





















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
		openButton.Visible = false
	else
		mainFrame.Size = UDim2.new(0, 600, 0, 360)
		commandsList.Visible = true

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
