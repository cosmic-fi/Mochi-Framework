local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Candy = {}

function Candy.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Candy"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "CandyStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "CandyStyleLink"
	styleLink.StyleSheet = styleSheet
	styleLink.Parent = screen

	local responsiveBindings = {}
	local refreshResponsive
	local disconnectResponsive

	Runtime.addStyleRule(styleSheet, ".LumlBase", 0, {
		["BackgroundTransparency"] = 1,
		["BorderSizePixel"] = 0,
	})
	Runtime.addStyleRule(styleSheet, "ScrollingFrame", 0, {
		["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
		["CanvasSize"] = UDim2.new(0, 0, 0, 0),
		["ScrollBarThickness"] = 6,
	})
	Runtime.addStyleRule(styleSheet, ".e1", 10, {
		["BackgroundColor3"] = Color3.fromHex("ff8fc4"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e1::UICorner", 10, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e1::UIStroke", 10, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e2", 20, {
		["BackgroundColor3"] = Color3.fromHex("ffd166"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e2::UICorner", 20, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e2::UIStroke", 20, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e3", 30, {
		["BackgroundColor3"] = Color3.fromHex("b794ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e3::UICorner", 30, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e3::UIStroke", 30, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e4", 40, {
		["BackgroundColor3"] = Color3.fromHex("ff5fa8"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e4::UICorner", 40, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e4::UIStroke", 40, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 6,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e5", 50, {
		["BackgroundColor3"] = Color3.fromHex("9d7bff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e5::UICorner", 50, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e5::UIStroke", 50, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 6,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e6", 60, {
		["BackgroundColor3"] = Color3.fromHex("ffae2b"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e6::UICorner", 60, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e6::UIStroke", 60, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 6,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e7", 70, {
		["BackgroundColor3"] = Color3.fromHex("35c795"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e7::UICorner", 70, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e7::UIStroke", 70, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 6,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e8", 80, {
		["BackgroundColor3"] = Color3.fromHex("4fbaff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e8::UICorner", 80, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e8::UIStroke", 80, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 6,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e9", 90, {
		["BackgroundColor3"] = Color3.fromHex("ff5fa8"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e9::UICorner", 90, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e9::UIStroke", 90, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e10", 100, {
		["BackgroundColor3"] = Color3.fromHex("ff5470"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e10::UICorner", 100, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e10::UIStroke", 100, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e11", 110, {
		["BackgroundColor3"] = Color3.fromHex("ffe3f1"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e11::UICorner", 110, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e11::UIStroke", 110, {
		["Color"] = Color3.fromHex("ffb3d6"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e12", 120, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e12::UICorner", 120, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e13", 130, {
		["BackgroundColor3"] = Color3.fromHex("35c795"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e13::UICorner", 130, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e13::UIStroke", 130, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e14", 140, {
		["BackgroundColor3"] = Color3.fromHex("ffe3f1"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e14::UICorner", 140, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e14::UIStroke", 140, {
		["Color"] = Color3.fromHex("ffb3d6"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e15", 150, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e15::UICorner", 150, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e16", 160, {
		["BackgroundColor3"] = Color3.fromHex("35c795"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e16::UICorner", 160, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e16::UIStroke", 160, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e17", 170, {
		["BackgroundColor3"] = Color3.fromHex("ffe3f1"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e17::UICorner", 170, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e17::UIStroke", 170, {
		["Color"] = Color3.fromHex("ffb3d6"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e18", 180, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e18::UICorner", 180, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e19", 190, {
		["BackgroundColor3"] = Color3.fromHex("35c795"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e19::UICorner", 190, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e19::UIStroke", 190, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e20", 200, {
		["BackgroundColor3"] = Color3.fromHex("ffe3f1"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e20::UICorner", 200, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e20::UIStroke", 200, {
		["Color"] = Color3.fromHex("ffb3d6"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e21", 210, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e21::UICorner", 210, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e22", 220, {
		["BackgroundColor3"] = Color3.fromHex("35c795"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e22::UICorner", 220, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e22::UIStroke", 220, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e23", 230, {
		["BackgroundColor3"] = Color3.fromHex("fff7fb"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e23::UICorner", 230, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e23::UIStroke", 230, {
		["Color"] = Color3.fromHex("ff9fcd"),
		["Transparency"] = 0,
		["Thickness"] = 6,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e24", 240, {
		["BackgroundColor3"] = Color3.fromHex("ff5fa8"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e24::UICorner", 240, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e24::UIStroke", 240, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e25", 250, {
		["BackgroundColor3"] = Color3.fromHex("ff5470"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e25::UICorner", 250, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e25::UIStroke", 250, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e26", 260, {
		["BackgroundColor3"] = Color3.fromHex("ffe3f1"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e26::UICorner", 260, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e26::UIStroke", 260, {
		["Color"] = Color3.fromHex("ffb3d6"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e27", 270, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e27::UICorner", 270, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e28", 280, {
		["BackgroundColor3"] = Color3.fromHex("35c795"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e28::UICorner", 280, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e28::UIStroke", 280, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e29", 290, {
		["BackgroundColor3"] = Color3.fromHex("ffe3f1"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e29::UICorner", 290, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e29::UIStroke", 290, {
		["Color"] = Color3.fromHex("ffb3d6"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e30", 300, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e30::UICorner", 300, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e31", 310, {
		["BackgroundColor3"] = Color3.fromHex("35c795"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e31::UICorner", 310, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e31::UIStroke", 310, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e32", 320, {
		["BackgroundColor3"] = Color3.fromHex("ffe3f1"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e32::UICorner", 320, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e32::UIStroke", 320, {
		["Color"] = Color3.fromHex("ffb3d6"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e33", 330, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e33::UICorner", 330, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e34", 340, {
		["BackgroundColor3"] = Color3.fromHex("35c795"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e34::UICorner", 340, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e34::UIStroke", 340, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e35", 350, {
		["BackgroundColor3"] = Color3.fromHex("ffe3f1"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e35::UICorner", 350, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e35::UIStroke", 350, {
		["Color"] = Color3.fromHex("ffb3d6"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e36", 360, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e36::UICorner", 360, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e37", 370, {
		["BackgroundColor3"] = Color3.fromHex("35c795"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e37::UICorner", 370, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e37::UIStroke", 370, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e38", 380, {
		["BackgroundColor3"] = Color3.fromHex("fff7fb"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e38::UICorner", 380, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e38::UIStroke", 380, {
		["Color"] = Color3.fromHex("ff9fcd"),
		["Transparency"] = 0,
		["Thickness"] = 6,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e39", 390, {
		["BackgroundColor3"] = Color3.fromHex("ff5fa8"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e39::UICorner", 390, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e39::UIStroke", 390, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, "#text_1", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_2", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_3", 410, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#open_shop", 410, {
		["Position"] = UDim2.new(0.5, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#open_bag", 410, {
		["Position"] = UDim2.new(0.5, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_hug", 410, {
		["Position"] = UDim2.new(0.5, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_dance", 410, {
		["Position"] = UDim2.new(0.5, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_pet", 410, {
		["Position"] = UDim2.new(0.5, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#win_shop", 410, {
		["Position"] = UDim2.new(0.5, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_10", 410, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#close_shop", 410, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_12", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_13", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop0", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_15", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_16", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop1", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_18", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_19", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop2", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_21", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_22", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop3", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#win_bag", 410, {
		["Position"] = UDim2.new(0.5, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_25", 410, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#close_bag", 410, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_27", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_28", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag0", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_30", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_31", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag1", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_33", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_34", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag2", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_36", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_37", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag3", 410, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toast", 410, {
		["Position"] = UDim2.new(0.5, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_1", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_2", 400, {
		["TextColor3"] = Color3.fromHex("7a3b00"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_3", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#open_shop", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 32,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#open_bag", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 32,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#act_hug", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 44,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#act_dance", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 32,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#act_pet", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 32,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_10", 400, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 26,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#close_shop", 400, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_12", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 52,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_13", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop0", 400, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_15", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 52,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_16", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop1", 400, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_18", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 52,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_19", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop2", 400, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_21", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 52,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_22", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop3", 400, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_25", 400, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 26,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#close_bag", 400, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_27", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 52,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_28", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag0", 400, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_30", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 52,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_31", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag1", 400, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_33", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 52,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_34", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag2", 400, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_36", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 52,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_37", 400, {
		["TextColor3"] = Color3.fromHex("8a2f63"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag3", 400, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#toast", 400, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})

	local node1 = Runtime.managed(Instance.new("TextLabel"))
	node1.Name = "text_1"
	node1.Text = "💖💖💖💖🤍"
	CollectionService:AddTag(node1, "LumlBase")
	CollectionService:AddTag(node1, "e1")
	local corner_node1 = Runtime.managed(Instance.new("UICorner"))
	corner_node1.CornerRadius = UDim.new(0, 0)
	corner_node1.Parent = node1
	node1.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node1,
		update = function(parentSize)
			node1.Size = UDim2.new(210 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = corner_node1,
		update = function(parentSize)
			corner_node1.CornerRadius = UDim.new(0, 21)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node1,
		update = function(parentSize)
			node1.Position = UDim2.new(16 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node2 = Runtime.managed(Instance.new("TextLabel"))
	node2.Name = "text_2"
	node2.Text = "⭐ Level 12"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "e2")
	local corner_node2 = Runtime.managed(Instance.new("UICorner"))
	corner_node2.CornerRadius = UDim.new(0, 0)
	corner_node2.Parent = node2
	node2.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node2,
		update = function(parentSize)
			node2.Size = UDim2.new(130 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node2,
		target = corner_node2,
		update = function(parentSize)
			corner_node2.CornerRadius = UDim.new(0, 17)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node2,
		update = function(parentSize)
			node2.Position = UDim2.new(16 / parentSize.X, 0, 120 / parentSize.Y, 0)
		end,
	})

	local node3 = Runtime.managed(Instance.new("TextLabel"))
	node3.Name = "text_3"
	node3.Text = "🍬 8,450"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "e3")
	local corner_node3 = Runtime.managed(Instance.new("UICorner"))
	corner_node3.CornerRadius = UDim.new(0, 0)
	corner_node3.Parent = node3
	node3.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node3,
		update = function(parentSize)
			node3.Size = UDim2.new(150 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node3,
		target = corner_node3,
		update = function(parentSize)
			corner_node3.CornerRadius = UDim.new(0, 21)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node3,
		update = function(parentSize)
			node3.Position = UDim2.new(1 + -166 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("TextButton"))
	node4.Name = "open_shop"
	node4.Text = "🛍️"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "e4")
	local corner_node4 = Runtime.managed(Instance.new("UICorner"))
	corner_node4.CornerRadius = UDim.new(0, 0)
	corner_node4.Parent = node4
	node4.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node4,
		update = function(parentSize)
			node4.Size = UDim2.new(70 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node4,
		target = corner_node4,
		update = function(parentSize)
			corner_node4.CornerRadius = UDim.new(0, 35)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node4,
		update = function(parentSize)
			node4.Position = UDim2.new(0.5 + -214 / parentSize.X, 0, 1 + -86 / parentSize.Y, 0)
		end,
	})

	local node5 = Runtime.managed(Instance.new("TextButton"))
	node5.Name = "open_bag"
	node5.Text = "🎒"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "e5")
	local corner_node5 = Runtime.managed(Instance.new("UICorner"))
	corner_node5.CornerRadius = UDim.new(0, 0)
	corner_node5.Parent = node5
	node5.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node5,
		update = function(parentSize)
			node5.Size = UDim2.new(70 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node5,
		target = corner_node5,
		update = function(parentSize)
			corner_node5.CornerRadius = UDim.new(0, 35)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node5,
		update = function(parentSize)
			node5.Position = UDim2.new(0.5 + -132 / parentSize.X, 0, 1 + -86 / parentSize.Y, 0)
		end,
	})

	local node6 = Runtime.managed(Instance.new("TextButton"))
	node6.Name = "act_hug"
	node6.Text = "🧸"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "e6")
	local corner_node6 = Runtime.managed(Instance.new("UICorner"))
	corner_node6.CornerRadius = UDim.new(0, 0)
	corner_node6.Parent = node6
	node6.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node6,
		update = function(parentSize)
			node6.Size = UDim2.new(96 / parentSize.X, 0, 96 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node6,
		target = corner_node6,
		update = function(parentSize)
			corner_node6.CornerRadius = UDim.new(0, 48)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node6,
		update = function(parentSize)
			node6.Position = UDim2.new(0.5 + -48 / parentSize.X, 0, 1 + -112 / parentSize.Y, 0)
		end,
	})

	local node7 = Runtime.managed(Instance.new("TextButton"))
	node7.Name = "act_dance"
	node7.Text = "🎵"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "e7")
	local corner_node7 = Runtime.managed(Instance.new("UICorner"))
	corner_node7.CornerRadius = UDim.new(0, 0)
	corner_node7.Parent = node7
	node7.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node7,
		update = function(parentSize)
			node7.Size = UDim2.new(70 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node7,
		target = corner_node7,
		update = function(parentSize)
			corner_node7.CornerRadius = UDim.new(0, 35)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node7,
		update = function(parentSize)
			node7.Position = UDim2.new(0.5 + 60 / parentSize.X, 0, 1 + -86 / parentSize.Y, 0)
		end,
	})

	local node8 = Runtime.managed(Instance.new("TextButton"))
	node8.Name = "act_pet"
	node8.Text = "🐰"
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "e8")
	local corner_node8 = Runtime.managed(Instance.new("UICorner"))
	corner_node8.CornerRadius = UDim.new(0, 0)
	corner_node8.Parent = node8
	node8.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node8,
		update = function(parentSize)
			node8.Size = UDim2.new(70 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node8,
		target = corner_node8,
		update = function(parentSize)
			corner_node8.CornerRadius = UDim.new(0, 35)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node8,
		update = function(parentSize)
			node8.Position = UDim2.new(0.5 + 142 / parentSize.X, 0, 1 + -86 / parentSize.Y, 0)
		end,
	})

	local node9 = Runtime.managed(Instance.new("Frame"))
	node9.Name = "win_shop"
	node9.Visible = false
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "e23")
	local corner_node9 = Runtime.managed(Instance.new("UICorner"))
	corner_node9.CornerRadius = UDim.new(0, 0)
	corner_node9.Parent = node9
	node9.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node9,
		update = function(parentSize)
			node9.Size = UDim2.new(600 / parentSize.X, 0, 248 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = corner_node9,
		update = function(parentSize)
			corner_node9.CornerRadius = UDim.new(0, 36)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node9,
		update = function(parentSize)
			node9.Position = UDim2.new(0.5 + -300 / parentSize.X, 0, 94 / parentSize.Y, 0)
		end,
	})

	local node10 = Runtime.managed(Instance.new("TextLabel"))
	node10.Name = "text_10"
	node10.Text = "Sweet Shop"
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "e9")
	local corner_node10 = Runtime.managed(Instance.new("UICorner"))
	corner_node10.CornerRadius = UDim.new(0, 0)
	corner_node10.Parent = node10
	node10.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node10,
		update = function(parentSize)
			node10.Size = UDim2.new(250 / parentSize.X, 0, 50 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node10,
		target = corner_node10,
		update = function(parentSize)
			corner_node10.CornerRadius = UDim.new(0, 25)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node10,
		update = function(parentSize)
			node10.Position = UDim2.new(24 / parentSize.X, 0, 1 + -22 / parentSize.Y, 0)
		end,
	})

	local node11 = Runtime.managed(Instance.new("TextButton"))
	node11.Name = "close_shop"
	node11.Text = "✕"
	CollectionService:AddTag(node11, "LumlBase")
	CollectionService:AddTag(node11, "e10")
	local corner_node11 = Runtime.managed(Instance.new("UICorner"))
	corner_node11.CornerRadius = UDim.new(0, 0)
	corner_node11.Parent = node11
	node11.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node11,
		update = function(parentSize)
			node11.Size = UDim2.new(44 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node11,
		target = corner_node11,
		update = function(parentSize)
			corner_node11.CornerRadius = UDim.new(0, 22)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node11,
		update = function(parentSize)
			node11.Position = UDim2.new(1 + -54 / parentSize.X, 0, 1 + -18 / parentSize.Y, 0)
		end,
	})

	local node12 = Runtime.managed(Instance.new("TextLabel"))
	node12.Name = "text_12"
	node12.Text = "🎀"
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "e11")
	local corner_node12 = Runtime.managed(Instance.new("UICorner"))
	corner_node12.CornerRadius = UDim.new(0, 0)
	corner_node12.Parent = node12
	node12.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = corner_node12,
		update = function(parentSize)
			corner_node12.CornerRadius = UDim.new(0, 50)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node12,
		update = function(parentSize)
			node12.Position = UDim2.new(36 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})

	local node13 = Runtime.managed(Instance.new("TextLabel"))
	node13.Name = "text_13"
	node13.Text = "Bow"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "e12")
	local corner_node13 = Runtime.managed(Instance.new("UICorner"))
	corner_node13.CornerRadius = UDim.new(0, 0)
	corner_node13.Parent = node13
	node13.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node13,
		update = function(parentSize)
			node13.Size = UDim2.new(128 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node13,
		update = function(parentSize)
			node13.Position = UDim2.new(22 / parentSize.X, 0, 154 / parentSize.Y, 0)
		end,
	})

	local node14 = Runtime.managed(Instance.new("TextButton"))
	node14.Name = "act_shop0"
	node14.Text = "Get"
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "e13")
	local corner_node14 = Runtime.managed(Instance.new("UICorner"))
	corner_node14.CornerRadius = UDim.new(0, 0)
	corner_node14.Parent = node14
	node14.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node14,
		update = function(parentSize)
			node14.Size = UDim2.new(108 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node14,
		target = corner_node14,
		update = function(parentSize)
			corner_node14.CornerRadius = UDim.new(0, 20)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node14,
		update = function(parentSize)
			node14.Position = UDim2.new(32 / parentSize.X, 0, 188 / parentSize.Y, 0)
		end,
	})

	local node15 = Runtime.managed(Instance.new("TextLabel"))
	node15.Name = "text_15"
	node15.Text = "👑"
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "e14")
	local corner_node15 = Runtime.managed(Instance.new("UICorner"))
	corner_node15.CornerRadius = UDim.new(0, 0)
	corner_node15.Parent = node15
	node15.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node15,
		update = function(parentSize)
			node15.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node15,
		target = corner_node15,
		update = function(parentSize)
			corner_node15.CornerRadius = UDim.new(0, 50)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node15,
		update = function(parentSize)
			node15.Position = UDim2.new(180 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})

	local node16 = Runtime.managed(Instance.new("TextLabel"))
	node16.Name = "text_16"
	node16.Text = "Tiara"
	CollectionService:AddTag(node16, "LumlBase")
	CollectionService:AddTag(node16, "e15")
	local corner_node16 = Runtime.managed(Instance.new("UICorner"))
	corner_node16.CornerRadius = UDim.new(0, 0)
	corner_node16.Parent = node16
	node16.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node16,
		update = function(parentSize)
			node16.Size = UDim2.new(128 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node16,
		update = function(parentSize)
			node16.Position = UDim2.new(166 / parentSize.X, 0, 154 / parentSize.Y, 0)
		end,
	})

	local node17 = Runtime.managed(Instance.new("TextButton"))
	node17.Name = "act_shop1"
	node17.Text = "Get"
	CollectionService:AddTag(node17, "LumlBase")
	CollectionService:AddTag(node17, "e16")
	local corner_node17 = Runtime.managed(Instance.new("UICorner"))
	corner_node17.CornerRadius = UDim.new(0, 0)
	corner_node17.Parent = node17
	node17.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node17,
		update = function(parentSize)
			node17.Size = UDim2.new(108 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node17,
		target = corner_node17,
		update = function(parentSize)
			corner_node17.CornerRadius = UDim.new(0, 20)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node17,
		update = function(parentSize)
			node17.Position = UDim2.new(176 / parentSize.X, 0, 188 / parentSize.Y, 0)
		end,
	})

	local node18 = Runtime.managed(Instance.new("TextLabel"))
	node18.Name = "text_18"
	node18.Text = "🦋"
	CollectionService:AddTag(node18, "LumlBase")
	CollectionService:AddTag(node18, "e17")
	local corner_node18 = Runtime.managed(Instance.new("UICorner"))
	corner_node18.CornerRadius = UDim.new(0, 0)
	corner_node18.Parent = node18
	node18.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node18,
		update = function(parentSize)
			node18.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = corner_node18,
		update = function(parentSize)
			corner_node18.CornerRadius = UDim.new(0, 50)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node18,
		update = function(parentSize)
			node18.Position = UDim2.new(324 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})

	local node19 = Runtime.managed(Instance.new("TextLabel"))
	node19.Name = "text_19"
	node19.Text = "Wings"
	CollectionService:AddTag(node19, "LumlBase")
	CollectionService:AddTag(node19, "e18")
	local corner_node19 = Runtime.managed(Instance.new("UICorner"))
	corner_node19.CornerRadius = UDim.new(0, 0)
	corner_node19.Parent = node19
	node19.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node19,
		update = function(parentSize)
			node19.Size = UDim2.new(128 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node19,
		update = function(parentSize)
			node19.Position = UDim2.new(310 / parentSize.X, 0, 154 / parentSize.Y, 0)
		end,
	})

	local node20 = Runtime.managed(Instance.new("TextButton"))
	node20.Name = "act_shop2"
	node20.Text = "Get"
	CollectionService:AddTag(node20, "LumlBase")
	CollectionService:AddTag(node20, "e19")
	local corner_node20 = Runtime.managed(Instance.new("UICorner"))
	corner_node20.CornerRadius = UDim.new(0, 0)
	corner_node20.Parent = node20
	node20.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node20,
		update = function(parentSize)
			node20.Size = UDim2.new(108 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node20,
		target = corner_node20,
		update = function(parentSize)
			corner_node20.CornerRadius = UDim.new(0, 20)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node20,
		update = function(parentSize)
			node20.Position = UDim2.new(320 / parentSize.X, 0, 188 / parentSize.Y, 0)
		end,
	})

	local node21 = Runtime.managed(Instance.new("TextLabel"))
	node21.Name = "text_21"
	node21.Text = "🍭"
	CollectionService:AddTag(node21, "LumlBase")
	CollectionService:AddTag(node21, "e20")
	local corner_node21 = Runtime.managed(Instance.new("UICorner"))
	corner_node21.CornerRadius = UDim.new(0, 0)
	corner_node21.Parent = node21
	node21.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node21,
		update = function(parentSize)
			node21.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node21,
		target = corner_node21,
		update = function(parentSize)
			corner_node21.CornerRadius = UDim.new(0, 50)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node21,
		update = function(parentSize)
			node21.Position = UDim2.new(468 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})

	local node22 = Runtime.managed(Instance.new("TextLabel"))
	node22.Name = "text_22"
	node22.Text = "Lolly"
	CollectionService:AddTag(node22, "LumlBase")
	CollectionService:AddTag(node22, "e21")
	local corner_node22 = Runtime.managed(Instance.new("UICorner"))
	corner_node22.CornerRadius = UDim.new(0, 0)
	corner_node22.Parent = node22
	node22.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node22,
		update = function(parentSize)
			node22.Size = UDim2.new(128 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node22,
		update = function(parentSize)
			node22.Position = UDim2.new(454 / parentSize.X, 0, 154 / parentSize.Y, 0)
		end,
	})

	local node23 = Runtime.managed(Instance.new("TextButton"))
	node23.Name = "act_shop3"
	node23.Text = "Get"
	CollectionService:AddTag(node23, "LumlBase")
	CollectionService:AddTag(node23, "e22")
	local corner_node23 = Runtime.managed(Instance.new("UICorner"))
	corner_node23.CornerRadius = UDim.new(0, 0)
	corner_node23.Parent = node23
	node23.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node23,
		update = function(parentSize)
			node23.Size = UDim2.new(108 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node23,
		target = corner_node23,
		update = function(parentSize)
			corner_node23.CornerRadius = UDim.new(0, 20)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node23,
		update = function(parentSize)
			node23.Position = UDim2.new(464 / parentSize.X, 0, 188 / parentSize.Y, 0)
		end,
	})

	local node24 = Runtime.managed(Instance.new("Frame"))
	node24.Name = "win_bag"
	node24.Visible = false
	CollectionService:AddTag(node24, "LumlBase")
	CollectionService:AddTag(node24, "e38")
	local corner_node24 = Runtime.managed(Instance.new("UICorner"))
	corner_node24.CornerRadius = UDim.new(0, 0)
	corner_node24.Parent = node24
	node24.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node24,
		update = function(parentSize)
			node24.Size = UDim2.new(600 / parentSize.X, 0, 248 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = corner_node24,
		update = function(parentSize)
			corner_node24.CornerRadius = UDim.new(0, 36)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node24,
		update = function(parentSize)
			node24.Position = UDim2.new(0.5 + -300 / parentSize.X, 0, 94 / parentSize.Y, 0)
		end,
	})

	local node25 = Runtime.managed(Instance.new("TextLabel"))
	node25.Name = "text_25"
	node25.Text = "My Goodies"
	CollectionService:AddTag(node25, "LumlBase")
	CollectionService:AddTag(node25, "e24")
	local corner_node25 = Runtime.managed(Instance.new("UICorner"))
	corner_node25.CornerRadius = UDim.new(0, 0)
	corner_node25.Parent = node25
	node25.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node25,
		update = function(parentSize)
			node25.Size = UDim2.new(250 / parentSize.X, 0, 50 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = corner_node25,
		update = function(parentSize)
			corner_node25.CornerRadius = UDim.new(0, 25)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node25,
		update = function(parentSize)
			node25.Position = UDim2.new(24 / parentSize.X, 0, 1 + -22 / parentSize.Y, 0)
		end,
	})

	local node26 = Runtime.managed(Instance.new("TextButton"))
	node26.Name = "close_bag"
	node26.Text = "✕"
	CollectionService:AddTag(node26, "LumlBase")
	CollectionService:AddTag(node26, "e25")
	local corner_node26 = Runtime.managed(Instance.new("UICorner"))
	corner_node26.CornerRadius = UDim.new(0, 0)
	corner_node26.Parent = node26
	node26.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node26,
		update = function(parentSize)
			node26.Size = UDim2.new(44 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node26,
		target = corner_node26,
		update = function(parentSize)
			corner_node26.CornerRadius = UDim.new(0, 22)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node26,
		update = function(parentSize)
			node26.Position = UDim2.new(1 + -54 / parentSize.X, 0, 1 + -18 / parentSize.Y, 0)
		end,
	})

	local node27 = Runtime.managed(Instance.new("TextLabel"))
	node27.Name = "text_27"
	node27.Text = "🍓"
	CollectionService:AddTag(node27, "LumlBase")
	CollectionService:AddTag(node27, "e26")
	local corner_node27 = Runtime.managed(Instance.new("UICorner"))
	corner_node27.CornerRadius = UDim.new(0, 0)
	corner_node27.Parent = node27
	node27.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node27,
		update = function(parentSize)
			node27.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node27,
		target = corner_node27,
		update = function(parentSize)
			corner_node27.CornerRadius = UDim.new(0, 50)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node27,
		update = function(parentSize)
			node27.Position = UDim2.new(36 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})

	local node28 = Runtime.managed(Instance.new("TextLabel"))
	node28.Name = "text_28"
	node28.Text = "x12"
	CollectionService:AddTag(node28, "LumlBase")
	CollectionService:AddTag(node28, "e27")
	local corner_node28 = Runtime.managed(Instance.new("UICorner"))
	corner_node28.CornerRadius = UDim.new(0, 0)
	corner_node28.Parent = node28
	node28.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node28,
		update = function(parentSize)
			node28.Size = UDim2.new(128 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node28,
		update = function(parentSize)
			node28.Position = UDim2.new(22 / parentSize.X, 0, 154 / parentSize.Y, 0)
		end,
	})

	local node29 = Runtime.managed(Instance.new("TextButton"))
	node29.Name = "act_bag0"
	node29.Text = "Use"
	CollectionService:AddTag(node29, "LumlBase")
	CollectionService:AddTag(node29, "e28")
	local corner_node29 = Runtime.managed(Instance.new("UICorner"))
	corner_node29.CornerRadius = UDim.new(0, 0)
	corner_node29.Parent = node29
	node29.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node29,
		update = function(parentSize)
			node29.Size = UDim2.new(108 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node29,
		target = corner_node29,
		update = function(parentSize)
			corner_node29.CornerRadius = UDim.new(0, 20)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node29,
		update = function(parentSize)
			node29.Position = UDim2.new(32 / parentSize.X, 0, 188 / parentSize.Y, 0)
		end,
	})

	local node30 = Runtime.managed(Instance.new("TextLabel"))
	node30.Name = "text_30"
	node30.Text = "🧁"
	CollectionService:AddTag(node30, "LumlBase")
	CollectionService:AddTag(node30, "e29")
	local corner_node30 = Runtime.managed(Instance.new("UICorner"))
	corner_node30.CornerRadius = UDim.new(0, 0)
	corner_node30.Parent = node30
	node30.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node30,
		update = function(parentSize)
			node30.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node30,
		target = corner_node30,
		update = function(parentSize)
			corner_node30.CornerRadius = UDim.new(0, 50)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node30,
		update = function(parentSize)
			node30.Position = UDim2.new(180 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})

	local node31 = Runtime.managed(Instance.new("TextLabel"))
	node31.Name = "text_31"
	node31.Text = "x4"
	CollectionService:AddTag(node31, "LumlBase")
	CollectionService:AddTag(node31, "e30")
	local corner_node31 = Runtime.managed(Instance.new("UICorner"))
	corner_node31.CornerRadius = UDim.new(0, 0)
	corner_node31.Parent = node31
	node31.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node31,
		update = function(parentSize)
			node31.Size = UDim2.new(128 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node31,
		update = function(parentSize)
			node31.Position = UDim2.new(166 / parentSize.X, 0, 154 / parentSize.Y, 0)
		end,
	})

	local node32 = Runtime.managed(Instance.new("TextButton"))
	node32.Name = "act_bag1"
	node32.Text = "Use"
	CollectionService:AddTag(node32, "LumlBase")
	CollectionService:AddTag(node32, "e31")
	local corner_node32 = Runtime.managed(Instance.new("UICorner"))
	corner_node32.CornerRadius = UDim.new(0, 0)
	corner_node32.Parent = node32
	node32.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node32,
		update = function(parentSize)
			node32.Size = UDim2.new(108 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node32,
		target = corner_node32,
		update = function(parentSize)
			corner_node32.CornerRadius = UDim.new(0, 20)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node32,
		update = function(parentSize)
			node32.Position = UDim2.new(176 / parentSize.X, 0, 188 / parentSize.Y, 0)
		end,
	})

	local node33 = Runtime.managed(Instance.new("TextLabel"))
	node33.Name = "text_33"
	node33.Text = "🎈"
	CollectionService:AddTag(node33, "LumlBase")
	CollectionService:AddTag(node33, "e32")
	local corner_node33 = Runtime.managed(Instance.new("UICorner"))
	corner_node33.CornerRadius = UDim.new(0, 0)
	corner_node33.Parent = node33
	node33.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node33,
		update = function(parentSize)
			node33.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node33,
		target = corner_node33,
		update = function(parentSize)
			corner_node33.CornerRadius = UDim.new(0, 50)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node33,
		update = function(parentSize)
			node33.Position = UDim2.new(324 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})

	local node34 = Runtime.managed(Instance.new("TextLabel"))
	node34.Name = "text_34"
	node34.Text = "x2"
	CollectionService:AddTag(node34, "LumlBase")
	CollectionService:AddTag(node34, "e33")
	local corner_node34 = Runtime.managed(Instance.new("UICorner"))
	corner_node34.CornerRadius = UDim.new(0, 0)
	corner_node34.Parent = node34
	node34.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node34,
		update = function(parentSize)
			node34.Size = UDim2.new(128 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node34,
		update = function(parentSize)
			node34.Position = UDim2.new(310 / parentSize.X, 0, 154 / parentSize.Y, 0)
		end,
	})

	local node35 = Runtime.managed(Instance.new("TextButton"))
	node35.Name = "act_bag2"
	node35.Text = "Use"
	CollectionService:AddTag(node35, "LumlBase")
	CollectionService:AddTag(node35, "e34")
	local corner_node35 = Runtime.managed(Instance.new("UICorner"))
	corner_node35.CornerRadius = UDim.new(0, 0)
	corner_node35.Parent = node35
	node35.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node35,
		update = function(parentSize)
			node35.Size = UDim2.new(108 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node35,
		target = corner_node35,
		update = function(parentSize)
			corner_node35.CornerRadius = UDim.new(0, 20)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node35,
		update = function(parentSize)
			node35.Position = UDim2.new(320 / parentSize.X, 0, 188 / parentSize.Y, 0)
		end,
	})

	local node36 = Runtime.managed(Instance.new("TextLabel"))
	node36.Name = "text_36"
	node36.Text = "🌷"
	CollectionService:AddTag(node36, "LumlBase")
	CollectionService:AddTag(node36, "e35")
	local corner_node36 = Runtime.managed(Instance.new("UICorner"))
	corner_node36.CornerRadius = UDim.new(0, 0)
	corner_node36.Parent = node36
	node36.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node36,
		update = function(parentSize)
			node36.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node36,
		target = corner_node36,
		update = function(parentSize)
			corner_node36.CornerRadius = UDim.new(0, 50)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node36,
		update = function(parentSize)
			node36.Position = UDim2.new(468 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})

	local node37 = Runtime.managed(Instance.new("TextLabel"))
	node37.Name = "text_37"
	node37.Text = "x9"
	CollectionService:AddTag(node37, "LumlBase")
	CollectionService:AddTag(node37, "e36")
	local corner_node37 = Runtime.managed(Instance.new("UICorner"))
	corner_node37.CornerRadius = UDim.new(0, 0)
	corner_node37.Parent = node37
	node37.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node37,
		update = function(parentSize)
			node37.Size = UDim2.new(128 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node37,
		update = function(parentSize)
			node37.Position = UDim2.new(454 / parentSize.X, 0, 154 / parentSize.Y, 0)
		end,
	})

	local node38 = Runtime.managed(Instance.new("TextButton"))
	node38.Name = "act_bag3"
	node38.Text = "Use"
	CollectionService:AddTag(node38, "LumlBase")
	CollectionService:AddTag(node38, "e37")
	local corner_node38 = Runtime.managed(Instance.new("UICorner"))
	corner_node38.CornerRadius = UDim.new(0, 0)
	corner_node38.Parent = node38
	node38.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node38,
		update = function(parentSize)
			node38.Size = UDim2.new(108 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node38,
		target = corner_node38,
		update = function(parentSize)
			corner_node38.CornerRadius = UDim.new(0, 20)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node38,
		update = function(parentSize)
			node38.Position = UDim2.new(464 / parentSize.X, 0, 188 / parentSize.Y, 0)
		end,
	})

	local node39 = Runtime.managed(Instance.new("TextLabel"))
	node39.Name = "toast"
	node39.Visible = false
	node39.Text = "Done!"
	CollectionService:AddTag(node39, "LumlBase")
	CollectionService:AddTag(node39, "e39")
	local corner_node39 = Runtime.managed(Instance.new("UICorner"))
	corner_node39.CornerRadius = UDim.new(0, 0)
	corner_node39.Parent = node39
	node39.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node39,
		update = function(parentSize)
			node39.Size = UDim2.new(300 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = corner_node39,
		update = function(parentSize)
			corner_node39.CornerRadius = UDim.new(0, 20)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node39,
		update = function(parentSize)
			node39.Position = UDim2.new(0.5 + -150 / parentSize.X, 0, 350 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["open_shop"] = node4,
		["open_bag"] = node5,
		["act_hug"] = node6,
		["act_dance"] = node7,
		["act_pet"] = node8,
		["win_shop"] = node9,
		["close_shop"] = node11,
		["act_shop0"] = node14,
		["act_shop1"] = node17,
		["act_shop2"] = node20,
		["act_shop3"] = node23,
		["win_bag"] = node24,
		["close_bag"] = node26,
		["act_bag0"] = node29,
		["act_bag1"] = node32,
		["act_bag2"] = node35,
		["act_bag3"] = node38,
		["toast"] = node39,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return Candy