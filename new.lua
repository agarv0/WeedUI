if not game:IsLoaded() then game.Loaded:Wait() end

local cloneref = (cloneref or clonereference or function(instance: any)
	return instance
end)
local RunService = cloneref(game:GetService("RunService"))
local IsStudio = RunService:IsStudio()
local Workspace = cloneref(game:GetService("Workspace"))   
local ReplicatedStorage = cloneref(game:GetService("ReplicatedStorage"))
local StarterGui = cloneref(game:GetService("StarterGui"))
local GuiService = cloneref(game:GetService("GuiService"))
local Players = cloneref(game:GetService("Players"))
local SoundService = cloneref(game:GetService("SoundService"))
local UserInputService = cloneref(game:GetService("UserInputService"))
local TextService = cloneref(game:GetService("TextService"))
local Teams = cloneref(game:GetService("Teams"))
local TweenService = cloneref(game:GetService("TweenService"))
local MarketplaceService = cloneref(game:GetService("MarketplaceService"))
local HttpService = cloneref(game:GetService("HttpService"))
local Lighting = cloneref(game:GetService("Lighting"))
local LocalizationService = cloneref(game:GetService("LocalizationService"))
local RbxAnalyticsService = cloneref(game:GetService("RbxAnalyticsService"))
local TextChatService = cloneref(game:GetService("TextChatService"))

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HRP = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

LocalPlayer.CharacterAdded:Connect(function(NewCharacter)
	Character = NewCharacter
	HRP = NewCharacter:WaitForChild("HumanoidRootPart")
	Humanoid = NewCharacter:WaitForChild("Humanoid")
end)

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local CoreGui = cloneref(game:GetService("CoreGui"))
local GuiInset = GuiService:GetGuiInset()

local function inst(_Class, _Props)
	local _Obj = Instance.new(_Class)
	for __Property, __Value in _Props do
		_Obj[__Property] = __Value
	end
	local _Name = _Obj.Name
	_Obj:GetPropertyChangedSignal("Name"):Connect(function()
		--_Obj.Name = _Name
	end)
	return _Obj
end

local function ProtectGui(_GUI)
	if protectgui then
		protectgui(_GUI)
	elseif syn and syn.protect_gui then
		syn.protect_gui(_GUI)
	end
	local _ok = pcall(function()
		_GUI.Parent = CoreGui:FindFirstChild("RobloxGui") or CoreGui
	end)
	if not _ok then
		_GUI.Parent = PlayerGui
	end
end









local Weed = {
	Options = {
		Toggles = {},
		Buttons = {},
		Labels = {},
		Dividers = {},
		Sliders = {},
		Inputs = {},
		Dropdowns = {},
		ColorPickers = {},

		Pages = {},
	},
	ScreenGui = nil,
	CornerRadius = nil,
}

local ui = {
	FontFace = Font.new("rbxasset://fonts/families/Oswald.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal),
}
local insts = {}



local ScreenGui = inst("ScreenGui", {
	DisplayOrder = 2147483647,
	IgnoreGuiInset = true,
	ResetOnSpawn = false,
	ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
ProtectGui(ScreenGui)
Weed.ScreenGui = ScreenGui
ScreenGui:SetAttribute("AccentColor", Color3.fromRGB(255, 0, 0))







function insts:accentfade()
	local _Frame = inst("Frame", {BackgroundColor3 = ScreenGui:GetAttribute("AccentColor"),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0),
		ZIndex = -999999999,
	})
	local _1 = inst("Frame", {Parent = _Frame,
		BackgroundColor3 = Weed.AccentColor,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0),
		ZIndex = -999999999,
	})
	inst("UIGradient", {Parent = _1,
		Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))}),
		Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.375, 0)}),
	})
	local _con = ScreenGui:GetAttributeChangedSignal("AccentColor"):Connect(function()
		_Frame.BackgroundColor3 = ScreenGui:GetAttribute("AccentColor")
	end)
	_Frame.Destroying:Connect(function()
		_con:Disconnect()
	end)
	return _Frame
end

insts.ScreenGuiScale = inst("UIScale", {Parent = ScreenGui})
local function GetScale()
	return insts.ScreenGuiScale.Scale
end





