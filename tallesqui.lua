-- Gui to Lua
-- Version: 3.2

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local localPlayer = Players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")

-- Fecha apenas instâncias anteriores DESTE mesmo script (tallesqui scripts)
local SCRIPT_TAG_NAME = "TallesquiScriptsGui"

local function closeExistingTallesquiGuis(container)
	if not container then return end
	local ok, children = pcall(function()
		return container:GetChildren()
	end)
	if not ok then return end

	for _, child in ipairs(children) do
		if child:IsA("ScreenGui") and child.Name == "gui" then
			local marker = child:FindFirstChild(SCRIPT_TAG_NAME)
			if marker and marker:IsA("BoolValue") and marker.Value == true then
				pcall(function()
					child:Destroy()
				end)
			end
		end
	end
end

closeExistingTallesquiGuis(playerGui)
pcall(function()
	closeExistingTallesquiGuis(game:GetService("CoreGui"))
end)

-- Instances:

local gui = Instance.new("ScreenGui")
local DragFrame = Instance.new("Frame")
local background = Instance.new("ImageLabel")
local infiniteyieldbutton = Instance.new("TextButton")
local hirushubbutton = Instance.new("TextButton")
local nothingemotesfebutton = Instance.new("TextButton")
local vexrohub = Instance.new("TextButton")
local dropkick = Instance.new("TextButton")
local closebutton = Instance.new("TextButton")
local TextLabel = Instance.new("TextLabel")
local minimizebutton = Instance.new("TextButton")

local scriptMarker = Instance.new("BoolValue")
scriptMarker.Name = SCRIPT_TAG_NAME
scriptMarker.Value = true
scriptMarker.Parent = gui

--Properties:

gui.Name = "gui"
gui.Parent = playerGui
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

DragFrame.Name = "DragFrame"
DragFrame.Parent = gui
DragFrame.BackgroundColor3 = Color3.fromRGB(34, 56, 255)
DragFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
DragFrame.BorderSizePixel = 0
DragFrame.Position = UDim2.new(0.371785641, 0, 0.17605634, 0)
DragFrame.Size = UDim2.new(0, 560, 0, 342)
DragFrame.Active = true

background.Name = "background"
background.Parent = DragFrame
background.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
background.BorderColor3 = Color3.fromRGB(0, 0, 0)
background.BorderSizePixel = 0
background.Position = UDim2.new(0, 0, 0.119883038, 0)
background.Size = UDim2.new(0, 560, 0, 301)
background.Image = "rbxassetid://108598128424055"

infiniteyieldbutton.Name = "infiniteyieldbutton"
infiniteyieldbutton.Parent = background
infiniteyieldbutton.BackgroundColor3 = Color3.fromRGB(34, 56, 255)
infiniteyieldbutton.BorderColor3 = Color3.fromRGB(0, 0, 0)
infiniteyieldbutton.BorderSizePixel = 0
infiniteyieldbutton.Position = UDim2.new(0.0178571437, 0, 0.0897009969, 0)
infiniteyieldbutton.Size = UDim2.new(0, 232, 0, 34)
infiniteyieldbutton.Font = Enum.Font.Arial
infiniteyieldbutton.Text = "infinite yield"
infiniteyieldbutton.TextColor3 = Color3.fromRGB(0, 0, 0)
infiniteyieldbutton.TextScaled = true
infiniteyieldbutton.TextSize = 14.000
infiniteyieldbutton.TextWrapped = true

hirushubbutton.Name = "hirushubbutton"
hirushubbutton.Parent = background
hirushubbutton.BackgroundColor3 = Color3.fromRGB(34, 56, 255)
hirushubbutton.BorderColor3 = Color3.fromRGB(0, 0, 0)
hirushubbutton.BorderSizePixel = 0
hirushubbutton.Position = UDim2.new(0.553571403, 0, 0.0897009969, 0)
hirushubbutton.Size = UDim2.new(0, 232, 0, 34)
hirushubbutton.Font = Enum.Font.Arial
hirushubbutton.Text = "hiru's hub"
hirushubbutton.TextColor3 = Color3.fromRGB(0, 0, 0)
hirushubbutton.TextScaled = true
hirushubbutton.TextSize = 14.000
hirushubbutton.TextWrapped = true

nothingemotesfebutton.Name = "nothingemotesfebutton"
nothingemotesfebutton.Parent = background
nothingemotesfebutton.BackgroundColor3 = Color3.fromRGB(34, 56, 255)
nothingemotesfebutton.BorderColor3 = Color3.fromRGB(0, 0, 0)
nothingemotesfebutton.BorderSizePixel = 0
nothingemotesfebutton.Position = UDim2.new(0.0178571437, 0, 0.35215947, 0)
nothingemotesfebutton.Size = UDim2.new(0, 232, 0, 34)
nothingemotesfebutton.Font = Enum.Font.Arial
nothingemotesfebutton.Text = "nothing emotes fe"
nothingemotesfebutton.TextColor3 = Color3.fromRGB(0, 0, 0)
nothingemotesfebutton.TextScaled = true
nothingemotesfebutton.TextSize = 14.000
nothingemotesfebutton.TextWrapped = true

