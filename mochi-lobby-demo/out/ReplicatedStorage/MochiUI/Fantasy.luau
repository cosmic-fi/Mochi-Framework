local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Fantasy = {}

function Fantasy.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Fantasy"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "FantasyStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "FantasyStyleLink"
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
		["BackgroundColor3"] = Color3.fromHex("1c0f07"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e1::UICorner", 10, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e1::UIStroke", 10, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e2", 20, {
		["BackgroundColor3"] = Color3.fromHex("b3261e"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e2::UICorner", 20, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e3", 30, {
		["BackgroundColor3"] = Color3.fromHex("1c0f07"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e3::UICorner", 30, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e3::UIStroke", 30, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e4", 40, {
		["BackgroundColor3"] = Color3.fromHex("2458a8"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e4::UICorner", 40, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e5", 50, {
		["BackgroundColor3"] = Color3.fromHex("4a2a14"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e5::UICorner", 50, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e5::UIStroke", 50, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 5,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e6", 60, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e6::UICorner", 60, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e7", 70, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e7::UICorner", 70, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e8", 80, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e8::UICorner", 80, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e9", 90, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e9::UICorner", 90, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e10", 100, {
		["BackgroundColor3"] = Color3.fromHex("f0d9a4"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e10::UICorner", 100, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e10::UIStroke", 100, {
		["Color"] = Color3.fromHex("8a5a24"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e11", 110, {
		["BackgroundColor3"] = Color3.fromHex("4a2a14"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e11::UICorner", 110, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e11::UIStroke", 110, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e12", 120, {
		["BackgroundColor3"] = Color3.fromHex("2a170b"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e12::UICorner", 120, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e12::UIStroke", 120, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e13", 130, {
		["BackgroundColor3"] = Color3.fromHex("2a170b"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e13::UICorner", 130, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e13::UIStroke", 130, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e14", 140, {
		["BackgroundColor3"] = Color3.fromHex("2a170b"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e14::UICorner", 140, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e14::UIStroke", 140, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e15", 150, {
		["BackgroundColor3"] = Color3.fromHex("2a170b"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e15::UICorner", 150, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e15::UIStroke", 150, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e16", 160, {
		["BackgroundColor3"] = Color3.fromHex("2a170b"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e16::UICorner", 160, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e16::UIStroke", 160, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e17", 170, {
		["BackgroundColor3"] = Color3.fromHex("2a170b"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e17::UICorner", 170, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e17::UIStroke", 170, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e18", 180, {
		["BackgroundColor3"] = Color3.fromHex("2a170b"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e18::UICorner", 180, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e18::UIStroke", 180, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e19", 190, {
		["BackgroundColor3"] = Color3.fromHex("2a170b"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e19::UICorner", 190, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e19::UIStroke", 190, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e20", 200, {
		["BackgroundColor3"] = Color3.fromHex("1c0f07"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e20::UICorner", 200, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e21", 210, {
		["BackgroundColor3"] = Color3.fromHex("8e4ad1"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e21::UICorner", 210, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e22", 220, {
		["BackgroundColor3"] = Color3.fromHex("4a2a14"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e22::UICorner", 220, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e22::UIStroke", 220, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e23", 230, {
		["BackgroundColor3"] = Color3.fromHex("4a2a14"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e23::UICorner", 230, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e23::UIStroke", 230, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e24", 240, {
		["BackgroundColor3"] = Color3.fromHex("4a2a14"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e24::UICorner", 240, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e24::UIStroke", 240, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e25", 250, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e25::UICorner", 250, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e26", 260, {
		["BackgroundColor3"] = Color3.fromHex("8a5a24"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e26::UICorner", 260, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e27", 270, {
		["BackgroundColor3"] = Color3.fromHex("7a1f12"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e27::UICorner", 270, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e27::UIStroke", 270, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e28", 280, {
		["BackgroundColor3"] = Color3.fromHex("e3c384"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e28::UICorner", 280, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e28::UIStroke", 280, {
		["Color"] = Color3.fromHex("8a5a24"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e29", 290, {
		["BackgroundColor3"] = Color3.fromHex("e3c384"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e29::UICorner", 290, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e29::UIStroke", 290, {
		["Color"] = Color3.fromHex("8a5a24"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e30", 300, {
		["BackgroundColor3"] = Color3.fromHex("e3c384"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e30::UICorner", 300, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e30::UIStroke", 300, {
		["Color"] = Color3.fromHex("8a5a24"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e31", 310, {
		["BackgroundColor3"] = Color3.fromHex("e3c384"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e31::UICorner", 310, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e31::UIStroke", 310, {
		["Color"] = Color3.fromHex("8a5a24"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e32", 320, {
		["BackgroundColor3"] = Color3.fromHex("e3c384"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e32::UICorner", 320, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e32::UIStroke", 320, {
		["Color"] = Color3.fromHex("8a5a24"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e33", 330, {
		["BackgroundColor3"] = Color3.fromHex("e3c384"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e33::UICorner", 330, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e33::UIStroke", 330, {
		["Color"] = Color3.fromHex("8a5a24"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e34", 340, {
		["BackgroundColor3"] = Color3.fromHex("e3c384"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e34::UICorner", 340, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e34::UIStroke", 340, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e35", 350, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e35::UICorner", 350, {
		["CornerRadius"] = UDim.new(0, 0),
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
		["BackgroundColor3"] = Color3.fromHex("2f6b3a"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e37::UICorner", 370, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e37::UIStroke", 370, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e38", 380, {
		["BackgroundColor3"] = Color3.fromHex("f6e3b4"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e38::UICorner", 380, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e38::UIStroke", 380, {
		["Color"] = Color3.fromHex("4a2a14"),
		["Transparency"] = 0,
		["Thickness"] = 10,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e39", 390, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e39::UICorner", 390, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e40", 400, {
		["BackgroundColor3"] = Color3.fromHex("8a5a24"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e40::UICorner", 400, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e41", 410, {
		["BackgroundColor3"] = Color3.fromHex("7a1f12"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e41::UICorner", 410, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e41::UIStroke", 410, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e42", 420, {
		["BackgroundColor3"] = Color3.fromHex("e3c384"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e42::UICorner", 420, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e42::UIStroke", 420, {
		["Color"] = Color3.fromHex("8a5a24"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e43", 430, {
		["BackgroundColor3"] = Color3.fromHex("e3c384"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e43::UICorner", 430, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e43::UIStroke", 430, {
		["Color"] = Color3.fromHex("8a5a24"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e44", 440, {
		["BackgroundColor3"] = Color3.fromHex("e3c384"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e44::UICorner", 440, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e44::UIStroke", 440, {
		["Color"] = Color3.fromHex("8a5a24"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e45", 450, {
		["BackgroundColor3"] = Color3.fromHex("e3c384"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e45::UICorner", 450, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e45::UIStroke", 450, {
		["Color"] = Color3.fromHex("8a5a24"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e46", 460, {
		["BackgroundColor3"] = Color3.fromHex("e3c384"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e46::UICorner", 460, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e46::UIStroke", 460, {
		["Color"] = Color3.fromHex("8a5a24"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e47", 470, {
		["BackgroundColor3"] = Color3.fromHex("e3c384"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e47::UICorner", 470, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e47::UIStroke", 470, {
		["Color"] = Color3.fromHex("8a5a24"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e48", 480, {
		["BackgroundColor3"] = Color3.fromHex("e3c384"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e48::UICorner", 480, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e48::UIStroke", 480, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e49", 490, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e49::UICorner", 490, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e50", 500, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e50::UICorner", 500, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e51", 510, {
		["BackgroundColor3"] = Color3.fromHex("2f6b3a"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e51::UICorner", 510, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e51::UIStroke", 510, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e52", 520, {
		["BackgroundColor3"] = Color3.fromHex("f6e3b4"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e52::UICorner", 520, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e52::UIStroke", 520, {
		["Color"] = Color3.fromHex("4a2a14"),
		["Transparency"] = 0,
		["Thickness"] = 10,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e53", 530, {
		["BackgroundColor3"] = Color3.fromHex("4a2a14"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e53::UICorner", 530, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e53::UIStroke", 530, {
		["Color"] = Color3.fromHex("d9a93f"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, "#frame_1", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_2", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_3", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_4", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_5", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_6", 550, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_7", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_8", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_9", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_10", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_11", 550, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_12", 550, {
		["Position"] = UDim2.new(0.5, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_s0", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_s1", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_s2", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_s3", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_s4", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_s5", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_s6", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_s7", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_21", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_22", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#open_bag", 550, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#open_shop", 550, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#win_shop", 550, {
		["Position"] = UDim2.new(0.5, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_26", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_27", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#close_shop", 550, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_29", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_30", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_31", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_32", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_33", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_34", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_35", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_36", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_37", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#win_bag", 550, {
		["Position"] = UDim2.new(0.5, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_40", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_41", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#close_bag", 550, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_43", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_44", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_45", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_46", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_47", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_48", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_49", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_50", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_51", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag", 550, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toast", 550, {
		["Position"] = UDim2.new(0.5, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_2", 540, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_4", 540, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_5", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 40,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_7", 540, {
		["TextColor3"] = Color3.fromHex("7a1f12"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_8", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_9", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_10", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_11", 540, {
		["TextColor3"] = Color3.fromHex("ffd75e"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#act_s0", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 26,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#act_s1", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 26,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#act_s2", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 26,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#act_s3", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 26,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#act_s4", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 26,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#act_s5", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 26,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#act_s6", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 26,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#act_s7", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 26,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#open_bag", 540, {
		["TextColor3"] = Color3.fromHex("ffd75e"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#open_shop", 540, {
		["TextColor3"] = Color3.fromHex("ffd75e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_26", 540, {
		["TextColor3"] = Color3.fromHex("7a1f12"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#close_shop", 540, {
		["TextColor3"] = Color3.fromHex("ffd75e"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_29", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 38,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_30", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 38,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_31", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 38,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_32", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 38,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_33", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 38,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_34", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 38,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_35", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 48,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_36", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 24,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_37", 540, {
		["TextColor3"] = Color3.fromHex("6b4a22"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop", 540, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_40", 540, {
		["TextColor3"] = Color3.fromHex("7a1f12"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#close_bag", 540, {
		["TextColor3"] = Color3.fromHex("ffd75e"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_43", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 38,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_44", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 38,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_45", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 38,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_46", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 38,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_47", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 38,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_48", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 38,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_49", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 48,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_50", 540, {
		["TextColor3"] = Color3.fromHex("3b2410"),
		["TextTransparency"] = 0,
		["TextSize"] = 24,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_51", 540, {
		["TextColor3"] = Color3.fromHex("6b4a22"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag", 540, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#toast", 540, {
		["TextColor3"] = Color3.fromHex("ffd75e"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "frame_1"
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
			node1.Size = UDim2.new(200 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node1,
		update = function(parentSize)
			node1.Position = UDim2.new(82 / parentSize.X, 0, 74 / parentSize.Y, 0)
		end,
	})

	local node2 = Runtime.managed(Instance.new("TextLabel"))
	node2.Name = "text_2"
	node2.Text = "HP 320"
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
			node2.Size = UDim2.new(150 / parentSize.X, 0, 20 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node2,
		update = function(parentSize)
			node2.Position = UDim2.new(84 / parentSize.X, 0, 76 / parentSize.Y, 0)
		end,
	})

	local node3 = Runtime.managed(Instance.new("Frame"))
	node3.Name = "frame_3"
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
			node3.Size = UDim2.new(170 / parentSize.X, 0, 20 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node3,
		update = function(parentSize)
			node3.Position = UDim2.new(82 / parentSize.X, 0, 102 / parentSize.Y, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("TextLabel"))
	node4.Name = "text_4"
	node4.Text = "MP 90"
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
			node4.Size = UDim2.new(100 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node4,
		update = function(parentSize)
			node4.Position = UDim2.new(84 / parentSize.X, 0, 104 / parentSize.Y, 0)
		end,
	})

	local node5 = Runtime.managed(Instance.new("TextLabel"))
	node5.Name = "text_5"
	node5.Text = "🧙"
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
			node5.Size = UDim2.new(72 / parentSize.X, 0, 72 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node5,
		target = corner_node5,
		update = function(parentSize)
			corner_node5.CornerRadius = UDim.new(0, 36)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node5,
		update = function(parentSize)
			node5.Position = UDim2.new(16 / parentSize.X, 0, 66 / parentSize.Y, 0)
		end,
	})

	local node6 = Runtime.managed(Instance.new("Frame"))
	node6.Name = "frame_6"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "e10")
	local corner_node6 = Runtime.managed(Instance.new("UICorner"))
	corner_node6.CornerRadius = UDim.new(0, 0)
	corner_node6.Parent = node6
	node6.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node6,
		update = function(parentSize)
			node6.Size = UDim2.new(210 / parentSize.X, 0, 140 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node6,
		target = corner_node6,
		update = function(parentSize)
			corner_node6.CornerRadius = UDim.new(0, 6)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node6,
		update = function(parentSize)
			node6.Position = UDim2.new(1 + -226 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node7 = Runtime.managed(Instance.new("TextLabel"))
	node7.Name = "text_7"
	node7.Text = "~ Quests ~"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "e6")
	local corner_node7 = Runtime.managed(Instance.new("UICorner"))
	corner_node7.CornerRadius = UDim.new(0, 0)
	corner_node7.Parent = node7
	node7.Parent = node6
	table.insert(responsiveBindings, {
		parent = node6,
		target = node7,
		update = function(parentSize)
			node7.Size = UDim2.new(210 / parentSize.X, 0, 26 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node6,
		target = node7,
		update = function(parentSize)
			node7.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node8 = Runtime.managed(Instance.new("TextLabel"))
	node8.Name = "text_8"
	node8.Text = "Slay 3 slimes  2/3"
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "e7")
	local corner_node8 = Runtime.managed(Instance.new("UICorner"))
	corner_node8.CornerRadius = UDim.new(0, 0)
	corner_node8.Parent = node8
	node8.Parent = node6
	table.insert(responsiveBindings, {
		parent = node6,
		target = node8,
		update = function(parentSize)
			node8.Size = UDim2.new(190 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node6,
		target = node8,
		update = function(parentSize)
			node8.Position = UDim2.new(12 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})

	local node9 = Runtime.managed(Instance.new("TextLabel"))
	node9.Name = "text_9"
	node9.Text = "Find the old key  0/1"
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "e8")
	local corner_node9 = Runtime.managed(Instance.new("UICorner"))
	corner_node9.CornerRadius = UDim.new(0, 0)
	corner_node9.Parent = node9
	node9.Parent = node6
	table.insert(responsiveBindings, {
		parent = node6,
		target = node9,
		update = function(parentSize)
			node9.Size = UDim2.new(190 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node6,
		target = node9,
		update = function(parentSize)
			node9.Position = UDim2.new(12 / parentSize.X, 0, 72 / parentSize.Y, 0)
		end,
	})

	local node10 = Runtime.managed(Instance.new("TextLabel"))
	node10.Name = "text_10"
	node10.Text = "Visit the smith  ✔"
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "e9")
	local corner_node10 = Runtime.managed(Instance.new("UICorner"))
	corner_node10.CornerRadius = UDim.new(0, 0)
	corner_node10.Parent = node10
	node10.Parent = node6
	table.insert(responsiveBindings, {
		parent = node6,
		target = node10,
		update = function(parentSize)
			node10.Size = UDim2.new(190 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node6,
		target = node10,
		update = function(parentSize)
			node10.Position = UDim2.new(12 / parentSize.X, 0, 102 / parentSize.Y, 0)
		end,
	})

	local node11 = Runtime.managed(Instance.new("TextLabel"))
	node11.Name = "text_11"
	node11.Text = "Gold 8,450"
	CollectionService:AddTag(node11, "LumlBase")
	CollectionService:AddTag(node11, "e11")
	local corner_node11 = Runtime.managed(Instance.new("UICorner"))
	corner_node11.CornerRadius = UDim.new(0, 0)
	corner_node11.Parent = node11
	node11.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node11,
		update = function(parentSize)
			node11.Size = UDim2.new(210 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node11,
		update = function(parentSize)
			node11.Position = UDim2.new(1 + -226 / parentSize.X, 0, 218 / parentSize.Y, 0)
		end,
	})

	local node12 = Runtime.managed(Instance.new("Frame"))
	node12.Name = "frame_12"
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "e22")
	local corner_node12 = Runtime.managed(Instance.new("UICorner"))
	corner_node12.CornerRadius = UDim.new(0, 0)
	corner_node12.Parent = node12
	node12.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(450 / parentSize.X, 0, 82 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = corner_node12,
		update = function(parentSize)
			corner_node12.CornerRadius = UDim.new(0, 8)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node12,
		update = function(parentSize)
			node12.Position = UDim2.new(0.5 + -225 / parentSize.X, 0, 1 + -96 / parentSize.Y, 0)
		end,
	})

	local node13 = Runtime.managed(Instance.new("TextButton"))
	node13.Name = "act_s0"
	node13.Text = "⚔️"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "e12")
	local corner_node13 = Runtime.managed(Instance.new("UICorner"))
	corner_node13.CornerRadius = UDim.new(0, 0)
	corner_node13.Parent = node13
	node13.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node13,
		update = function(parentSize)
			node13.Size = UDim2.new(48 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node13,
		target = corner_node13,
		update = function(parentSize)
			corner_node13.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = node13,
		update = function(parentSize)
			node13.Position = UDim2.new(12 / parentSize.X, 0, 12 / parentSize.Y, 0)
		end,
	})

	local node14 = Runtime.managed(Instance.new("TextButton"))
	node14.Name = "act_s1"
	node14.Text = "🏹"
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "e13")
	local corner_node14 = Runtime.managed(Instance.new("UICorner"))
	corner_node14.CornerRadius = UDim.new(0, 0)
	corner_node14.Parent = node14
	node14.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node14,
		update = function(parentSize)
			node14.Size = UDim2.new(48 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node14,
		target = corner_node14,
		update = function(parentSize)
			corner_node14.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = node14,
		update = function(parentSize)
			node14.Position = UDim2.new(66 / parentSize.X, 0, 12 / parentSize.Y, 0)
		end,
	})

	local node15 = Runtime.managed(Instance.new("TextButton"))
	node15.Name = "act_s2"
	node15.Text = "🔥"
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "e14")
	local corner_node15 = Runtime.managed(Instance.new("UICorner"))
	corner_node15.CornerRadius = UDim.new(0, 0)
	corner_node15.Parent = node15
	node15.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node15,
		update = function(parentSize)
			node15.Size = UDim2.new(48 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node15,
		target = corner_node15,
		update = function(parentSize)
			corner_node15.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = node15,
		update = function(parentSize)
			node15.Position = UDim2.new(120 / parentSize.X, 0, 12 / parentSize.Y, 0)
		end,
	})

	local node16 = Runtime.managed(Instance.new("TextButton"))
	node16.Name = "act_s3"
	node16.Text = "❄️"
	CollectionService:AddTag(node16, "LumlBase")
	CollectionService:AddTag(node16, "e15")
	local corner_node16 = Runtime.managed(Instance.new("UICorner"))
	corner_node16.CornerRadius = UDim.new(0, 0)
	corner_node16.Parent = node16
	node16.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node16,
		update = function(parentSize)
			node16.Size = UDim2.new(48 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node16,
		target = corner_node16,
		update = function(parentSize)
			corner_node16.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = node16,
		update = function(parentSize)
			node16.Position = UDim2.new(174 / parentSize.X, 0, 12 / parentSize.Y, 0)
		end,
	})

	local node17 = Runtime.managed(Instance.new("TextButton"))
	node17.Name = "act_s4"
	node17.Text = "🛡️"
	CollectionService:AddTag(node17, "LumlBase")
	CollectionService:AddTag(node17, "e16")
	local corner_node17 = Runtime.managed(Instance.new("UICorner"))
	corner_node17.CornerRadius = UDim.new(0, 0)
	corner_node17.Parent = node17
	node17.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node17,
		update = function(parentSize)
			node17.Size = UDim2.new(48 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node17,
		target = corner_node17,
		update = function(parentSize)
			corner_node17.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = node17,
		update = function(parentSize)
			node17.Position = UDim2.new(228 / parentSize.X, 0, 12 / parentSize.Y, 0)
		end,
	})

	local node18 = Runtime.managed(Instance.new("TextButton"))
	node18.Name = "act_s5"
	node18.Text = "🧪"
	CollectionService:AddTag(node18, "LumlBase")
	CollectionService:AddTag(node18, "e17")
	local corner_node18 = Runtime.managed(Instance.new("UICorner"))
	corner_node18.CornerRadius = UDim.new(0, 0)
	corner_node18.Parent = node18
	node18.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node18,
		update = function(parentSize)
			node18.Size = UDim2.new(48 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = corner_node18,
		update = function(parentSize)
			corner_node18.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = node18,
		update = function(parentSize)
			node18.Position = UDim2.new(282 / parentSize.X, 0, 12 / parentSize.Y, 0)
		end,
	})

	local node19 = Runtime.managed(Instance.new("TextButton"))
	node19.Name = "act_s6"
	node19.Text = "🍖"
	CollectionService:AddTag(node19, "LumlBase")
	CollectionService:AddTag(node19, "e18")
	local corner_node19 = Runtime.managed(Instance.new("UICorner"))
	corner_node19.CornerRadius = UDim.new(0, 0)
	corner_node19.Parent = node19
	node19.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node19,
		update = function(parentSize)
			node19.Size = UDim2.new(48 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node19,
		target = corner_node19,
		update = function(parentSize)
			corner_node19.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = node19,
		update = function(parentSize)
			node19.Position = UDim2.new(336 / parentSize.X, 0, 12 / parentSize.Y, 0)
		end,
	})

	local node20 = Runtime.managed(Instance.new("TextButton"))
	node20.Name = "act_s7"
	node20.Text = "🗝️"
	CollectionService:AddTag(node20, "LumlBase")
	CollectionService:AddTag(node20, "e19")
	local corner_node20 = Runtime.managed(Instance.new("UICorner"))
	corner_node20.CornerRadius = UDim.new(0, 0)
	corner_node20.Parent = node20
	node20.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node20,
		update = function(parentSize)
			node20.Size = UDim2.new(48 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node20,
		target = corner_node20,
		update = function(parentSize)
			corner_node20.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = node20,
		update = function(parentSize)
			node20.Position = UDim2.new(390 / parentSize.X, 0, 12 / parentSize.Y, 0)
		end,
	})

	local node21 = Runtime.managed(Instance.new("Frame"))
	node21.Name = "frame_21"
	CollectionService:AddTag(node21, "LumlBase")
	CollectionService:AddTag(node21, "e20")
	local corner_node21 = Runtime.managed(Instance.new("UICorner"))
	corner_node21.CornerRadius = UDim.new(0, 0)
	corner_node21.Parent = node21
	node21.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node21,
		update = function(parentSize)
			node21.Size = UDim2.new(426 / parentSize.X, 0, 8 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = node21,
		update = function(parentSize)
			node21.Position = UDim2.new(12 / parentSize.X, 0, 66 / parentSize.Y, 0)
		end,
	})

	local node22 = Runtime.managed(Instance.new("Frame"))
	node22.Name = "frame_22"
	CollectionService:AddTag(node22, "LumlBase")
	CollectionService:AddTag(node22, "e21")
	local corner_node22 = Runtime.managed(Instance.new("UICorner"))
	corner_node22.CornerRadius = UDim.new(0, 0)
	corner_node22.Parent = node22
	node22.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node22,
		update = function(parentSize)
			node22.Size = UDim2.new(270 / parentSize.X, 0, 8 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = node22,
		update = function(parentSize)
			node22.Position = UDim2.new(12 / parentSize.X, 0, 66 / parentSize.Y, 0)
		end,
	})

	local node23 = Runtime.managed(Instance.new("TextButton"))
	node23.Name = "open_bag"
	node23.Text = "📖 Bag"
	CollectionService:AddTag(node23, "LumlBase")
	CollectionService:AddTag(node23, "e23")
	local corner_node23 = Runtime.managed(Instance.new("UICorner"))
	corner_node23.CornerRadius = UDim.new(0, 0)
	corner_node23.Parent = node23
	node23.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node23,
		update = function(parentSize)
			node23.Size = UDim2.new(100 / parentSize.X, 0, 38 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node23,
		target = corner_node23,
		update = function(parentSize)
			corner_node23.CornerRadius = UDim.new(0, 6)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node23,
		update = function(parentSize)
			node23.Position = UDim2.new(16 / parentSize.X, 0, 1 + -96 / parentSize.Y, 0)
		end,
	})

	local node24 = Runtime.managed(Instance.new("TextButton"))
	node24.Name = "open_shop"
	node24.Text = "⚖️ Merchant"
	CollectionService:AddTag(node24, "LumlBase")
	CollectionService:AddTag(node24, "e24")
	local corner_node24 = Runtime.managed(Instance.new("UICorner"))
	corner_node24.CornerRadius = UDim.new(0, 0)
	corner_node24.Parent = node24
	node24.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node24,
		update = function(parentSize)
			node24.Size = UDim2.new(100 / parentSize.X, 0, 38 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = corner_node24,
		update = function(parentSize)
			corner_node24.CornerRadius = UDim.new(0, 6)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node24,
		update = function(parentSize)
			node24.Position = UDim2.new(16 / parentSize.X, 0, 1 + -52 / parentSize.Y, 0)
		end,
	})

	local node25 = Runtime.managed(Instance.new("Frame"))
	node25.Name = "win_shop"
	node25.Visible = false
	CollectionService:AddTag(node25, "LumlBase")
	CollectionService:AddTag(node25, "e38")
	local corner_node25 = Runtime.managed(Instance.new("UICorner"))
	corner_node25.CornerRadius = UDim.new(0, 0)
	corner_node25.Parent = node25
	node25.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node25,
		update = function(parentSize)
			node25.Size = UDim2.new(600 / parentSize.X, 0, 316 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = corner_node25,
		update = function(parentSize)
			corner_node25.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node25,
		update = function(parentSize)
			node25.Position = UDim2.new(0.5 + -300 / parentSize.X, 0, 86 / parentSize.Y, 0)
		end,
	})

	local node26 = Runtime.managed(Instance.new("TextLabel"))
	node26.Name = "text_26"
	node26.Text = "Merchant"
	CollectionService:AddTag(node26, "LumlBase")
	CollectionService:AddTag(node26, "e25")
	local corner_node26 = Runtime.managed(Instance.new("UICorner"))
	corner_node26.CornerRadius = UDim.new(0, 0)
	corner_node26.Parent = node26
	node26.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node26,
		update = function(parentSize)
			node26.Size = UDim2.new(260 / parentSize.X, 0, 36 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node26,
		update = function(parentSize)
			node26.Position = UDim2.new(20 / parentSize.X, 0, 14 / parentSize.Y, 0)
		end,
	})

	local node27 = Runtime.managed(Instance.new("Frame"))
	node27.Name = "frame_27"
	CollectionService:AddTag(node27, "LumlBase")
	CollectionService:AddTag(node27, "e26")
	local corner_node27 = Runtime.managed(Instance.new("UICorner"))
	corner_node27.CornerRadius = UDim.new(0, 0)
	corner_node27.Parent = node27
	node27.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node27,
		update = function(parentSize)
			node27.Size = UDim2.new(3 / parentSize.X, 0, 300 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node27,
		update = function(parentSize)
			node27.Position = UDim2.new(309 / parentSize.X, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node28 = Runtime.managed(Instance.new("TextButton"))
	node28.Name = "close_shop"
	node28.Text = "X"
	CollectionService:AddTag(node28, "LumlBase")
	CollectionService:AddTag(node28, "e27")
	local corner_node28 = Runtime.managed(Instance.new("UICorner"))
	corner_node28.CornerRadius = UDim.new(0, 0)
	corner_node28.Parent = node28
	node28.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node28,
		update = function(parentSize)
			node28.Size = UDim2.new(36 / parentSize.X, 0, 36 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node28,
		target = corner_node28,
		update = function(parentSize)
			corner_node28.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node28,
		update = function(parentSize)
			node28.Position = UDim2.new(1 + -46 / parentSize.X, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node29 = Runtime.managed(Instance.new("TextLabel"))
	node29.Name = "text_29"
	node29.Text = "🗡️"
	CollectionService:AddTag(node29, "LumlBase")
	CollectionService:AddTag(node29, "e28")
	local corner_node29 = Runtime.managed(Instance.new("UICorner"))
	corner_node29.CornerRadius = UDim.new(0, 0)
	corner_node29.Parent = node29
	node29.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node29,
		update = function(parentSize)
			node29.Size = UDim2.new(74 / parentSize.X, 0, 74 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node29,
		target = corner_node29,
		update = function(parentSize)
			corner_node29.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node29,
		update = function(parentSize)
			node29.Position = UDim2.new(32 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node30 = Runtime.managed(Instance.new("TextLabel"))
	node30.Name = "text_30"
	node30.Text = "🛡"
	CollectionService:AddTag(node30, "LumlBase")
	CollectionService:AddTag(node30, "e29")
	local corner_node30 = Runtime.managed(Instance.new("UICorner"))
	corner_node30.CornerRadius = UDim.new(0, 0)
	corner_node30.Parent = node30
	node30.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node30,
		update = function(parentSize)
			node30.Size = UDim2.new(74 / parentSize.X, 0, 74 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node30,
		target = corner_node30,
		update = function(parentSize)
			corner_node30.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node30,
		update = function(parentSize)
			node30.Position = UDim2.new(122 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node31 = Runtime.managed(Instance.new("TextLabel"))
	node31.Name = "text_31"
	node31.Text = "🧪"
	CollectionService:AddTag(node31, "LumlBase")
	CollectionService:AddTag(node31, "e30")
	local corner_node31 = Runtime.managed(Instance.new("UICorner"))
	corner_node31.CornerRadius = UDim.new(0, 0)
	corner_node31.Parent = node31
	node31.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node31,
		update = function(parentSize)
			node31.Size = UDim2.new(74 / parentSize.X, 0, 74 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node31,
		target = corner_node31,
		update = function(parentSize)
			corner_node31.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node31,
		update = function(parentSize)
			node31.Position = UDim2.new(212 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node32 = Runtime.managed(Instance.new("TextLabel"))
	node32.Name = "text_32"
	node32.Text = "📜"
	CollectionService:AddTag(node32, "LumlBase")
	CollectionService:AddTag(node32, "e31")
	local corner_node32 = Runtime.managed(Instance.new("UICorner"))
	corner_node32.CornerRadius = UDim.new(0, 0)
	corner_node32.Parent = node32
	node32.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node32,
		update = function(parentSize)
			node32.Size = UDim2.new(74 / parentSize.X, 0, 74 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node32,
		target = corner_node32,
		update = function(parentSize)
			corner_node32.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node32,
		update = function(parentSize)
			node32.Position = UDim2.new(32 / parentSize.X, 0, 160 / parentSize.Y, 0)
		end,
	})

	local node33 = Runtime.managed(Instance.new("TextLabel"))
	node33.Name = "text_33"
	node33.Text = "💍"
	CollectionService:AddTag(node33, "LumlBase")
	CollectionService:AddTag(node33, "e32")
	local corner_node33 = Runtime.managed(Instance.new("UICorner"))
	corner_node33.CornerRadius = UDim.new(0, 0)
	corner_node33.Parent = node33
	node33.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node33,
		update = function(parentSize)
			node33.Size = UDim2.new(74 / parentSize.X, 0, 74 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node33,
		target = corner_node33,
		update = function(parentSize)
			corner_node33.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node33,
		update = function(parentSize)
			node33.Position = UDim2.new(122 / parentSize.X, 0, 160 / parentSize.Y, 0)
		end,
	})

	local node34 = Runtime.managed(Instance.new("TextLabel"))
	node34.Name = "text_34"
	node34.Text = "🏹"
	CollectionService:AddTag(node34, "LumlBase")
	CollectionService:AddTag(node34, "e33")
	local corner_node34 = Runtime.managed(Instance.new("UICorner"))
	corner_node34.CornerRadius = UDim.new(0, 0)
	corner_node34.Parent = node34
	node34.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node34,
		update = function(parentSize)
			node34.Size = UDim2.new(74 / parentSize.X, 0, 74 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node34,
		target = corner_node34,
		update = function(parentSize)
			corner_node34.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node34,
		update = function(parentSize)
			node34.Position = UDim2.new(212 / parentSize.X, 0, 160 / parentSize.Y, 0)
		end,
	})

	local node35 = Runtime.managed(Instance.new("TextLabel"))
	node35.Name = "text_35"
	node35.Text = "🗡️"
	CollectionService:AddTag(node35, "LumlBase")
	CollectionService:AddTag(node35, "e34")
	local corner_node35 = Runtime.managed(Instance.new("UICorner"))
	corner_node35.CornerRadius = UDim.new(0, 0)
	corner_node35.Parent = node35
	node35.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node35,
		update = function(parentSize)
			node35.Size = UDim2.new(90 / parentSize.X, 0, 90 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node35,
		target = corner_node35,
		update = function(parentSize)
			corner_node35.CornerRadius = UDim.new(0, 45)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node35,
		update = function(parentSize)
			node35.Position = UDim2.new(400 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})

	local node36 = Runtime.managed(Instance.new("TextLabel"))
	node36.Name = "text_36"
	node36.Text = "Flame Sword"
	CollectionService:AddTag(node36, "LumlBase")
	CollectionService:AddTag(node36, "e35")
	local corner_node36 = Runtime.managed(Instance.new("UICorner"))
	corner_node36.CornerRadius = UDim.new(0, 0)
	corner_node36.Parent = node36
	node36.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node36,
		update = function(parentSize)
			node36.Size = UDim2.new(240 / parentSize.X, 0, 32 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node36,
		update = function(parentSize)
			node36.Position = UDim2.new(330 / parentSize.X, 0, 152 / parentSize.Y, 0)
		end,
	})

	local node37 = Runtime.managed(Instance.new("TextLabel"))
	node37.Name = "text_37"
	node37.Text = "Burns foes for 5s"
	CollectionService:AddTag(node37, "LumlBase")
	CollectionService:AddTag(node37, "e36")
	local corner_node37 = Runtime.managed(Instance.new("UICorner"))
	corner_node37.CornerRadius = UDim.new(0, 0)
	corner_node37.Parent = node37
	node37.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node37,
		update = function(parentSize)
			node37.Size = UDim2.new(240 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node37,
		update = function(parentSize)
			node37.Position = UDim2.new(330 / parentSize.X, 0, 188 / parentSize.Y, 0)
		end,
	})

	local node38 = Runtime.managed(Instance.new("TextButton"))
	node38.Name = "act_shop"
	node38.Text = "Buy 900g"
	CollectionService:AddTag(node38, "LumlBase")
	CollectionService:AddTag(node38, "e37")
	local corner_node38 = Runtime.managed(Instance.new("UICorner"))
	corner_node38.CornerRadius = UDim.new(0, 0)
	corner_node38.Parent = node38
	node38.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node38,
		update = function(parentSize)
			node38.Size = UDim2.new(140 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node38,
		target = corner_node38,
		update = function(parentSize)
			corner_node38.CornerRadius = UDim.new(0, 6)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node38,
		update = function(parentSize)
			node38.Position = UDim2.new(380 / parentSize.X, 0, 250 / parentSize.Y, 0)
		end,
	})

	local node39 = Runtime.managed(Instance.new("Frame"))
	node39.Name = "win_bag"
	node39.Visible = false
	CollectionService:AddTag(node39, "LumlBase")
	CollectionService:AddTag(node39, "e52")
	local corner_node39 = Runtime.managed(Instance.new("UICorner"))
	corner_node39.CornerRadius = UDim.new(0, 0)
	corner_node39.Parent = node39
	node39.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node39,
		update = function(parentSize)
			node39.Size = UDim2.new(600 / parentSize.X, 0, 316 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = corner_node39,
		update = function(parentSize)
			corner_node39.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node39,
		update = function(parentSize)
			node39.Position = UDim2.new(0.5 + -300 / parentSize.X, 0, 86 / parentSize.Y, 0)
		end,
	})

	local node40 = Runtime.managed(Instance.new("TextLabel"))
	node40.Name = "text_40"
	node40.Text = "Satchel"
	CollectionService:AddTag(node40, "LumlBase")
	CollectionService:AddTag(node40, "e39")
	local corner_node40 = Runtime.managed(Instance.new("UICorner"))
	corner_node40.CornerRadius = UDim.new(0, 0)
	corner_node40.Parent = node40
	node40.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node40,
		update = function(parentSize)
			node40.Size = UDim2.new(260 / parentSize.X, 0, 36 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node40,
		update = function(parentSize)
			node40.Position = UDim2.new(20 / parentSize.X, 0, 14 / parentSize.Y, 0)
		end,
	})

	local node41 = Runtime.managed(Instance.new("Frame"))
	node41.Name = "frame_41"
	CollectionService:AddTag(node41, "LumlBase")
	CollectionService:AddTag(node41, "e40")
	local corner_node41 = Runtime.managed(Instance.new("UICorner"))
	corner_node41.CornerRadius = UDim.new(0, 0)
	corner_node41.Parent = node41
	node41.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node41,
		update = function(parentSize)
			node41.Size = UDim2.new(3 / parentSize.X, 0, 300 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node41,
		update = function(parentSize)
			node41.Position = UDim2.new(309 / parentSize.X, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node42 = Runtime.managed(Instance.new("TextButton"))
	node42.Name = "close_bag"
	node42.Text = "X"
	CollectionService:AddTag(node42, "LumlBase")
	CollectionService:AddTag(node42, "e41")
	local corner_node42 = Runtime.managed(Instance.new("UICorner"))
	corner_node42.CornerRadius = UDim.new(0, 0)
	corner_node42.Parent = node42
	node42.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node42,
		update = function(parentSize)
			node42.Size = UDim2.new(36 / parentSize.X, 0, 36 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node42,
		target = corner_node42,
		update = function(parentSize)
			corner_node42.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node42,
		update = function(parentSize)
			node42.Position = UDim2.new(1 + -46 / parentSize.X, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node43 = Runtime.managed(Instance.new("TextLabel"))
	node43.Name = "text_43"
	node43.Text = "🍖"
	CollectionService:AddTag(node43, "LumlBase")
	CollectionService:AddTag(node43, "e42")
	local corner_node43 = Runtime.managed(Instance.new("UICorner"))
	corner_node43.CornerRadius = UDim.new(0, 0)
	corner_node43.Parent = node43
	node43.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node43,
		update = function(parentSize)
			node43.Size = UDim2.new(74 / parentSize.X, 0, 74 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node43,
		target = corner_node43,
		update = function(parentSize)
			corner_node43.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node43,
		update = function(parentSize)
			node43.Position = UDim2.new(32 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node44 = Runtime.managed(Instance.new("TextLabel"))
	node44.Name = "text_44"
	node44.Text = "🗝️"
	CollectionService:AddTag(node44, "LumlBase")
	CollectionService:AddTag(node44, "e43")
	local corner_node44 = Runtime.managed(Instance.new("UICorner"))
	corner_node44.CornerRadius = UDim.new(0, 0)
	corner_node44.Parent = node44
	node44.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node44,
		update = function(parentSize)
			node44.Size = UDim2.new(74 / parentSize.X, 0, 74 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = corner_node44,
		update = function(parentSize)
			corner_node44.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node44,
		update = function(parentSize)
			node44.Position = UDim2.new(122 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node45 = Runtime.managed(Instance.new("TextLabel"))
	node45.Name = "text_45"
	node45.Text = "💎"
	CollectionService:AddTag(node45, "LumlBase")
	CollectionService:AddTag(node45, "e44")
	local corner_node45 = Runtime.managed(Instance.new("UICorner"))
	corner_node45.CornerRadius = UDim.new(0, 0)
	corner_node45.Parent = node45
	node45.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node45,
		update = function(parentSize)
			node45.Size = UDim2.new(74 / parentSize.X, 0, 74 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node45,
		target = corner_node45,
		update = function(parentSize)
			corner_node45.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node45,
		update = function(parentSize)
			node45.Position = UDim2.new(212 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node46 = Runtime.managed(Instance.new("TextLabel"))
	node46.Name = "text_46"
	node46.Text = "🍄"
	CollectionService:AddTag(node46, "LumlBase")
	CollectionService:AddTag(node46, "e45")
	local corner_node46 = Runtime.managed(Instance.new("UICorner"))
	corner_node46.CornerRadius = UDim.new(0, 0)
	corner_node46.Parent = node46
	node46.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node46,
		update = function(parentSize)
			node46.Size = UDim2.new(74 / parentSize.X, 0, 74 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node46,
		target = corner_node46,
		update = function(parentSize)
			corner_node46.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node46,
		update = function(parentSize)
			node46.Position = UDim2.new(32 / parentSize.X, 0, 160 / parentSize.Y, 0)
		end,
	})

	local node47 = Runtime.managed(Instance.new("TextLabel"))
	node47.Name = "text_47"
	node47.Text = "🪶"
	CollectionService:AddTag(node47, "LumlBase")
	CollectionService:AddTag(node47, "e46")
	local corner_node47 = Runtime.managed(Instance.new("UICorner"))
	corner_node47.CornerRadius = UDim.new(0, 0)
	corner_node47.Parent = node47
	node47.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node47,
		update = function(parentSize)
			node47.Size = UDim2.new(74 / parentSize.X, 0, 74 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node47,
		target = corner_node47,
		update = function(parentSize)
			corner_node47.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node47,
		update = function(parentSize)
			node47.Position = UDim2.new(122 / parentSize.X, 0, 160 / parentSize.Y, 0)
		end,
	})

	local node48 = Runtime.managed(Instance.new("TextLabel"))
	node48.Name = "text_48"
	node48.Text = "🕯"
	CollectionService:AddTag(node48, "LumlBase")
	CollectionService:AddTag(node48, "e47")
	local corner_node48 = Runtime.managed(Instance.new("UICorner"))
	corner_node48.CornerRadius = UDim.new(0, 0)
	corner_node48.Parent = node48
	node48.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node48,
		update = function(parentSize)
			node48.Size = UDim2.new(74 / parentSize.X, 0, 74 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node48,
		target = corner_node48,
		update = function(parentSize)
			corner_node48.CornerRadius = UDim.new(0, 4)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node48,
		update = function(parentSize)
			node48.Position = UDim2.new(212 / parentSize.X, 0, 160 / parentSize.Y, 0)
		end,
	})

	local node49 = Runtime.managed(Instance.new("TextLabel"))
	node49.Name = "text_49"
	node49.Text = "🍖"
	CollectionService:AddTag(node49, "LumlBase")
	CollectionService:AddTag(node49, "e48")
	local corner_node49 = Runtime.managed(Instance.new("UICorner"))
	corner_node49.CornerRadius = UDim.new(0, 0)
	corner_node49.Parent = node49
	node49.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node49,
		update = function(parentSize)
			node49.Size = UDim2.new(90 / parentSize.X, 0, 90 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node49,
		target = corner_node49,
		update = function(parentSize)
			corner_node49.CornerRadius = UDim.new(0, 45)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node49,
		update = function(parentSize)
			node49.Position = UDim2.new(400 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})

	local node50 = Runtime.managed(Instance.new("TextLabel"))
	node50.Name = "text_50"
	node50.Text = "Ancient Key"
	CollectionService:AddTag(node50, "LumlBase")
	CollectionService:AddTag(node50, "e49")
	local corner_node50 = Runtime.managed(Instance.new("UICorner"))
	corner_node50.CornerRadius = UDim.new(0, 0)
	corner_node50.Parent = node50
	node50.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node50,
		update = function(parentSize)
			node50.Size = UDim2.new(240 / parentSize.X, 0, 32 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node50,
		update = function(parentSize)
			node50.Position = UDim2.new(330 / parentSize.X, 0, 152 / parentSize.Y, 0)
		end,
	})

	local node51 = Runtime.managed(Instance.new("TextLabel"))
	node51.Name = "text_51"
	node51.Text = "Opens something old"
	CollectionService:AddTag(node51, "LumlBase")
	CollectionService:AddTag(node51, "e50")
	local corner_node51 = Runtime.managed(Instance.new("UICorner"))
	corner_node51.CornerRadius = UDim.new(0, 0)
	corner_node51.Parent = node51
	node51.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node51,
		update = function(parentSize)
			node51.Size = UDim2.new(240 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node51,
		update = function(parentSize)
			node51.Position = UDim2.new(330 / parentSize.X, 0, 188 / parentSize.Y, 0)
		end,
	})

	local node52 = Runtime.managed(Instance.new("TextButton"))
	node52.Name = "act_bag"
	node52.Text = "Use"
	CollectionService:AddTag(node52, "LumlBase")
	CollectionService:AddTag(node52, "e51")
	local corner_node52 = Runtime.managed(Instance.new("UICorner"))
	corner_node52.CornerRadius = UDim.new(0, 0)
	corner_node52.Parent = node52
	node52.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node52,
		update = function(parentSize)
			node52.Size = UDim2.new(140 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node52,
		target = corner_node52,
		update = function(parentSize)
			corner_node52.CornerRadius = UDim.new(0, 6)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node52,
		update = function(parentSize)
			node52.Position = UDim2.new(380 / parentSize.X, 0, 250 / parentSize.Y, 0)
		end,
	})

	local node53 = Runtime.managed(Instance.new("TextLabel"))
	node53.Name = "toast"
	node53.Visible = false
	node53.Text = "Done!"
	CollectionService:AddTag(node53, "LumlBase")
	CollectionService:AddTag(node53, "e53")
	local corner_node53 = Runtime.managed(Instance.new("UICorner"))
	corner_node53.CornerRadius = UDim.new(0, 0)
	corner_node53.Parent = node53
	node53.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node53,
		update = function(parentSize)
			node53.Size = UDim2.new(300 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node53,
		target = corner_node53,
		update = function(parentSize)
			corner_node53.CornerRadius = UDim.new(0, 6)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node53,
		update = function(parentSize)
			node53.Position = UDim2.new(0.5 + -150 / parentSize.X, 0, 350 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["act_s0"] = node13,
		["act_s1"] = node14,
		["act_s2"] = node15,
		["act_s3"] = node16,
		["act_s4"] = node17,
		["act_s5"] = node18,
		["act_s6"] = node19,
		["act_s7"] = node20,
		["open_bag"] = node23,
		["open_shop"] = node24,
		["win_shop"] = node25,
		["close_shop"] = node28,
		["act_shop"] = node38,
		["win_bag"] = node39,
		["close_bag"] = node42,
		["act_bag"] = node52,
		["toast"] = node53,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return Fantasy