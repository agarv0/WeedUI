local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/agarv0/WeedUI/main/source.lua"))()

local Window = Library:CreateWindow({
    Title = "WeedUI",
    Version = "v1.0",
	AccentColor = Color3.fromRGB(5, 101, 255),
})
--[[
Window:SetAccentColor(Color)
	Changes the UI accent color.

Window:Notify({
	Title = "WeedUI",
	Text = "This is a notification.",
	Duration = 5, -- (optional)
	Icon = "rbxassetid://0", -- (optional)
})
	Uses StarterGui:SetCore("SendNotification") for notifing.
]]

Window:Label("Example Label #1")

local Toggle = Window:Toggle({
    Text = "Exmaple Toggle #1",
	Toggle = "This is a tooltip.",
	Default = false,
	Callback = function(State)
		print(State)
	end
})
--[[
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
	Text = "Example Button #1",
	Callback = function()
		Window:Notify({
			Title = "Notifcation",
			Text = "This is a notifcation",
			Duration = 5,
		})
	end
})

local Page = Window:Page({
	Text = "Example Page #1",
})

Window:Label("More")

Window:Button({
	Text = "Join Discord Server",
	Image = "rbxassetid://75871011309830",
	Callback = function()
		setclipboard(Window:Discord())
		Window:Notify({Title = "Copied to clipboard", Text = Window:Discord()})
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