local windowalreadymade = false
function Weed:CreateWindow(Options)
	if windowalreadymade then return end;windowalreadymade = true
	Options = Options or {}

	local _Title = tostring(Options.Title or "WeedUI")
	local _Version = tostring(Options.Version or "")
	local _AccentColor = Options.AccentColor or Color3.fromRGB(5, 101, 255)
	ScreenGui:SetAttribute("AccentColor", _AccentColor)
	
	local _AlwaysOnTop = Options.AlwaysOnTop ~= false
	local _Resizeable = Options.Resizeable ~= false
	local _Draggable = Options.Draggable ~= false
	local _ShowCounter = Options.ShowCounter ~= false
	local _Scale = Options.Scale or 1
	insts.ScreenGuiScale.Scale = _Scale
	
	local _Position = Options.Position or UDim2.new(0.5, 0, 0.5, 0)
	local _Size = Options.Size or UDim2.new(0, 193, 0, 249)
	local _AnchorPoint = Options.AnchorPoint or Vector2.new(0.5, 0.5)
	local _CornerRadius = Options.CornerRadius or UDim.new(0, 5)
	Weed.CornerRadius = _CornerRadius
	local _AddShadow = Options.AddShadow ~= false
	
	insts.Window1 = inst("Frame", {Parent = ScreenGui,
		AnchorPoint = _AnchorPoint,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = _Position,
		Size = _Size,
	})
	insts.Window2 = inst("CanvasGroup", {Parent = insts.Window1,
		BackgroundColor3 = Color3.fromRGB(20, 20, 20),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0),
	})
	inst("UICorner", {Parent = insts.Window2,
		CornerRadius = _CornerRadius,
	})
	if _AddShadow then
		inst("UIShadow", {Parent = insts.Window2,
			BlurRadius = UDim.new(0, 10),
			Transparency = 0.7,
		})
	end
	
	insts.Header = insts:accentfade()
	insts.Header.Parent = insts.Window2
	insts.Header.Size = UDim2.new(1, 0, 0, 20)
	
	insts.Title = inst("TextLabel", {Parent = insts.Header,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		FontFace = ui.FontFace,
		LayoutOrder = 1,
		Size = UDim2.new(1, 0, 1, 0),
		Text = _Title,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 16,
	})
	insts.Version = inst("TextLabel", {Parent = insts.Header,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		FontFace = ui.FontFace,
		LayoutOrder = 1,
		Position = UDim2.new(0, 7, 0, 0),
		Size = UDim2.new(1, 0, 1, 0),
		Text = _Version,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 16,
		TextXAlignment = Enum.TextXAlignment.Left,
	})
	insts.Counter = inst("TextLabel", {Parent = insts.Header,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		FontFace = ui.FontFace,
		LayoutOrder = 1,
		Position = UDim2.new(0, -7, 0, 0),
		Size = UDim2.new(1, 0, 1, 0),
		Text = "",
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Right,
		Visible = _ShowCounter,
	})
	
	insts.Footer = insts:accentfade()
	insts.Footer.Parent = insts.Window2
	insts.Footer.Size = UDim2.new(1, 0, 0, 20)
	insts.Footer.Position = UDim2.new(0, 0, 1, -20)
	
	insts.PageBack = inst("TextButton", {Parent = insts.Footer,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		FontFace = ui.FontFace,
		Size = UDim2.new(0, 20, 0, 20),
		TextTransparency = 1,
	})
	insts.PageBackImage = inst("ImageLabel", {Parent = insts.PageBack,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Image = "rbxassetid://129113930144228",
		ImageTransparency = 0.5,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(1, -8, 1, -8),
	})
	insts.PageText = inst("TextLabel", {Parent = insts.Footer,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		FontFace = ui.FontFace,
		Size = UDim2.new(1, 0, 1, 0),
		Text = "",
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 14,
	})
	insts.Resizer = inst("TextButton", {Parent = insts.Footer,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		FontFace = ui.FontFace,
		Position = UDim2.new(1, -20, 0, 0),
		Size = UDim2.new(0, 20, 0, 20),
		TextTransparency = 1,
	})
	inst("ImageLabel", {Parent = insts.Resizer,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Image = "rbxassetid://10734899164",
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Rotation = 90,
		Size = UDim2.new(1, -4, 1, -4),
	})
	if _Resizeable then
		local __DragInput = nil
		local __DragStart = nil
		local __StartSize = nil
		insts.Resizer.InputBegan:Connect(function(Input)
			if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end
			if __DragInput then return end
			__DragInput = Input
			__DragStart = Vector2.new(Input.Position.X, Input.Position.Y)
			__StartSize = Vector2.new(insts.Window1.Size.X.Offset, insts.Window1.Size.Y.Offset)
			local __AbsPos = insts.Window1.AbsolutePosition
			local __Scale = GetScale()
			insts.Window1.AnchorPoint = Vector2.new(0, 0)
			insts.Window1.Position = UDim2.new(0, __AbsPos.X / __Scale, 0, (__AbsPos.Y + GuiInset.Y) / __Scale)
			Input.Changed:Connect(function()
				if Input.UserInputState == Enum.UserInputState.End and __DragInput == Input then
					local __AbsSize = insts.Window1.AbsoluteSize
					local __AbsPos2 = insts.Window1.AbsolutePosition
					local __Scale2 = GetScale()
					insts.Window1.AnchorPoint = Vector2.new(0.5, 0.5)
					insts.Window1.Position = UDim2.new(0, (__AbsPos2.X + __AbsSize.X / 2) / __Scale2, 0, (__AbsPos2.Y + __AbsSize.Y / 2 + GuiInset.Y) / __Scale2)
					__DragInput = nil
				end
			end)
		end)
		UserInputService.InputChanged:Connect(function(Input)
			if not __DragInput then return end
			if Input.UserInputType == Enum.UserInputType.MouseMovement then
				local __Delta = Vector2.new(Input.Position.X - __DragStart.X, Input.Position.Y - __DragStart.Y)
				local __Scale = GetScale()
				local __NewX = math.max(40, __StartSize.X + __Delta.X / __Scale)
				local __NewY = math.max(40, __StartSize.Y + __Delta.Y / __Scale)
				insts.Window1.Size = UDim2.new(insts.Window1.Size.X.Scale, __NewX, insts.Window1.Size.Y.Scale, __NewY)
			elseif Input.UserInputType == Enum.UserInputType.Touch and Input == __DragInput then
				local __Delta = Vector2.new(Input.Position.X - __DragStart.X, Input.Position.Y - __DragStart.Y)
				local __Scale = GetScale()
				local __NewX = math.max(40, __StartSize.X + __Delta.X / __Scale)
				local __NewY = math.max(40, __StartSize.Y + __Delta.Y / __Scale)
				insts.Window1.Size = UDim2.new(insts.Window1.Size.X.Scale, __NewX, insts.Window1.Size.Y.Scale, __NewY)
			end
		end)
	else
		insts.Resizer:Destroy()
	end
	--insts.Footer.BackgroundColor3 = ScreenGui:GetAttribute("AccentColor")
	--insts.Header.BackgroundColor3 = ScreenGui:GetAttribute("AccentColor")

	insts.PageFolder = inst("Folder", {Parent = insts.Window2})
	insts.PageStack = {}
	insts.FirstPage = setmetatable({Frame = Weed:devCreatePage(), Name = "None"}, Weed.Page)
	Weed:devOpenPage(insts.FirstPage)
	insts.PageBack.MouseButton1Click:Connect(function()
		Weed:devBackPage()
	end)

	local Window = setmetatable({Options = Weed.Options}, {
		__index = function(_, Key)
			local Method = Weed.Page[Key]
			if type(Method) == "function" then
				return function(_, ...)
					return Method(insts.FirstPage, ...)
				end
			end
		end,
	})
	
	
	
	function Window:SetAccentColor(Color)
		ScreenGui:SetAttribute("AccentColor", Color)
	end
	
	return Window
end






