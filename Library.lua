if not game:IsLoaded() then game.Loaded:Wait() end
local WeedUIandAGARWAREDiscord = "https://discord.gg/cE2A9McBzH"
print("WeedUI by agarv")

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

local function GetInset()
	return GuiService:GetGuiInset()
end

local function inst(class, prop, extras)
	local obj = Instance.new(class)
	for Properity, Value in prop do
		obj[Properity] = Value
	end
	local objname = obj.Name
	if extras and extras.LockName then
		local _locked = false
		obj:GetPropertyChangedSignal("Name"):Connect(function()
			if _locked then return end
			_locked = true
			obj.Name = objname
			_locked = false
		end)
	end
	return obj
end
local function ProtectGui(Gui)
	if protectgui then
		protectgui(Gui)
	elseif syn and syn.protect_gui then
		syn.protect_gui(Gui)
	end
	local ok = pcall(function()
		Gui.Parent = CoreGui:FindFirstChild("RobloxGui") or CoreGui
	end)
	if not ok then
		Gui.Parent = PlayerGui
	end
end
local ScreenGui = inst("ScreenGui", {
	DisplayOrder = 2147483647,
	IgnoreGuiInset = true,
	ResetOnSpawn = false,
	ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
ProtectGui(ScreenGui)

local Weed = {
	FontColor = Color3.fromRGB(255, 255, 255),
	BackgroundColor = Color3.fromRGB(20, 20, 20),
	AccentColor = Color3.fromRGB(5, 101, 255),

	Black = Color3.new(0, 0, 0),
	Font = Enum.Font.Oswald,
	FontFace = Font.new("rbxasset://fonts/families/Oswald.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal),

	ScreenGui = ScreenGui,
	
	Window = {},
	Page = {},
}
ScreenGui:SetAttribute("AccentColor", Weed.AccentColor)
ScreenGui:SetAttribute("madebyagarv", "WeedUI")

Weed.Window.__index = Weed.Window
Weed.Page.__index = Weed.Page





local accentfadeefx = inst("Frame", {
	BackgroundColor3 = Weed.AccentColor,
	BorderColor3 = Color3.fromRGB(0, 0, 0),
	BorderSizePixel = 0,
	Size = UDim2.new(1, 0, 1, 0),
	ZIndex = -999999999,
})
do local _1 = inst("Frame", {Parent = accentfadeefx,
	BackgroundColor3 = Weed.AccentColor,
	BorderColor3 = Color3.fromRGB(0, 0, 0),
	BorderSizePixel = 0,
	Size = UDim2.new(1, 0, 1, 0),
	ZIndex = -999999999,
})
inst("UIGradient", {Parent = _1,
	Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))}),
	Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.375, 0)}),
}) end