vexrohub.Name = "vexrohub"
vexrohub.Parent = background
vexrohub.BackgroundColor3 = Color3.fromRGB(34, 56, 255)
vexrohub.BorderColor3 = Color3.fromRGB(0, 0, 0)
vexrohub.BorderSizePixel = 0
vexrohub.Position = UDim2.new(0.553571403, 0, 0.35215947, 0)
vexrohub.Size = UDim2.new(0, 232, 0, 34)
vexrohub.Font = Enum.Font.Arial
vexrohub.Text = "vexro hub"
vexrohub.TextColor3 = Color3.fromRGB(0, 0, 0)
vexrohub.TextScaled = true
vexrohub.TextSize = 14.000
vexrohub.TextWrapped = true

dropkick.Name = "dropkick"
dropkick.Parent = background
dropkick.BackgroundColor3 = Color3.fromRGB(34, 56, 255)
dropkick.BorderColor3 = Color3.fromRGB(0, 0, 0)
dropkick.BorderSizePixel = 0
dropkick.Position = UDim2.new(0.29285714, 0, 0.6112957, 0)
dropkick.Size = UDim2.new(0, 232, 0, 34)
dropkick.Font = Enum.Font.Arial
dropkick.Text = "dropkick (hehe) "
dropkick.TextColor3 = Color3.fromRGB(0, 0, 0)
dropkick.TextScaled = true
dropkick.TextSize = 14.000
dropkick.TextWrapped = true

closebutton.Name = "closebutton"
closebutton.Parent = DragFrame
closebutton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
closebutton.BorderColor3 = Color3.fromRGB(0, 0, 0)
closebutton.BorderSizePixel = 0
closebutton.Position = UDim2.new(0.926785707, 0, 0, 0)
closebutton.Size = UDim2.new(0, 41, 0, 41)
closebutton.Font = Enum.Font.Arial
closebutton.Text = "x"
closebutton.TextColor3 = Color3.fromRGB(0, 0, 0)
closebutton.TextScaled = true
closebutton.TextSize = 14.000
closebutton.TextWrapped = true

TextLabel.Parent = DragFrame
TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextLabel.BackgroundTransparency = 1.000
TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
TextLabel.BorderSizePixel = 0
TextLabel.Position = UDim2.new(0, 0, 0.0175438598, 0)
TextLabel.Size = UDim2.new(0, 186, 0, 28)
TextLabel.Font = Enum.Font.Bodoni
TextLabel.Text = "tallesqui scripts"
TextLabel.TextColor3 = Color3.fromRGB(244, 244, 244)
TextLabel.TextScaled = true
TextLabel.TextSize = 14.000
TextLabel.TextWrapped = true

minimizebutton.Name = "minimizebutton"
minimizebutton.Parent = DragFrame
minimizebutton.BackgroundColor3 = Color3.fromRGB(255, 239, 16)
minimizebutton.BorderColor3 = Color3.fromRGB(0, 0, 0)
minimizebutton.BorderSizePixel = 0
minimizebutton.Position = UDim2.new(0.853571415, 0, 0, 0)
minimizebutton.Size = UDim2.new(0, 41, 0, 41)
minimizebutton.Font = Enum.Font.Arial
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
			warn(("[tallesqui scripts] Falha ao carregar %s: %s"):format(name, tostring(err)))
		end
	end)
end

vexrohub.MouseButton1Click:Connect(function()
	runScript("vexro hub", "https://vexroscripts.com.tr/vexroemotes.luau")
end)

infiniteyieldbutton.MouseButton1Click:Connect(function()
	runScript("infinite yield", "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source")
end)

nothingemotesfebutton.MouseButton1Click:Connect(function()
	runScript("nothing emotes fe", "https://pastebin.com/raw/weRe6di9")
end)

dropkick.MouseButton1Click:Connect(function()
	runScript("dropkick", "https://raw.githubusercontent.com/gsm231/Fe-DropKick/refs/heads/main/V0.1")
end)

hirushubbutton.MouseButton1Click:Connect(function()
	runScript("hiru's hub", "https://raw.githubusercontent.com/hiruxxz/my-roblox-scripts/refs/heads/main/oasis.lua")
end)

-- Dragging via DragFrame:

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
	DragFrame.Position = UDim2.new(
		startPos.X.Scale,
		startPos.X.Offset + delta.X,
		startPos.Y.Scale,
		startPos.Y.Offset + delta.Y
	)
end

local dragBeganConn = DragFrame.InputBegan:Connect(function(input)
	if isClosed then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		if isPointInsideGuiObject(minimizebutton, input.Position) or isPointInsideGuiObject(closebutton, input.Position) then
			return
		end
		dragging = true
		dragStart = input.Position
		startPos = DragFrame.Position
		dragInput = input

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

local dragChangedConn = DragFrame.InputChanged:Connect(function(input)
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
local savedDragFrameSize = DragFrame.Size
local minimizedDragFrameSize = UDim2.new(0, DragFrame.Size.X.Offset, 0, 41)

local function setMinimized(state)
	if isClosed then return end
	isMinimized = state
	background.Visible = not isMinimized
	DragFrame.Size = isMinimized and minimizedDragFrameSize or savedDragFrameSize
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

	gui:Destroy()
end)