Weed.Page = {}
Weed.Page.__index = Weed.Page
function Weed:devCreatePage()
	local _NewPage = inst("ScrollingFrame", {Parent = insts.PageFolder,
		Active = true,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		Position = UDim2.new(0, 0, 0, 20),
		ScrollBarThickness = 0,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Size = UDim2.new(1, 0, 1, -40),
		Visible = false,
	})
	inst("UIListLayout", {Parent = _NewPage,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 1),
	})
	_NewPage.ChildAdded:Connect(function()
		Weed:devRefresh()
	end)
	_NewPage.ChildRemoved:Connect(function()
		Weed:devRefresh()
	end)
	return _NewPage
end
function Weed:devRefresh()
	local _Current = insts.PageStack[#insts.PageStack]
	for _, _Child in insts.PageFolder:GetChildren() do
		_Child.Visible = false
	end
	_Current.Frame.Visible = true
	insts.PageText.Text = _Current.Name
	insts.PageBackImage.ImageTransparency = #insts.PageStack > 1 and 0 or 0.5
	local _Count = 0
	for _, _Child in _Current.Frame:GetChildren() do
		if _Child:IsA("TextButton") then
			_Count = _Count + 1
		end
	end
	insts.Counter.Text = tostring(_Count)
end
function Weed:devOpenPage(PageObject)
	table.insert(insts.PageStack, PageObject)
	Weed:devRefresh()
end
function Weed:devBackPage()
	if #insts.PageStack <= 1 then return end
	table.remove(insts.PageStack)
	Weed:devRefresh()
end











insts.Tooltip = inst("TextLabel", {
	BackgroundColor3 = Color3.fromRGB(20, 20, 20),
	BackgroundTransparency = 0.15000000596046448,
	BorderColor3 = Color3.fromRGB(0, 0, 0),
	BorderSizePixel = 0,
	FontFace = ui.FontFace,
	Position = UDim2.new(0.626427412033081, 0, 0.4551645815372467, 0),
	Size = UDim2.new(0, 0, 0, 0),
	TextColor3 = Color3.fromRGB(255, 255, 255),
	TextSize = 14,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 99999999,
	AnchorPoint = Vector2.new(0, 1),
})
inst("UIPadding", {Parent = insts.Tooltip,
	PaddingLeft = UDim.new(0, 5),
	PaddingRight = UDim.new(0, 5),
})
function Weed:devAttachTooltip(Object, Message)
	local function _updatesize(_textlabel)
		local _params = Instance.new("GetTextBoundsParams")
		_params.Text = _textlabel.Text
		_params.Font = _textlabel.FontFace
		_params.Size = _textlabel.TextSize
		_params.Width = 150 - (3 * 2)
		_params.RichText = _textlabel.RichText

		local _success, _bounds = pcall(function()
			return TextService:GetTextBoundsAsync(_params)
		end)
		if not _success then return end

		_textlabel.Size = UDim2.new(0, _bounds.X + (3 * 2) + 5, 0, _bounds.Y + (3 * 2))
	end
	local _tooltip = false
	local _follow = false
	local function _move()
		if not _tooltip then return end
		local _mouse = UserInputService:GetMouseLocation()
		local _inset = GuiService:GetGuiInset()
		_tooltip.Position = UDim2.fromOffset(_mouse.X - _inset.X, _mouse.Y)
	end
	Object.MouseEnter:Connect(function()
		_tooltip = insts.Tooltip:Clone()
		_tooltip.Text = tostring(Message)
		_updatesize(_tooltip)
		_move()
		_tooltip.Parent = ScreenGui
		_follow = RunService.RenderStepped:Connect(_move)
	end)
	Object.MouseLeave:Connect(function()
		if _follow then
			_follow:Disconnect()
			_follow = false
		end
		if _tooltip then
			_tooltip:Destroy()
			_tooltip = false
		end
	end)
end
function Weed:devCreateRow(Parent, Options)
	local _Tooltip = Options.Tooltip or false
	
	local _Row = inst("TextButton", {Parent = Parent,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 20),
		Text = "",
		TextTransparency = 1,
	})
	
	_Row.MouseEnter:Connect(function()
		local _1 = insts:accentfade()
		_1.Parent = _Row
		_1.Name = "HJGDFHUDFGIU"
	end)
	_Row.MouseLeave:Connect(function()
		if _Row:FindFirstChild("HJGDFHUDFGIU") then
		_Row:FindFirstChild("HJGDFHUDFGIU"):Destroy() end
	end)
	local _RightSideFolder = inst("Folder", {Parent = _Row,})
	inst("UIListLayout", {Parent = _RightSideFolder,
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		SortOrder = Enum.SortOrder.LayoutOrder,
	})
	if _Tooltip then
		Weed:devAttachTooltip(_Row, tostring(_Tooltip))
	end
	
	return _Row, _RightSideFolder
end
function Weed:devCreateLabel(Row, Options)
	local _Image = Options.Image or false
	local _Text = Options.Text or false
	local _Risky = Options.Risky == true
	
	local _fontcolor = _Risky and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(255, 255, 255)

	local _LeftSideFolder = inst("Folder", {Parent = Row})
	inst("UIListLayout", {Parent = _LeftSideFolder,
		FillDirection = Enum.FillDirection.Horizontal,
		SortOrder = Enum.SortOrder.LayoutOrder,
	})
	if _Image then
		local _Image2 = inst("Frame", {Parent = _LeftSideFolder,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			LayoutOrder = -1,
			Size = UDim2.new(0, 17, 0, 20),
		})
		inst("ImageLabel", {Parent = _Image2,
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Image = _Image,
			Position = UDim2.new(0.5, 6, 0.5, 0),
			Size = UDim2.new(1, -5, 1, -8),
		})
	end
	if _Text then
		local _Text2 = inst("TextLabel", {Parent = _LeftSideFolder,
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			FontFace = ui.FontFace,
			Size = UDim2.new(0, 0, 0, 20),
			Text = _Text,
			TextColor3 = _fontcolor,
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
		})
		inst("UIPadding", {Parent = _Text2,
			PaddingLeft = UDim.new(0, 10),
		})
	end
	return _LeftSideFolder
end