local _____i = false
local insts = {}
function Weed:CreateWindow(Settings)
	if _____i then return end
	_____i = true
	local _title = Settings and Settings.Title or "WeedUI"
	local _version = Settings and Settings.Version or "v1.0"
	local _accentcolor = Settings and Settings.AccentColor or Color3.fromRGB(5, 101, 255)
	if _accentcolor ~= Weed.AccentColor then
		ScreenGui:SetAttribute("AccentColor", _accentcolor)
		Weed.AccentColor = _accentcolor
	end
	do
		local frame = inst("Frame", {
			Parent = ScreenGui,
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(0, 193, 0, 249),
			Draggable = true,
			Active = true,
		})
		insts.frame = frame
		local main = inst("CanvasGroup", {
			Parent = frame,
			BackgroundColor3 = Weed.BackgroundColor,
			BackgroundTransparency = 0,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0),
		})
		inst("UICorner", {
			Parent = main,
			CornerRadius = UDim.new(0, 5),
		})
		inst("UIShadow", {
			Parent = main,
			BlurRadius = UDim.new(0, 10),
			Transparency = 0.7,
		})
		local topbar = accentfadeefx:Clone()
		topbar.Parent = main
		topbar.Size = UDim2.new(1, 0, 0, 20)
		insts.TopBar = topbar
		insts.PageCounter = inst("TextLabel", {Parent = topbar,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			FontFace = Weed.FontFace,
			LayoutOrder = 1,
			Position = UDim2.new(0, -7, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
			Text = "",
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Right,
		})
		inst("TextLabel", {Parent = topbar,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			FontFace = Weed.FontFace,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 1, 0),
			Text = _title,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = 16,
		})
		inst("TextLabel", {Parent = topbar,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			FontFace = Weed.FontFace,
			LayoutOrder = 1,
			Position = UDim2.new(0, 7, 0, 0),
			Size = UDim2.new(1, 0, 1, 0),
			Text = _version,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = 16,
			TextXAlignment = Enum.TextXAlignment.Left,
		})
		
		
		local bottombar = accentfadeefx:Clone()
		bottombar.Parent = main
		bottombar.Size = UDim2.new(1, 0, 0, 20)
		bottombar.Position = UDim2.new(0, 0, 1, -20)
		insts.BottomBar = bottombar
		
		local bb1 = inst("TextButton", {Parent = bottombar,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			FontFace = Weed.FontFace,
			Size = UDim2.new(0, 20, 0, 20),
			Text = "",
			TextColor3 = Color3.fromRGB(0, 0, 0),
			TextSize = 14,
			TextTransparency = 1,
		})
		insts.PageBack = bb1
		insts.PageBackImage = inst("ImageLabel", {Parent = bb1,
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Image = "rbxassetid://129113930144228",
			ImageTransparency = 0.5,
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(1, -8, 1, -8),
		})
		insts.Scale = inst("TextButton", {Parent = bottombar,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			FontFace = Weed.FontFace,
			Position = UDim2.new(1, -20, 0, 0),
			Size = UDim2.new(0, 20, 0, 20),
			Text = "",
			TextColor3 = Color3.fromRGB(0, 0, 0),
			TextSize = 14,
			TextTransparency = 1,
		})
		inst("ImageLabel", {Parent = insts.Scale,
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Image = "rbxassetid://10734899164",
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Rotation = 90,
			Size = UDim2.new(1, -4, 1, -4),
		})
		insts.PageText = inst("TextLabel", {Parent = bottombar,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			FontFace = Weed.FontFace,
			LayoutOrder = 1,
			Size = UDim2.new(1, 0, 1, 0),
			Text = "None",
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = 14,
		})
		do
			local function GetScale()
				return 1
			end
			local DragInput = nil
			local DragStart = nil
			local StartSize = nil
			insts.Scale.InputBegan:Connect(function(Input)
				if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end
				if DragInput then return end
				DragInput = Input
				DragStart = Vector2.new(Input.Position.X, Input.Position.Y)
				StartSize = Vector2.new(frame.Size.X.Offset, frame.Size.Y.Offset)
				local AbsPos = frame.AbsolutePosition
				local Inset = GetInset()
				local Scale = GetScale()
				frame.AnchorPoint = Vector2.new(0, 0)
				frame.Position = UDim2.new(0, AbsPos.X / Scale, 0, (AbsPos.Y + Inset.Y) / Scale)
				Input.Changed:Connect(function()
					if Input.UserInputState == Enum.UserInputState.End and DragInput == Input then
						local AbsSize = frame.AbsoluteSize
						local AbsPos2 = frame.AbsolutePosition
						local Inset2 = GetInset()
						local Scale2 = GetScale()
						frame.AnchorPoint = Vector2.new(0.5, 0.5)
						frame.Position = UDim2.new(0, (AbsPos2.X + AbsSize.X / 2) / Scale2, 0, (AbsPos2.Y + AbsSize.Y / 2 + Inset2.Y) / Scale2)
						DragInput = nil
					end
				end)
			end)
			UserInputService.InputChanged:Connect(function(Input)
				if not DragInput then return end
				if Input.UserInputType == Enum.UserInputType.MouseMovement then
					local Delta = Vector2.new(Input.Position.X - DragStart.X, Input.Position.Y - DragStart.Y)
					local Scale = GetScale()
					local NewX = math.max(40, StartSize.X + Delta.X / Scale)
					local NewY = math.max(40, StartSize.Y + Delta.Y / Scale)
					frame.Size = UDim2.new(frame.Size.X.Scale, NewX, frame.Size.Y.Scale, NewY)
				elseif Input.UserInputType == Enum.UserInputType.Touch and Input == DragInput then
					local Delta = Vector2.new(Input.Position.X - DragStart.X, Input.Position.Y - DragStart.Y)
					local Scale = GetScale()
					local NewX = math.max(40, StartSize.X + Delta.X / Scale)
					local NewY = math.max(40, StartSize.Y + Delta.Y / Scale)
					frame.Size = UDim2.new(frame.Size.X.Scale, NewX, frame.Size.Y.Scale, NewY)
				end
			end)
		end
		insts.PageFolder = inst("Folder", {Parent = main})
		local _rootpage = setmetatable({Frame = Weed:devCreatePage(), Name = "None"}, Weed.Page)
		insts.PageStack = {}
		Weed:devOpenPage(_rootpage)
		insts.PageBack.MouseButton1Click:Connect(function()
			Weed:devBackPage()
		end)
		return _rootpage
	end
