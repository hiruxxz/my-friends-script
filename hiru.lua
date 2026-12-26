-- Gui to Lua
-- Version: 3.2

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local localPlayer = Players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")

-- Fecha apenas instâncias anteriores DESTE mesmo script (hiru's hub (but simpler))
local SCRIPT_GUI_NAME = "hiru_simple_gui"
local SCRIPT_TAG_NAME = "HirSimpleHubGui"

local function closeExistingSimpleHubGuis(container)
	if not container then return end
	local ok, children = pcall(function()
		return container:GetChildren()
	end)
	if not ok then return end

	for _, child in ipairs(children) do
		if child:IsA("ScreenGui") and child.Name == SCRIPT_GUI_NAME then
			local marker = child:FindFirstChild(SCRIPT_TAG_NAME)
			if marker and marker:IsA("BoolValue") and marker.Value == true then
				pcall(function()
					child:Destroy()
				end)
			end
		end
	end
end

closeExistingSimpleHubGuis(playerGui)
pcall(function()
	closeExistingSimpleHubGuis(game:GetService("CoreGui"))
end)

-- Instances:

local ScreenGui = Instance.new("ScreenGui")
local dragpart = Instance.new("Frame")
local UIGradient = Instance.new("UIGradient")
local background = Instance.new("ImageLabel")
local TextButton = Instance.new("TextButton")
local TextButton_2 = Instance.new("TextButton")
local TextButton_3 = Instance.new("TextButton")
local TextButton_4 = Instance.new("TextButton")
local TextButton_5 = Instance.new("TextButton")
local guititle = Instance.new("TextLabel")
local closebutton = Instance.new("TextButton")
local minimizebutton = Instance.new("TextButton")

local scriptMarker = Instance.new("BoolValue")
scriptMarker.Name = SCRIPT_TAG_NAME
scriptMarker.Value = true
scriptMarker.Parent = ScreenGui

--Properties:

ScreenGui.Name = SCRIPT_GUI_NAME
ScreenGui.Parent = playerGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

dragpart.Name = "dragpart"
dragpart.Parent = ScreenGui
dragpart.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
dragpart.BorderColor3 = Color3.fromRGB(0, 0, 0)
dragpart.BorderSizePixel = 0
dragpart.Position = UDim2.new(0.349008083, 0, 0.184272304, 0)
dragpart.Size = UDim2.new(0, 549, 0, 330)
dragpart.Active = true

UIGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0.00, Color3.fromRGB(198, 139, 185)), ColorSequenceKeypoint.new(1.00, Color3.fromRGB(198, 139, 185))}
UIGradient.Parent = dragpart

background.Name = "background"
background.Parent = dragpart
background.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
background.BorderColor3 = Color3.fromRGB(0, 0, 0)
background.BorderSizePixel = 0
background.Position = UDim2.new(0, 0, 0.130303025, 0)
background.Size = UDim2.new(0, 549, 0, 287)
background.Image = "rbxassetid://108407155340273"

TextButton.Parent = background
TextButton.BackgroundColor3 = Color3.fromRGB(255, 149, 218)
TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextButton.BorderSizePixel = 0
TextButton.Position = UDim2.new(0.0145719489, 0, 0.0452961661, 0)
TextButton.Size = UDim2.new(0, 200, 0, 50)
TextButton.Font = Enum.Font.Arial
TextButton.Text = "infinite yield"
TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
TextButton.TextScaled = true
TextButton.TextSize = 14.000
TextButton.TextWrapped = true

TextButton_2.Parent = background
TextButton_2.BackgroundColor3 = Color3.fromRGB(255, 149, 218)
TextButton_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextButton_2.BorderSizePixel = 0
TextButton_2.Position = UDim2.new(0.564663053, 0, 0.0452961661, 0)
TextButton_2.Size = UDim2.new(0, 200, 0, 50)
TextButton_2.Font = Enum.Font.Arial
TextButton_2.Text = "my hub"
TextButton_2.TextColor3 = Color3.fromRGB(0, 0, 0)
TextButton_2.TextScaled = true
TextButton_2.TextSize = 14.000
TextButton_2.TextWrapped = true