function Weed.Page:AddPage(Index, Options)
	local _Row, _Right = Weed:devCreateRow(self.Frame, Options)
	local _LeftSideFolder = Weed:devCreateLabel(_Row, Options)

	local _PageObject = setmetatable({Frame = Weed:devCreatePage(), Name = Options.Text or "Page"}, Weed.Page)

	local _Arrow = inst("Frame", {Parent = _Right,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(0, 20, 0, 20),
	})
	inst("ImageLabel", {Parent = _Arrow,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Image = "rbxassetid://129113930144228",
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Rotation = 180,
		Size = UDim2.new(1, -10, 1, -10),
	})

	_Row.MouseButton1Click:Connect(function()
		Weed:devOpenPage(_PageObject)
	end)
	Weed.Options.Pages[Index] = _PageObject
	return _PageObject
end

function Weed.Page:AddToggle(Index, Options)
	local _Row, _RightSideFolder = Weed:devCreateRow(self.Frame, Options)
	local _LeftSideFolder = Weed:devCreateLabel(_Row, Options)
	local ToggleAPI = {}
	
	local _Default = Options.Default == true
	local _state = _Default
	local _Callback = Options.Callback or function() end
	
	local _ToggleFrame1 = inst("Frame", {Parent = _RightSideFolder,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(0, 35, 0, 20),
	})
	local _ToggleFrame2 = inst("Frame", {Parent = _ToggleFrame1,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Color3.fromRGB(70, 70, 70),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(1, -14, 1, -10),
	})
	inst("UICorner", {Parent = _ToggleFrame2,
		CornerRadius = UDim.new(1, 0),
	})
	
	local function _applystate()
		_ToggleFrame2.BackgroundColor3 = _state and ScreenGui:GetAttribute("AccentColor") or Color3.fromRGB(70, 70, 70)
		ToggleAPI.State = _state
	end
	local function _toggle()
		_state = not _state
		_applystate()
		task.spawn(_Callback, _state)
	end
	_applystate()
	_Row.MouseButton1Click:Connect(_toggle)
	
	
	ToggleAPI.Element = "Toggle"
	ToggleAPI.State = _state

	function ToggleAPI:OnChanged(Fn)
		local _original = _Callback
		_Callback = function(State)
			task.spawn(_original, _state)
			task.spawn(Fn, _state)
		end
	end
	function ToggleAPI:SetValue(State, Silent)
		_state = State
		_applystate()
		if not Silent then task.spawn(_Callback, _state) end
	end
	function ToggleAPI:Toggle()
		_toggle()
	end
	function ToggleAPI:Visible(Visible)
		_Row.Visible = Visible
	end

	ScreenGui:GetAttributeChangedSignal("AccentColor"):Connect(function()
		if _state then
			_ToggleFrame2.BackgroundColor3 = ScreenGui:GetAttribute("AccentColor")
		end
	end)
	
	task.spawn(_Callback, _state)
	Weed.Options.Toggles[Index] = ToggleAPI
	return ToggleAPI
end

function Weed.Page:AddButton(Index, Options)
	local _Row, _RightSideFolder = Weed:devCreateRow(self.Frame, Options)
	local _LeftSideFolder = Weed:devCreateLabel(_Row, Options)
	local ButtonAPI = {}
	
	local _Callback = Options.Callback or function() end
	
	_Row.MouseButton1Click:Connect(function()
		task.spawn(_Callback)
	end)
	
	ButtonAPI.Element = "Button"
	function ButtonAPI:SetCallback(CB)
		_Callback = CB or function() end
	end
	function ButtonAPI:Visible(Visible)
		_Row.Visible = Visible
	end
	
	Weed.Options.Buttons[Index] = ButtonAPI
	return ButtonAPI
end

function Weed.Page:AddDivider(Index, Options, dev)
	local DividerAPI = {}
	local dev = dev or {}

	local _Text = Options.Text or ""
	local _Color = Options.Color or false
	local _LayoutOrder = dev._LayoutOrder or 0
	
	local _Row = inst("TextButton", {Parent = self.Frame,
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 20),
		Text = "",
		LayoutOrder = _LayoutOrder,
	})
	local _2 = inst("Frame", {Parent = _Row,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = ScreenGui:GetAttribute("AccentColor"),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(1, -26, 0, 2),
		ZIndex = -1,
	})
	local _1 = inst("TextLabel", {Parent = _Row,
		AnchorPoint = Vector2.new(0.5, 0.5),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.fromRGB(20, 20, 20),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		FontFace = ui.FontFace,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 0, 0, 20),
		Text = _Text,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 14,
	})
	inst("UIPadding", {Parent = _1,
		PaddingLeft = UDim.new(0, 9),
		PaddingRight = UDim.new(0, 9),
	})
	if not _Color then
		ScreenGui:GetAttributeChangedSignal("AccentColor"):Connect(function()
			_2.BackgroundColor3 = ScreenGui:GetAttribute("AccentColor")
		end)
	else
		_2.BackgroundColor3 = _Color
	end

	DividerAPI.Element = "Label"
	function DividerAPI:SetText(Text)
		_1.Text = tostring(Text)
	end
	function DividerAPI:SetColor(Color)
		_2.BackgroundColor3 = Color
	end
	function DividerAPI:Visible(Visible)
		_Row.Visible = Visible
	end
	
	Weed.Options.Dividers[Index] = DividerAPI
	return DividerAPI
end

function Weed.Page:AddLabel(Text, DoesWrap, Index)
	local LabelAPI = {}
	
	local _Text = Text or ""
	local _DoesWrap = DoesWrap == true

	local _TextLabel = inst("TextLabel", {Parent = self.Frame,
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		FontFace = ui.FontFace,
		Size = UDim2.new(1, 0, 0, 0),
		Text = _Text,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 14,
		TextWrapped = _DoesWrap,
		RichText = true,
		TextXAlignment = Enum.TextXAlignment.Left,
	})
	inst("UIPadding", {Parent = _TextLabel,
		PaddingBottom = UDim.new(0, 3),
		PaddingLeft = UDim.new(0, 10),
		PaddingRight = UDim.new(0, 10),
		PaddingTop = UDim.new(0, 3),
	})
	
	LabelAPI.Element = "Label"
	function LabelAPI:SetText(Text2)
		_TextLabel.Text = Text2
	end
	function LabelAPI:DoesWrap(Wrapped)
		_TextLabel.Wrapped = Wrapped
	end
	function LabelAPI:Visible(Visible)
		_TextLabel.Visible = Visible
	end
	
	if Index then Weed.Options.Labels[Index] = LabelAPI end
	return LabelAPI, _TextLabel