end
insts.Tooltip = inst("TextLabel", {
	BackgroundColor3 = Color3.fromRGB(20, 20, 20),
	BackgroundTransparency = 0.15000000596046448,
	BorderColor3 = Color3.fromRGB(0, 0, 0),
	BorderSizePixel = 0,
	FontFace = Weed.FontFace,
	Position = UDim2.new(0.626427412033081, 0, 0.4551645815372467, 0),
	Size = UDim2.new(0, 0, 0, 0),
	TextColor3 = Color3.fromRGB(255, 255, 255),
	TextSize = 14,
	TextWrapped = true,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 99999999,
	AnchorPoint = Vector2.new(0, 1),
})
inst("UIPadding", {
	PaddingBottom = UDim.new(0, 3),
	PaddingLeft = UDim.new(0, 3),
	PaddingRight = UDim.new(0, 3),
	PaddingTop = UDim.new(0, 3),
})
function Weed:devAttachTooltip(Button, Message)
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

		_textlabel.Size = UDim2.new(0, _bounds.X + (3 * 2), 0, _bounds.Y + (3 * 2))
	end
	local _tooltip = false
	local _follow = false
	local function _move()
		if not _tooltip then return end
		local _mouse = UserInputService:GetMouseLocation()
		local _inset = GuiService:GetGuiInset()
		_tooltip.Position = UDim2.fromOffset(_mouse.X - _inset.X, _mouse.Y)
	end
	Button.MouseEnter:Connect(function()
		_tooltip = insts.Tooltip:Clone()
		_tooltip.Text = "  "..tostring(Message)
		_updatesize(_tooltip)
		_move()
		_tooltip.Parent = ScreenGui
		_follow = RunService.RenderStepped:Connect(_move)
	end)
	Button.MouseLeave:Connect(function()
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

function Weed:devCreateLabel(Inst, Settings)
	local _image = Settings and Settings.Image
	local _text = Settings and Settings.Text
	local _Label = {}
	
	local _folder = inst("Frame", {Parent = Inst,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0),
	})
	inst("UIListLayout", {Parent = _folder,
		FillDirection = Enum.FillDirection.Horizontal,
		SortOrder = Enum.SortOrder.LayoutOrder,
	})
	if _image then
		local _1 = inst("Frame", {Parent = _folder,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			LayoutOrder = -1,
			Size = UDim2.new(0, 17, 0, 20),
		})
		inst("ImageLabel", {Parent = _1,
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Image = _image,
			Position = UDim2.new(0.5, 6, 0.5, 0),
			Size = UDim2.new(1, -5, 1, -8),
		})
	end
	if _text then
		local _2 = inst("TextLabel", {Parent = _folder,
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			FontFace = Weed.FontFace,
			Size = UDim2.new(0, 0, 0, 20),
			Text = _text,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
		})
		inst("UIPadding", {Parent = _2,
			PaddingLeft = UDim.new(0, 10),
		})
	end
	return _Label
