local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/agarv0/WeedUI/main/Library.lua"))()

local Window = Library:CreateWindow({
    Title = "WeedUI",
    Version = "v1.0",
	AccentColor = Color3.fromRGB(5, 101, 255),
	ConfigFolder = "WeedUI"
})
-- Library.AccentColor = current accent color.
--[[ WINDOW
	ConfigFolder - Name of the folder used in the workspace to store configs.
		Fallbacks to Title if empty, errors if characters aren't valid in file names.

Window:SetAccentColor(Color)
	Changes the UI accent color.

Window:Notify({
	Title = "WeedUI",
	Text = "This is a notification.",
	Duration = 5, -- (optional)
	Icon = "rbxassetid://0", -- (optional)
})
	Uses StarterGui:SetCore("SendNotification") for notifing. (i would add a custom soon)

Config functions:
	Window:LoadConfig(Config)
	Window:SaveConfig(Name)
	Window:OverwriteConfig(Config)
	Window:DeleteConfig(Config)
	Window:SetAutoload(Config) -- Set to 'nil' to delete.
]]

Window:Label("Example Label")

local Toggle = Window:Toggle({
    Text = "Exmaple Toggle",
	Tooltip = "This is a tooltip.", -- You can use tooltip for everything.
	Default = false,
	Callback = function(State)
		print(State)
	end
})
--[[ TOGGLE
Toggle:Get()
	Returns the current state (true or false).

Toggle:SetState(State, Silent)
	Sets the toggle to State (true or false).
	The callback fires unless Silent is true.

Toggle:Toggle()
	Flips the current state and fires the callback.

Toggle:OnChanged(Fn)
	Adds onto the callback. Fn(State) fires when the state of the toggle changes.
EXAMPLE:
Toggle:OnChanged(function(State)
	print(State) -- This code runs when the toggle state changes.
end)
]]
Window:Button({
	Text = "Example Button",
	Tooltip = "Click to notify.",
	Callback = function()
		Window:Notify({
			Title = "Notifcation",
			Text = "This is a notifcation",
			Duration = 5,
		})
	end
})
--[[ BUTTON
None yet.
]]

local Slider = Window:Slider({
	Text = "Example Slider",
	Tooltip = "Hold to change the value of the slider.",
	Min = 0,
	Max = 100,
	Default = 0,
	Format = "{value}/{max}",
	Increment = 1,
	Decimals = 0,
	Callback = function(Value)
	end
})
--[[ SLIDER
Format placeholders (used inside the Format string):
	{value} - The current value of the slider.
	{min} - The minimum value of the slider.
	{max} - The maximum value of a slider.
	{percent} - How full the slider is as a percentage. (0 to 100)

Slider:Get()
	Returns the current value of the slider.

Slider:Set(Value, Min, Max)
	Sets the slider to Value, snapped to the Increment and Decimals of the slider.
	Min and Max are optional. If left out, the current Min and Max are kept.
	The callback fires after the value is set.

Slider:OnChanged(Fn)
	Adds onto the callback. Fn(Value) fires when the value of the slider changes.
EXAMPLE:
Slider:OnChanged(function(Value)
	print(Value)
end)
]]




local Page = Window:Page({
	Tooltip = "Click to enter the page.",
	Text = "Example Page",
})

local Text1 = Window:Text("Example Text") -- For comments and stuff.
--[[ TEXT
Text1:Set(NewText)
	Changes the text to NewText
]]


Window:Label("More")

Window:Button({
	Text = "Join Discord Server",
	Image = "rbxassetid://75871011309830",
	Tooltip = "Copy to clipboard.",
	Callback = function()
		setclipboard(Window:Discord())
		Window:Notify({Title = "Copied to clipboard", Text = Window:Discord()})
	end
})

Window:Button({
	Text = "Change Accent Color",
	Callback = function()
		Window:SetAccentColor(Color3.fromRGB(math.random(0, 255), math.random(0, 255), math.random(0, 255)))
	end
})


-- PAGE 2
Page:Label("Example Label #2")

Page:Toggle({
	Text = "Example Toggle #2",
	Image = "rbxassetid://122498238725085",
})

Page:Button({
	Text = "Example Button #2",
	Image = "rbxassetid://122498238725085",
})

Page:Page({
	Text = "Example Page 2#",
	Image = "rbxassetid://122498238725085",
})