end

function Weed.Page:AddSlider(Index, Options)
	local _Row, _RightSideFolder = Weed:devCreateRow(self.Frame, Options)
	local _LeftSideFolder = Weed:devCreateLabel(_Row, Options)
	local SliderAPI = {}
	
	local _Min, _Max = Options.Min or 0, Options.Max or 100
	local _Default = Options.Default or 0
	local _Increment = Options.Increment or 1
	local _Decimals = Options.Decimals or 0
	local _Format = Options.Format or "{value}/{max}"
	local _Callback = Options.Callback or function() end
	
	_Row.Size = UDim2.new(1, 0, 0, 40)
	
	local _formatlabel = inst("TextLabel", {Parent = _RightSideFolder,
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		FontFace = ui.FontFace,
		Size = UDim2.new(0, 0, 0, 20),
		Text = "",
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
	})
	inst("UIPadding", {Parent = _formatlabel,PaddingRight = UDim.new(0, 10),})
	local _sliderinput = inst("TextButton", {Parent = _Row,
		AnchorPoint = Vector2.new(0.5, 0),
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Position = UDim2.new(0.5, 0, 0, 0),
		Size = UDim2.new(1, -20, 1, 0),
		TextTransparency = 1,
	})
	local _1 = inst("CanvasGroup", {Parent = _sliderinput,
		AnchorPoint = Vector2.new(0.5, 0),
		BackgroundColor3 = Color3.fromRGB(70, 70, 70),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Position = UDim2.new(0.5, 0, 0, 25),
		Size = UDim2.new(1, 0, 0, 7),
	})
	inst("UICorner", {Parent = _1,
		CornerRadius = UDim.new(1, 0),
	})
	local _slidercolor = inst("Frame", {Parent = _1,
		BackgroundColor3 = ScreenGui:GetAttribute("AccentColor"),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Size = UDim2.new(0, 0, 1, 0),
	})
	
	local _value = _Default
	local _dragging = false

	local function _round(Number)
		local _snapped = math.floor((Number - _Min) / _Increment + 0.5) * _Increment + _Min
		local _mult = 10 ^ _Decimals
		_snapped = math.floor(_snapped * _mult + 0.5) / _mult
		SliderAPI.Value = math.clamp(_snapped, _Min, _Max)
		return math.clamp(_snapped, _Min, _Max)
	end
	local function _render()
		local _range = _Max - _Min
		local _alpha = _range == 0 and 0 or (_value - _Min) / _range
		_slidercolor.Size = UDim2.new(_alpha, 0, 1, 0)
		local _replacements = {
			value = tostring(_value),
			min = tostring(_Min),
			max = tostring(_Max),
			percent = tostring(math.floor(_alpha * 100 + 0.5)),
		}
		_formatlabel.Text = (_Format:gsub("{(%w+)}", function(Key)
			return _replacements[Key]
		end))
	end
	local function _updatefrominput(InputX)
		local _alpha = math.clamp((InputX - _1.AbsolutePosition.X) / _1.AbsoluteSize.X, 0, 1)
		local _new = _round(_Min + _alpha * (_Max - _Min))
		if _new ~= _value then
			_value = _new
			_render()
			task.spawn(_Callback, _value)
		end
	end

	_value = _round(_value)
	_render()
	
	_sliderinput.MouseButton1Down:Connect(function(X)
		_dragging = true
		_updatefrominput(X)
	end)
	UserInputService.InputChanged:Connect(function(Input)
		if _dragging and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch) then
			_updatefrominput(Input.Position.X)
		end
	end)
	UserInputService.InputEnded:Connect(function(Input)
		if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
			_dragging = false
		end
	end)

	SliderAPI.Element = "Slider"
	SliderAPI.Value = _value
	function SliderAPI:Get()
		return _value
	end
	function SliderAPI:OnChanged(Fn)
		local _original = _Callback
		_Callback = function(Value)
			task.spawn(_original, _value)
			task.spawn(Fn, _value)
		end
	end
	function SliderAPI:Set(Value, Min, Max)
		_Min = Min or _Min
		_Max = Max or _Max
		_value = _round(Value)
		_render()
		task.spawn(_Callback, _value)
	end

	ScreenGui:GetAttributeChangedSignal("AccentColor"):Connect(function()
		_slidercolor.BackgroundColor3 = ScreenGui:GetAttribute("AccentColor")
	end)
	
	Weed.Options.Sliders[Index] = SliderAPI
	return SliderAPI
end