end
function Weed:devCreateRow(Parent, Settings)
	local _tooltip = Settings and Settings.Tooltip or false
	local _row = inst("TextButton", {Parent = Parent,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 20),
		Text = "",
		TextTransparency = 1,
	})
	_row.MouseEnter:Connect(function()
		local _1 = accentfadeefx:Clone()
		_1.Parent = _row
		_1.Name = "HJGDFHUDFGIU"
	end)
	_row.MouseLeave:Connect(function()
		_row:FindFirstChild("HJGDFHUDFGIU"):Destroy()
	end)
	ScreenGui:GetAttributeChangedSignal("AccentColor"):Connect(function()
		if _row:FindFirstChild("HJGDFHUDFGIU") then
			_row:FindFirstChild("HJGDFHUDFGIU").BackgroundColor3 = ScreenGui:GetAttribute("AccentColor")
		end
	end)
	local rightsidefolder = inst("Frame", {Parent = _row,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0),
	})
	inst("UIListLayout", {Parent = rightsidefolder,
		FillDirection = Enum.FillDirection.Horizontal,
		HorizontalAlignment = Enum.HorizontalAlignment.Right,
		SortOrder = Enum.SortOrder.LayoutOrder,
	})
	if _tooltip then
		Weed:devAttachTooltip(_row, _tooltip)
	end
	Weed:devUpdateCounter()
	return _row, rightsidefolder
end

function Weed:devCreatePage()
	local _page = inst("ScrollingFrame", {Parent = insts.PageFolder,
		Active = true,
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		Position = UDim2.new(0, 0, 0, 20),
		ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0),
		ScrollBarThickness = 0,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Size = UDim2.new(1, 0, 1, -40),
		Visible = false,
	})
	inst("UIListLayout", {Parent = _page,
		SortOrder = Enum.SortOrder.LayoutOrder,
	})
	return _page
end