TextButton_3.Parent = background
TextButton_3.BackgroundColor3 = Color3.fromRGB(255, 149, 218)
TextButton_3.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextButton_3.BorderSizePixel = 0
TextButton_3.Position = UDim2.new(0.0145719489, 0, 0.376306623, 0)
TextButton_3.Size = UDim2.new(0, 200, 0, 50)
TextButton_3.Font = Enum.Font.Arial
TextButton_3.Text = "nothing emotes fe"
TextButton_3.TextColor3 = Color3.fromRGB(0, 0, 0)
TextButton_3.TextScaled = true
TextButton_3.TextSize = 14.000
TextButton_3.TextWrapped = true

TextButton_4.Parent = background
TextButton_4.BackgroundColor3 = Color3.fromRGB(255, 149, 218)
TextButton_4.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextButton_4.BorderSizePixel = 0
TextButton_4.Position = UDim2.new(0.564663053, 0, 0.376306623, 0)
TextButton_4.Size = UDim2.new(0, 200, 0, 50)
TextButton_4.Font = Enum.Font.Arial
TextButton_4.Text = "vexro hub"
TextButton_4.TextColor3 = Color3.fromRGB(0, 0, 0)
TextButton_4.TextScaled = true
TextButton_4.TextSize = 14.000
TextButton_4.TextWrapped = true

TextButton_5.Parent = background
TextButton_5.BackgroundColor3 = Color3.fromRGB(255, 149, 218)
TextButton_5.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextButton_5.BorderSizePixel = 0
TextButton_5.Position = UDim2.new(0.300546438, 0, 0.700348437, 0)
TextButton_5.Size = UDim2.new(0, 200, 0, 50)
TextButton_5.Font = Enum.Font.Arial
TextButton_5.Text = "dropkick (lol)"
TextButton_5.TextColor3 = Color3.fromRGB(0, 0, 0)
TextButton_5.TextScaled = true
TextButton_5.TextSize = 14.000
TextButton_5.TextWrapped = true

guititle.Name = "guititle"
guititle.Parent = dragpart
guititle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
guititle.BackgroundTransparency = 1.000
guititle.BorderColor3 = Color3.fromRGB(0, 0, 0)
guititle.BorderSizePixel = 0
guititle.Position = UDim2.new(0, 0, -0.0121212117, 0)
guititle.Size = UDim2.new(0, 289, 0, 50)
guititle.Font = Enum.Font.Bodoni
guititle.Text = "hiru's hub (but simpler)"
guititle.TextColor3 = Color3.fromRGB(0, 0, 0)
guititle.TextScaled = true
guititle.TextSize = 14.000
guititle.TextWrapped = true

closebutton.Name = "closebutton"
closebutton.Parent = dragpart
closebutton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
closebutton.BorderColor3 = Color3.fromRGB(0, 0, 0)
closebutton.BorderSizePixel = 0
closebutton.Position = UDim2.new(0.905282319, 0, 0, 0)
closebutton.Size = UDim2.new(0, 52, 0, 43)
closebutton.Font = Enum.Font.SourceSans
closebutton.Text = "x"
closebutton.TextColor3 = Color3.fromRGB(0, 0, 0)
closebutton.TextScaled = true
closebutton.TextSize = 14.000
closebutton.TextWrapped = true

minimizebutton.Name = "minimizebutton"
minimizebutton.Parent = dragpart
minimizebutton.BackgroundColor3 = Color3.fromRGB(255, 213, 0)
minimizebutton.BorderColor3 = Color3.fromRGB(0, 0, 0)
minimizebutton.BorderSizePixel = 0
minimizebutton.Position = UDim2.new(0.810564637, 0, 0, 0)
minimizebutton.Size = UDim2.new(0, 52, 0, 43)
minimizebutton.Font = Enum.Font.SourceSans
minimizebutton.Text = "-"
minimizebutton.TextColor3 = Color3.fromRGB(0, 0, 0)
minimizebutton.TextScaled = true
minimizebutton.TextSize = 14.000
minimizebutton.TextWrapped = true