function Weed.Page:AddInput(Index, Options)
	local _Row, _RightSideFolder = Weed:devCreateRow(self.Frame, Options)
	local _LeftSideFolder = Weed:devCreateLabel(_Row, Options)
	local InputAPI = {}
	
	local _Default = tostring(Options.Default or "")
	local _Placeholder = tostring(Options.Placeholder or "...")
	local _Callback = Options.Callback or function() end
	local _ClearTextOnFocus = Options.ClearTextOnFocus ~= false
	local _Numeric = Options.Numeric == true
	local _MaxCharacters = Options.MaxCharacters or math.huge
	
	_Row.Size = UDim2.new(1, 0, 0, 40)
	
	local _TextBox = inst("TextBox", {Parent = _Row,
		AnchorPoint = Vector2.new(0.5, 0),
		BackgroundColor3 = Color3.fromRGB(43, 43, 43),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		CursorPosition = -1,
		FontFace = ui.FontFace,
		PlaceholderText = _Placeholder,
		Position = UDim2.new(0.5, 0, 0, 22),
		Size = UDim2.new(1, -20, 0, 12),
		Text = _Default,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = _ClearTextOnFocus,
	})
	inst("UIPadding", {Parent = _TextBox,
		PaddingLeft = UDim.new(0, 3),
	})
	inst("UICorner", {Parent = _TextBox,
		CornerRadius = UDim.new(0, 3),
	})
	_TextBox:GetPropertyChangedSignal("Text"):Connect(function()
		if _Numeric then
			local _filtered = _TextBox.Text:gsub("[^1234567890]", "")
			if _filtered ~= _TextBox.Text then
				_TextBox.Text = _filtered
			end
		end
		if #_TextBox.Text > _MaxCharacters then
			local _cursor = _TextBox.CursorPosition
			local _extra = #_TextBox.Text - _MaxCharacters
			if _cursor == -1 then
				_TextBox.Text = _TextBox.Text:sub(1, _MaxCharacters)
			else
				local _cut = math.max(_cursor - 1 - _extra, 0)
				_TextBox.Text = _TextBox.Text:sub(1, _cut) .. _TextBox.Text:sub(_cursor)
				_TextBox.CursorPosition = _cut + 1
			end
		end
	end)
	_TextBox.FocusLost:Connect(function(EnterPressed)
		task.spawn(_Callback, _TextBox.Text)
		InputAPI.Value = _TextBox.Text
	end)
	
	InputAPI.Element = "Input"
	InputAPI.Value = _TextBox.Text
	
	function InputAPI:SetValue(Text)
		_TextBox.Text = Text
	end
	function InputAPI:Get()
		return _TextBox.Text
	end
	function InputAPI:OnChanged(Fn)
		local _original = _Callback
		_Callback = function(Value)
			task.spawn(_original, _TextBox.Text)
			task.spawn(Fn, _TextBox.Text)
		end
	end
	
	Weed.Options.Inputs[Index] = InputAPI
	return InputAPI
end