function Weed:devUpdateCounter()
	local _stack = insts.PageStack
	local _top = _stack and _stack[#_stack]
	if not _top then return end
	local _count = 0
	for _, _child in pairs(_top.Frame:GetChildren()) do
		if _child:IsA("TextButton") then
			_count = _count + 1
		end
	end
	insts.PageCounter.Text = tostring(_count)
end

function Weed:devOpenPage(PageObject)
	local _stack = insts.PageStack
	local _top = _stack[#_stack]
	if _top then
		_top.Frame.Visible = false
	end
	_stack[#_stack + 1] = PageObject
	PageObject.Frame.Visible = true
	insts.PageText.Text = PageObject.Name
	Weed:devUpdateCounter()
	insts.PageBackImage.ImageTransparency = #_stack > 1 and 0 or 0.5
end

function Weed:devBackPage()
	local _stack = insts.PageStack
	if #_stack <= 1 then return end
	_stack[#_stack].Frame.Visible = false
	_stack[#_stack] = nil
	local _top = _stack[#_stack]
	_top.Frame.Visible = true
	insts.PageText.Text = _top.Name
	Weed:devUpdateCounter()
	insts.PageBackImage.ImageTransparency = #_stack > 1 and 0 or 0.5
end

function Weed.Page:Toggle(Settings)
	local _row, _right = Weed:devCreateRow(self.Frame, Settings)
	Weed:devCreateLabel(_row, Settings)
	
	local _text = Settings.Text or false
	local _image = Settings.Image or false
	local _callback = Settings.Callback or function() end
	local _default = Settings.Default or false
	local _state = _default
	local _fireoninit = Settings.FireOnInit ~= false
	
	local _1 = inst("Frame", {Parent = _right,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(0, 35, 0, 20),
	})
	local _toggleframe = inst("Frame", {Parent = _1,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Color3.fromRGB(70, 70, 70),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(1, -14, 1, -10),
	})
	inst("UICorner", {Parent = _toggleframe,
		CornerRadius = UDim.new(1, 0),
	})
	
	local function _applystate()
		_toggleframe.BackgroundColor3 = _state and Weed.AccentColor or Color3.fromRGB(70, 70, 70)
	end
	local function _toggle()
		_state = not _state
		_applystate()
		task.spawn(_callback, _state)
	end
	_applystate()
	_row.MouseButton1Click:Connect(_toggle)
	
	local ToggleAPI = {}
	ToggleAPI.Element = "Toggle"
	function ToggleAPI:Get()
		return _state
	end
	function ToggleAPI:OnChanged(Fn)
		local _original = _callback
		_callback = function(State)
			task.spawn(_original, _state)
			task.spawn(Fn, _state)
		end
	end
	function ToggleAPI:SetState(State, Silent)
		_state = State
		_applystate()
		if not Silent then task.spawn(_callback, _state) end
	end
	function ToggleAPI:Toggle()
		_toggle()
	end
	if _fireoninit then task.spawn(_callback, _state) end
	
	ScreenGui:GetAttributeChangedSignal("AccentColor"):Connect(function()
		if _state then
			_toggleframe.BackgroundColor3 = ScreenGui:GetAttribute("AccentColor")
		end
	end)
	return ToggleAPI
end

function Weed.Page:Button(Settings)
	local _row = Weed:devCreateRow(self.Frame, Settings)
	Weed:devCreateLabel(_row, Settings)

	local _text = Settings.Text or false
	local _image = Settings.Image or false
	local _callback = Settings.Callback or function() end
	
	_row.MouseButton1Click:Connect(function()
		task.spawn(_callback)
	end)
end

function Weed.Page:Page(Settings)
	local _row, _right = Weed:devCreateRow(self.Frame, Settings)
	Weed:devCreateLabel(_row, Settings)

	local _text = Settings.Text or false
	local _image = Settings.Image or false
	
	local _pageobject = setmetatable({Frame = Weed:devCreatePage(), Name = _text or "Page"}, Weed.Page)
	
	local _1 = inst("Frame", {Parent = _right,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Size = UDim2.new(0, 20, 0, 20),
	})
	inst("ImageLabel", {Parent = _1,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Image = "rbxassetid://129113930144228",
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Rotation = 180,
		Size = UDim2.new(1, -10, 1, -10),
	})

	_row.MouseButton1Click:Connect(function()
		Weed:devOpenPage(_pageobject)
	end)
	return _pageobject
end

function Weed.Page:Label(Text, LayoutOrder)
	local _text = Text or ""
	local _layoutorder = LayoutOrder or 0
	local _row = inst("TextButton", {Parent = self.Frame,
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 20),
		Text = "",
		LayoutOrder = _layoutorder,
	})
	local _2 = inst("Frame", {Parent = _row,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Color3.fromRGB(5, 101, 255),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(1, -26, 0, 2),
		ZIndex = -1,
	})
	local _1 = inst("TextLabel", {Parent = _row,
		AnchorPoint = Vector2.new(0.5, 0.5),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.fromRGB(20, 20, 20),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		FontFace = Weed.FontFace,
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 0, 0, 20),
		Text = _text,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 14,
	})
	inst("UIPadding", {Parent = _1,
		PaddingLeft = UDim.new(0, 9),
		PaddingRight = UDim.new(0, 9),
	})
	ScreenGui:GetAttributeChangedSignal("AccentColor"):Connect(function()
		_2.BackgroundColor3 = ScreenGui:GetAttribute("AccentColor")
	end)
end

function Weed.Page:Slider(Settings)
	local _text = Settings.Text or ""
	local _max = Settings.Max or 100
	local _min = Settings.Min or 0
	local _default = Settings.Default or 0
	local _increment = Settings.Increment or 1
	local _decimals = Settings.Decimals or 0
	local _format = Settings.Format or "{min}/{max}"
	local _callback = Settings.Callback or function() end
	
	local __row, __right = Weed:devCreateRow(self.Frame, Settings)
	__row.Size = UDim2.new(1, 0, 0, 40)
	Weed:devCreateLabel(__row, Settings)
	local _formatlabel = inst("TextLabel", {Parent = __right,
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		FontFace = Weed.FontFace,
		Size = UDim2.new(0, 0, 0, 20),
		Text = "",
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
	})
	inst("UIPadding", {Parent = _formatlabel,
		PaddingRight = UDim.new(0, 10),
	})
	local _sliderinput = inst("TextButton", {Parent = __row,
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
		BackgroundColor3 = Weed.AccentColor,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		Size = UDim2.new(0, 0, 1, 0),
	})
	local _value = _default
	local _dragging = false

	local function _round(Number)
		local _snapped = math.floor((Number - _min) / _increment + 0.5) * _increment + _min
		local _mult = 10 ^ _decimals
		_snapped = math.floor(_snapped * _mult + 0.5) / _mult
		return math.clamp(_snapped, _min, _max)
	end
	local function _render()
		local _range = _max - _min
		local _alpha = _range == 0 and 0 or (_value - _min) / _range
		_slidercolor.Size = UDim2.new(_alpha, 0, 1, 0)
		local _replacements = {
			value = tostring(_value),
			min = tostring(_min),
			max = tostring(_max),
			percent = tostring(math.floor(_alpha * 100 + 0.5)),
		}
		_formatlabel.Text = (_format:gsub("{(%w+)}", function(Key)
			return _replacements[Key]
		end))
	end
	local function _updatefrominput(InputX)
		local _alpha = math.clamp((InputX - _1.AbsolutePosition.X) / _1.AbsoluteSize.X, 0, 1)
		local _new = _round(_min + _alpha * (_max - _min))
		if _new ~= _value then
			_value = _new
			_render()
			task.spawn(_callback, _value)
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

	local SliderAPI = {}
	SliderAPI.Element = "Slider"
	function SliderAPI:Get()
		return _value
	end
	function SliderAPI:OnChanged(Fn)
		local _original = _callback
		_callback = function(Value)
			task.spawn(_original, _value)
			task.spawn(Fn, _value)
		end
	end
	function SliderAPI:Set(Value, Min, Max)
		_min = Min or _min
		_max = Max or _max
		_value = _round(Value)
		_render()
		task.spawn(_callback, _value)
	end

	ScreenGui:GetAttributeChangedSignal("AccentColor"):Connect(function()
		_slidercolor.BackgroundColor3 = ScreenGui:GetAttribute("AccentColor")
	end)
	return SliderAPI
end

function Weed.Page:Input(Settings)
	local _default = Settings.Default or ""
	local _placeholder = tostring(Settings.Placeholder) or "..."
	local _callback = Settings.Callback or function() end
	local _clearonfocus = Settings.ClearTextOnFocus ~= false
	local _numeric = Settings.Numeric or false
	local _maxcharacters = Settings.MaxCharacters or math.huge
	
	local __row, __right = Weed:devCreateRow(self.Frame, Settings)
	__row.Size = UDim2.new(1, 0, 0, 40)
	Weed:devCreateLabel(__row, Settings)
	
	local _textbox = inst("TextBox", {Parent = __row,
		AnchorPoint = Vector2.new(0.5, 0),
		BackgroundColor3 = Color3.fromRGB(43, 43, 43),
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		CursorPosition = -1,
		FontFace = Weed.FontFace,
		PlaceholderText = _placeholder,
		Position = UDim2.new(0.5, 0, 0, 22),
		Size = UDim2.new(1, -20, 0, 12),
		Text = _default,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = _clearonfocus,
	})
	inst("UIPadding", {Parent = _textbox,
		PaddingLeft = UDim.new(0, 3),
	})
	inst("UICorner", {Parent = _textbox,
		CornerRadius = UDim.new(0, 3),
	})
	_textbox:GetPropertyChangedSignal("Text"):Connect(function()
		if _numeric then
			local _filtered = _textbox.Text:gsub("[^1234567890]", "")
			if _filtered ~= _textbox.Text then
				_textbox.Text = _filtered
			end
		end
		if #_textbox.Text > _maxcharacters then
			local _cursor = _textbox.CursorPosition
			local _extra = #_textbox.Text - _maxcharacters
			if _cursor == -1 then
				_textbox.Text = _textbox.Text:sub(1, _maxcharacters)
			else
				local _cut = math.max(_cursor - 1 - _extra, 0)
				_textbox.Text = _textbox.Text:sub(1, _cut) .. _textbox.Text:sub(_cursor)
				_textbox.CursorPosition = _cut + 1
			end
		end
	end)
	
	_textbox.FocusLost:Connect(function(EnterPressed)
		task.spawn(_callback, _textbox.Text)
	end)
	local InputAPI = {}
	function InputAPI:Set(Text)
		_textbox.Text = Text
	end
	function InputAPI:Get()
		return _textbox.Text
	end
	function InputAPI:OnChanged(Fn)
		local _original = _callback
		_callback = function(Value)
			task.spawn(_original, _textbox.Text)
			task.spawn(Fn, _textbox.Text)
		end
	end
	return InputAPI
end

function Weed.Page:Dropdown(Settings)
	local _searchable = Settings.Searchable == true
	local _multi = Settings.Multi == true
	local _default = Settings.Default or {}
	if type(_default) == "string" then
		_default = {_default}
	end
	local _selected = {}
	for _, _option in ipairs(_default) do
		_selected[_option] = true
		if not _multi then break end
	end
	local _options = Settings.Options or {}
	local _callback = Settings.Callback or function() end
	
	local _open = false
	local _dropdown = false
	local _connection = false
	local _visuals = {}

	local function _getvalue()
		if not _multi then
			for _, _option in ipairs(_options) do
				if _selected[_option] then return _option end
			end
			return nil
		end
		local _list = {}
		for _, _option in ipairs(_options) do
			if _selected[_option] then
				_list[#_list + 1] = _option
			end
		end
		return _list
	end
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
	end
	
	local __row, __right = Weed:devCreateRow(self.Frame, Settings)
	Weed:devCreateLabel(__row, Settings)
	
	local _1 = inst("Frame", {Parent = __right,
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
	
	local function __updatePos(_1, _2)
		local _inset = GuiService:GetGuiInset()
		_1.Position = UDim2.fromOffset(_2.AbsolutePosition.X + _2.AbsoluteSize.X+3, _2.AbsolutePosition.Y + _1.AbsoluteSize.X - 7 - _inset.Y)
	end
	__row.MouseButton1Click:Connect(function()
		if _open then
			_close()
			return
		end
		_open = true
		local __dropdown = inst("CanvasGroup", {Parent = ScreenGui,
			BackgroundColor3 = Color3.fromRGB(20, 20, 20),
			BorderColor3 = Color3.fromRGB(0, 0, 0),
			BorderSizePixel = 0,
			Size = UDim2.new(0, 128, 0, 135),
			AnchorPoint = Vector2.new(0, 0),
		})
		__updatePos(__dropdown, __row)
		local __follow = __row:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
			__updatePos(__dropdown, __row)
		end)
		local __followself = __dropdown:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			__updatePos(__dropdown, __row)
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
			FontFace = Weed.FontFace,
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
		})
		_dropdown = __dropdown

		if not _searchable then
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
			local _effect = accentfadeefx:Clone()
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

		for _, _option in ipairs(_options) do
			local __Template = inst("TextButton", {Parent = __scrolling,
				AnchorPoint = Vector2.new(0.5, 0),
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				BackgroundTransparency = 1,
				BorderColor3 = Color3.fromRGB(0, 0, 0),
				BorderSizePixel = 0,
				FontFace = Weed.FontFace,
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
				FontFace = Weed.FontFace,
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
			__dropdown.Size = UDim2.fromOffset(128, _totaloptions >= 6 and 135 or _totaloptions * 20 + (_searchable and 20 or 0))
			__Template.Destroying:Connect(function()
				__dropdown.Size = UDim2.fromOffset(128, _totaloptions >= 6 and 135 or _totaloptions * 20 + (_searchable and 20 or 0))
			end)
			if _selected[_option] then
				_visuals[_option] = _addvisual(__Template)
			end

			__Template.MouseButton1Click:Connect(function()
				if _multi then
					_setselected(_option, not _selected[_option])
				else
					for _other in pairs(_selected) do
						_setselected(_other, false)
					end
					_setselected(_option, true)
				end
				task.spawn(_callback, _getvalue())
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
			local _inset = GuiService:GetGuiInset()
			local _point = _mouse - _inset
			local _position = __dropdown.AbsolutePosition
			local _size = __dropdown.AbsoluteSize
			local _rowposition = __row.AbsolutePosition
			local _rowsize = __row.AbsoluteSize
			if _point.X >= _rowposition.X and _point.X <= _rowposition.X + _rowsize.X and _point.Y >= _rowposition.Y and _point.Y <= _rowposition.Y + _rowsize.Y then return end
			if _point.X >= _position.X and _point.X <= _position.X + _size.X and _point.Y >= _position.Y and _point.Y <= _position.Y + _size.Y then return end
			_close()
		end)
	end)

	local DropdownAPI = {}
	DropdownAPI.Element = "Dropdown"
	function DropdownAPI:Get()
		return _getvalue()
	end
	function DropdownAPI:OnChanged(Fn)
		local _original = _callback
		_callback = function(Value)
			task.spawn(_original, Value)
			task.spawn(Fn, Value)
		end
	end
	function DropdownAPI:Set(Value)
		_close()
		_selected = {}
		if type(Value) == "table" then
			for _, _option in ipairs(Value) do
				_selected[_option] = true
				if not _multi then break end
			end
		else
			_selected[Value] = true
		end
		task.spawn(_callback, _getvalue())
	end
	return DropdownAPI
end

function Weed.Page:Text(Settings)
	local _text = Settings or ""
	
	local _textlabel = inst("TextLabel", {Parent = self.Frame,
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 1,
		BorderColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
		FontFace = Weed.FontFace,
		Size = UDim2.new(1, 0, 0, 0),
		Text = _text,
		TextColor3 = Color3.fromRGB(255, 255, 255),
		TextSize = 14,
		TextWrapped = true,
		RichText = true,
		TextXAlignment = Enum.TextXAlignment.Left,
	})
	inst("UIPadding", {Parent = _textlabel,
		PaddingBottom = UDim.new(0, 3),
		PaddingLeft = UDim.new(0, 10),
		PaddingRight = UDim.new(0, 10),
		PaddingTop = UDim.new(0, 3),
	})
	
	local TextAPI = {}
	function TextAPI:Set(Text)
		_textlabel.Text = Text
	end
	return TextAPI
end




function Weed.Page:Notify(Settings)
	local _title = Settings and Settings.Title or "WeedUI"
	local _text = Settings and Settings.Text or ""
	local _duration = Settings and Settings.Duration or 5
	local _icon = Settings and Settings.Icon

	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = _title,
			Text = _text,
			Duration = _duration,
			Icon = _icon,
		})
	end)
end

function Weed.Page:Discord()
	return WeedUIandAGARWAREDiscord
end

function Weed.Page:SetAccentColor(Color)
	ScreenGui:SetAttribute("AccentColor", Color)
end

ScreenGui:GetAttributeChangedSignal("AccentColor"):Connect(function()
	Weed.AccentColor = ScreenGui:GetAttribute("AccentColor")
	accentfadeefx.BackgroundColor3 = Weed.AccentColor
	insts.TopBar.BackgroundColor3 = Weed.AccentColor
	insts.BottomBar.BackgroundColor3 = Weed.AccentColor
end)

if IsStudio then
	local Window = Weed:CreateWindow({
		
	})
	Window:Label("Example Label")
	Window:Dropdown({
		Text = "Example Dropdown",
		Multi = false,
		Options = {"Option #1", "Option #2", "Option #3"},
		Default = {},
		Tooltip = "This is a dropdown.",
		Searchable = false,
		Callback = function(Selected)
			print(Selected)
		end
	})
	Window:Toggle({
		Text = "Example Toggle",
		Tooltip = "This is a tooltip.",
	})
	Window:Button({Text = "Example Button"})
	Window:Slider({
		Text = "Example Slider",
		Min = 0,
		Max = 100,
		Format = "{value}/{max}",
		Increment = 1,
		Decimals = 0,
		Tooltip = "This is a slider.",
		Callback = function(Value)
			print(Value)
		end
	})
	Window:Page({Text = "Example Page"})
	Window:Input({
		Text = "Example Input",
		Default = "hi",
		Numeric = false,
		MaxCharacters = 10,
		Placeholder = "Type here",
		Tooltip = "This is an input.",
		ClearTextOnFocus = false,
		Callback = function(Value)
			print(Value)
		end
	})
	Window:Dropdown({
		Text = "Example Dropdown #2",
		Multi = true,
		Options = {"Option #1", "Option #2", "Option #3", "Option #4", "Option #5",
			"Option #6", "Option #7", "Option #8", "Option #9", "Option #10"},
		Default = {},
		Tooltip = "This is a multi-select & searchable dropdown.",
		Searchable = true,
		Callback = function(Selected)
			print(Selected)
		end
	})
	
	Window:Label("More")
	Window:Page({
		Text = "Settings",
		Image = "rbxassetid://137945854328407",
	})
	Window:Button({Text = "Change Accent Color",
		Callback = function()
			Window:SetAccentColor(Color3.fromHSV(math.random(), 1, 1))
		end
	})
end

return Weed