-- Script Runner:

local function runScript(name, url)
	task.spawn(function()
		local ok, err = pcall(function()
			local source = game:HttpGet(url)
			local fn = loadstring(source)
			if not fn then
				error("loadstring retornou nil")
			end
			fn()
		end)
		if not ok then
			warn(("[hiru's hub (but simpler)] Falha ao carregar %s: %s"):format(name, tostring(err)))
		end
	end)
end

TextButton.MouseButton1Click:Connect(function()
	runScript("infinite yield", "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source")
end)

TextButton_2.MouseButton1Click:Connect(function()
	runScript("hiru's hub", "https://raw.githubusercontent.com/hiruxxz/my-roblox-scripts/refs/heads/main/oasis.lua")
end)

TextButton_3.MouseButton1Click:Connect(function()
	runScript("nothing emotes fe", "https://pastebin.com/raw/weRe6di9")
end)

TextButton_4.MouseButton1Click:Connect(function()
	runScript("vexro hub", "https://vexroscripts.com.tr/vexroemotes.luau")
end)

TextButton_5.MouseButton1Click:Connect(function()
	runScript("dropkick", "https://raw.githubusercontent.com/gsm231/Fe-DropKick/refs/heads/main/V0.1")
end)

-- Dragging via dragpart:

local isClosed = false
local dragging = false
local dragInput
local dragStart
local startPos

local function isPointInsideGuiObject(guiObject, pos)
	local absPos = guiObject.AbsolutePosition
	local absSize = guiObject.AbsoluteSize
	return pos.X >= absPos.X
		and pos.X <= absPos.X + absSize.X
		and pos.Y >= absPos.Y
		and pos.Y <= absPos.Y + absSize.Y
end

local function updateDrag(input)
	local delta = input.Position - dragStart
	dragpart.Position = UDim2.new(
		startPos.X.Scale,
		startPos.X.Offset + delta.X,
		startPos.Y.Scale,
		startPos.Y.Offset + delta.Y
	)
end

local dragBeganConn = dragpart.InputBegan:Connect(function(input)
	if isClosed then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		if isPointInsideGuiObject(minimizebutton, input.Position) or isPointInsideGuiObject(closebutton, input.Position) then
			return
		end
		dragging = true
		dragStart = input.Position
		startPos = dragpart.Position
		dragInput = input

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

local dragChangedConn = dragpart.InputChanged:Connect(function(input)
	if isClosed then return end
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

local inputChangedConn = UserInputService.InputChanged:Connect(function(input)
	if isClosed then return end
	if dragging and input == dragInput then
		updateDrag(input)
	end
end)

-- Controls (Minimize / Toggle / Close):

local isMinimized = false
local savedDragpartSize = dragpart.Size
local minimizedDragpartSize = UDim2.new(0, dragpart.Size.X.Offset, 0, 43)

local function setMinimized(state)
	if isClosed then return end
	isMinimized = state
	background.Visible = not isMinimized
	dragpart.Size = isMinimized and minimizedDragpartSize or savedDragpartSize
	minimizebutton.Text = isMinimized and "+" or "-"
end

minimizebutton.MouseButton1Click:Connect(function()
	setMinimized(not isMinimized)
end)

local toggleConnection
toggleConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed or isClosed then return end
	if input.KeyCode == Enum.KeyCode.LeftControl then
		setMinimized(not isMinimized)
	end
end)

closebutton.MouseButton1Click:Connect(function()
	if isClosed then return end
	isClosed = true
	dragging = false

	for _, conn in ipairs({ toggleConnection, dragBeganConn, dragChangedConn, inputChangedConn }) do
		if conn then
			conn:Disconnect()
		end
	end

	ScreenGui:Destroy()
end)