function Weed.Page:AddDropdown(Index, Options)
	local _Row, _RightSideFolder = Weed:devCreateRow(self.Frame, Options)
	local _LeftSideFolder = Weed:devCreateLabel(_Row, Options)
	local DropdownAPI = {}

	local _Searchable = Options.Searchable == true
	local _Multi = Options.Multi == true
	local _Default = Options.Default or {}
	if type(_Default) == "string" then
		_Default = {_Default}
	end
	local _selected = {}
	for _, _option in ipairs(_Default) do
		_selected[_option] = true
		if not _Multi then break end
	end
	local _Values = Options.Values or {}
	local _Callback = Options.Callback or function() end

	local _open = false
	local _dropdown = false
	local _connection = false
	local _visuals = {}

	local function _getvalue()
		if not _Multi then
			for _, _option in ipairs(_Values) do
				if _selected[_option] then return _option end
			end
			return nil
		end
		local _list = {}
		for _, _option in ipairs(_Values) do
			if _selected[_option] then
				_list[#_list + 1] = _option
			end
		end
		DropdownAPI.Value = _list
		return _list
	end

	local _1 = inst("Frame", {Parent = _RightSideFolder,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Size = UDim2.new(0, 20, 0, 20),
	})
	local _2 = inst("ImageLabel", {Parent = _1,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Image = "rbxassetid://78288185895922",
		ImageTransparency = 0.5,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Rotation = 90,
		Size = UDim2.new(1, -10, 1, -10),
	})

	local function _close()
		if _connection then
			_connection:Disconnect()
			_connection = false
		end
		if _dropdown then
			_dropdown:Destroy()
			_dropdown = false
		end
		_visuals = {}
		_open = false
		_2.ImageTransparency = 0.5
	end

	local function __updatePos(_1, _2)
		_1.Position = UDim2.fromOffset(_2.AbsolutePosition.X + _2.AbsoluteSize.X+3, _2.AbsolutePosition.Y + _1.AbsoluteSize.X - 7 - GuiInset.Y)
	end
	_Row.MouseButton1Click:Connect(function()
		if _open then
			_close()
			return
		end
		_open = true
		_2.ImageTransparency = 0.2
		local __dropdown = inst("CanvasGroup", {Parent = ScreenGui,
			BackgroundColor3 = Color3.fromRGB(20, 20, 20),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Size = UDim2.new(0, 128, 0, 135),
			AnchorPoint = Vector2.new(0, 0),
		})
		__updatePos(__dropdown, _Row)
		local __follow = _Row:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
			__updatePos(__dropdown, _Row)
		end)
		local __followself = __dropdown:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			__updatePos(__dropdown, _Row)
		end)
		__dropdown.Destroying:Connect(function()
			__follow:Disconnect()
			__followself:Disconnect()
		end)
		inst("UICorner", {Parent = __dropdown,
			CornerRadius = UDim.new(0, 5),
		})
		local __1 = inst("Frame", {Parent = __dropdown,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, 20),
		})
		local __searchbar = inst("TextBox", {Parent = __1,
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.fromRGB(43, 43, 43),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			ClearTextOnFocus = false,
			FontFace = ui.FontFace,
			PlaceholderColor3 = Color3.fromRGB(127, 127, 127),
			PlaceholderText = "search...",
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(1, -8, 1, -8),
			Text = "",
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
		})
		inst("UICorner", {Parent = __searchbar,
			CornerRadius = UDim.new(0, 3),
		})
		inst("UIPadding", {Parent = __searchbar,
			PaddingLeft = UDim.new(0, 3),
		})
		local __scrolling = inst("ScrollingFrame", {Parent = __dropdown,
			Active = true,
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = Color3.fromRGB(5, 101, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			Position = UDim2.new(0, 0, 0, 21),
			ScrollBarImageTransparency = 0.4000000059604645,
			ScrollBarThickness = 0,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			Size = UDim2.new(1, 0, 1, -21),
		})
		inst("UIListLayout", {Parent = __scrolling,
			SortOrder = Enum.SortOrder.LayoutOrder,
			--Padding = UDim.new(0, 1)
		})
		_dropdown = __dropdown

		if not _Searchable then
			__1.Visible = false
			__scrolling.Position = UDim2.new(0, 0, 0, 0)
			__scrolling.Size = UDim2.new(1, 0, 1, 0)
		end

		local _buttons = {}

		local function _countbuttons()
			local _total = 0
			for _ in pairs(_buttons) do
				_total = _total + 1
			end
			return _total
		end

		local function _addvisual(Parent)
			local _effect = insts:accentfade()
			_effect.BackgroundColor3 = ScreenGui:GetAttribute("AccentColor")
			_effect.Parent = Parent
			_effect.Name = "HJGDFHUDFGIU"
			local _accent = ScreenGui:GetAttributeChangedSignal("AccentColor"):Connect(function()
				_effect.BackgroundColor3 = ScreenGui:GetAttribute("AccentColor")
			end)
			_effect.Destroying:Connect(function()
				_accent:Disconnect()
			end)
			return _effect
		end
		local function _setselected(Option, State)
			_selected[Option] = State or nil
			if State then
				if _buttons[Option] and not _visuals[Option] then
					_visuals[Option] = _addvisual(_buttons[Option])
				end
			elseif _visuals[Option] then
				_visuals[Option]:Destroy()
				_visuals[Option] = nil
			end
		end

		for _, _option in ipairs(_Values) do
			local __Template = inst("TextButton", {Parent = __scrolling,
				AnchorPoint = Vector2.new(0.5, 0),
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				FontFace = ui.FontFace,
				Size = UDim2.new(1, 10, 0, 20),
				Text = "",
				TextColor3 = Color3.fromRGB(255, 255, 255),
				TextSize = 14,
				TextTransparency = 1,
				TextXAlignment = Enum.TextXAlignment.Left,
			})
			local __Text = inst("TextLabel", {Parent = __Template,
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				FontFace = ui.FontFace,
				Size = UDim2.new(1, 0, 1, 0),
				Text = tostring(_option),
				TextColor3 = Color3.fromRGB(255, 255, 255),
				TextSize = 14,
				TextXAlignment = Enum.TextXAlignment.Left,
			})
			inst("UIPadding", {Parent = __Text,
				PaddingLeft = UDim.new(0, 5),
			})
			_buttons[_option] = __Template
			local _totaloptions = _countbuttons()
			__dropdown.Size = UDim2.fromOffset(128, _totaloptions >= 6 and 135 or _totaloptions * 20 + (_Searchable and 20 or 0))
			__Template.Destroying:Connect(function()
				__dropdown.Size = UDim2.fromOffset(128, _totaloptions >= 6 and 135 or _totaloptions * 20 + (_Searchable and 20 or 0))
			end)
			if _selected[_option] then
				_visuals[_option] = _addvisual(__Template)
			end
			
			__Template.MouseEnter:Connect(function()
				if not __Template:FindFirstChild("HJGDFHUDFGIU") then
					local _effect = insts:accentfade()
					_effect.BackgroundColor3 = Color3.fromRGB(65, 65, 65)
					_effect.Parent = __Template
					_effect.Name = "HJGDFHUDFGIU2"
				end
			end)
			__Template.MouseLeave:Connect(function()
				if not __Template:FindFirstChild("HJGDFHUDFGIU") and __Template:FindFirstChild("HJGDFHUDFGIU2") then
					__Template.HJGDFHUDFGIU2:Destroy()
				end
			end)
			__Template.MouseButton1Click:Connect(function()
				if _Multi then
					_setselected(_option, not _selected[_option])
				else
					for _other in pairs(_selected) do
						_setselected(_other, false)
					end
					_setselected(_option, true)
				end
				if __Template:FindFirstChild("HJGDFHUDFGIU2") then __Template.HJGDFHUDFGIU2:Destroy() end
				task.spawn(_Callback, _getvalue())
			end)
		end

		__searchbar:GetPropertyChangedSignal("Text"):Connect(function()
			local _query = __searchbar.Text:lower()
			for _option, _button in pairs(_buttons) do
				_button.Visible = _query == "" or tostring(_option):lower():find(_query, 1, true) ~= nil
			end
		end)

		_connection = UserInputService.InputBegan:Connect(function(Input)
			if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end
			local _mouse = UserInputService:GetMouseLocation()
			local _point = _mouse - GuiInset
			local _position = __dropdown.AbsolutePosition
			local _size = __dropdown.AbsoluteSize
			local _rowposition = _Row.AbsolutePosition
			local _rowsize = _Row.AbsoluteSize
			if _point.X >= _rowposition.X and _point.X <= _rowposition.X + _rowsize.X and _point.Y >= _rowposition.Y and _point.Y <= _rowposition.Y + _rowsize.Y then return end
			if _point.X >= _position.X and _point.X <= _position.X + _size.X and _point.Y >= _position.Y and _point.Y <= _position.Y + _size.Y then return end
			_close()
		end)
	end)
	
	DropdownAPI.Element = "Dropdown"
	DropdownAPI.Value = _getvalue()
	
	function DropdownAPI:Get()
		return _getvalue()
	end
	function DropdownAPI:OnChanged(Fn)
		local _original = _Callback
		_Callback = function(Value)
			task.spawn(_original, Value)
			task.spawn(Fn, Value)
		end
	end
	function DropdownAPI:SetValue(Value)
		_close()
		_selected = {}
		if type(Value) == "table" then
			for _, _option in ipairs(Value) do
				_selected[_option] = true
				if not _Multi then break end
			end
		else
			_selected[Value] = true
		end
		task.spawn(_Callback, _getvalue())
	end
	
	Weed.Options.Dropdowns[Index] = DropdownAPI
	return DropdownAPI
end

function Weed.Page:AddColorPicker(Index, Options)
	local _Row, _RightSideFolder = Weed:devCreateRow(self.Frame, Options)
	local _LeftSideFolder = Weed:devCreateLabel(_Row, Options)
	local ColorPickerAPI = {}
	
	local _Default = Options.Default or Color3.new(1, 1, 1)
	local _Transparency = Options.Transparency or false
	local _Callback = Options.Callback or function() end
	
	local _Text = tostring(Options.Text or "")
	
	local _1 = inst("Frame", {Parent = _RightSideFolder,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(0, 24, 0, 20),
	})
	local _2 = inst("Frame", {Parent = _1,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(1, -10, 1, -6),
	})
	inst("UICorner", {Parent = _2,
		CornerRadius = UDim.new(0, 4),
	})
	
	_Row.MouseButton1Click:Connect(function()
		local _colorpicker = inst("CanvasGroup", {Parent = insts.Window1,
			BackgroundColor3 = Color3.fromRGB(20, 20, 20),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Position = UDim2.new(1, 3, 0, 0),
			Size = UDim2.new(0, 125, 0, 167),
		})
		inst("UICorner", {Parent = _colorpicker,
			CornerRadius = UDim.new(0, 5),
		})
		inst("UIListLayout", {Parent = _colorpicker,
			SortOrder = Enum.SortOrder.LayoutOrder,
		})
		local _header = insts:accentfade()
		_header.Parent = _colorpicker
		_header.Size = UDim2.new(1, 0, 0, 20)
		_header.BackgroundColor3 = ScreenGui:GetAttribute("AccentColor")
		inst("TextLabel", {Parent = _header,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			FontFace = ui.FontFace,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 1, 0),
			Text = _Text,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = 16,
		})
		local _middle = inst("Frame", {Parent = _colorpicker,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			LayoutOrder = 1,
			Position = UDim2.new(0, 0, 0, 20),
			Size = UDim2.new(1, 0, 0, 127),
		})
		local _canvas = inst("Frame", {Parent = _middle,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Size = UDim2.new(0, 110, 0, 110),
		})
		inst("UIPadding", {Parent = _canvas,
			PaddingBottom = UDim.new(0, 5),
			PaddingLeft = UDim.new(0, 5),
			PaddingRight = UDim.new(0, 5),
			PaddingTop = UDim.new(0, 5),
		})
		local _canvas1 = inst("TextButton", {Parent = _canvas,
			TextTransparency = 1,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
		})
		local _dot = inst("Frame", {Parent = _canvas1,
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Size = UDim2.new(0, 4, 0, 4),
		})
		inst("UICorner", {Parent = _dot,CornerRadius = UDim.new(1, 0),})
		inst("UIStroke", {Parent = _dot,})
		local _canvas2 = inst("CanvasGroup", {Parent = _canvas,
			BackgroundColor3 = Color3.fromRGB(0, 255, 8),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
		})
		inst("UICorner", {Parent = _canvas2,
			CornerRadius = UDim.new(0, 3),
		})
		local _canvasblack = inst("Frame", {Parent = _canvas2,
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 11,
		})
		inst("UIGradient", {Parent = _canvasblack,
			Rotation = 90,
			Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0, 0)}),
		})
		local _canvaswhite = inst("Frame", {Parent = _canvas2,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
			ZIndex = 10,
		})
		inst("UIGradient", {Parent = _canvaswhite,
			Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 1, 0)}),
		})
		local _hue = inst("Frame", {Parent = _middle,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Position = UDim2.new(0, 110, 0, 0),
			Size = UDim2.new(0, 15, 0, 110),
		})
		inst("UIPadding", {Parent = _hue,
			PaddingBottom = UDim.new(0, 5),
			PaddingRight = UDim.new(0, 5),
			PaddingTop = UDim.new(0, 5),
		})
		local _hue1 = inst("TextButton", {Parent = _hue,
			TextTransparency = 1,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
		})
		local _hue2 = inst("Frame", {Parent = _hue1,
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Position = UDim2.new(0.5, 0, 0, 0),
			Size = UDim2.new(1, 2, 0, 2),
		})
		inst("UICorner", {Parent = _hue2,CornerRadius = UDim.new(1, 0),})
		inst("UIStroke", {Parent = _hue2,})
		local _hue3 = inst("CanvasGroup", {Parent = _hue,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
		})
		inst("UICorner", {Parent = _hue3,CornerRadius = UDim.new(1, 0),})
		inst("UIGradient", {Parent = _hue3,
			Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
				ColorSequenceKeypoint.new(1/6, Color3.fromRGB(255, 255, 0)),
				ColorSequenceKeypoint.new(2/6, Color3.fromRGB(0, 255, 0)),
				ColorSequenceKeypoint.new(3/6, Color3.fromRGB(0, 255, 255)),
				ColorSequenceKeypoint.new(4/6, Color3.fromRGB(0, 0, 255)),
				ColorSequenceKeypoint.new(5/6, Color3.fromRGB(255, 0, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))}),
			Rotation = 90,
		})
	end)
	
	Weed.Options.ColorPickers[Index] = ColorPickerAPI
	return ColorPickerAPI
end




--[[
inst("UIGradient", {Parent = _hue3,
	Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
		ColorSequenceKeypoint.new(0.16670000553131104, Color3.fromRGB(255, 255, 0)),
		ColorSequenceKeypoint.new(0.33329999446868896, Color3.fromRGB(0, 255, 0)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
		ColorSequenceKeypoint.new(0.666700005531311, Color3.fromRGB(0, 0, 255)),
		ColorSequenceKeypoint.new(0.833299994468689, Color3.fromRGB(255, 0, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))}),
	Rotation = 90,
})]]






local a = Weed:CreateWindow({
	Title = "WeedUI",
	Version = "v1.0",
	AccentColor = Color3.fromRGB(255, 0, 0),
	
	AlwaysOnTop = true,
	Resizeable = true,
	Draggable = true,
	ShowCounter = true,
})

a:AddPage("1", {Text = "hi", Tooltip = "niggerfddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd"})
a:AddPage("2", {Text = "hi"})
a:AddPage("3", {Text = "hi"})
a:AddPage("4", {Text = "hi"})
a:AddToggle("5", {Text = "Toggle", Risky = true})
a:AddButton("6", {Text = "Button"})
a:AddLabel("Label",true)
a:AddSlider("8", {Text = "Slider"})
a:AddInput("9", {Text = "Input"})
a:AddDropdown("10", {Text = "Dropdown", Values = {"Option1", "Option2", "Option3"}})
a:AddColorPicker("11", {Text = "ColorPicker"})
a:AddDivider("12", {Text = "Divider"})

a.Options.Pages["1"]:AddPage("1.1", {Text = "b"})

task.spawn(function()
	while true do
		task.wait(5)
		a:SetAccentColor(Color3.new(math.random(), math.random(), math.random()))
	end
end)

return Weed
