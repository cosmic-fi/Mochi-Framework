local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Neon = {}

function Neon.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Neon"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "NeonStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "NeonStyleLink"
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
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e1::UICorner", 10, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e2", 20, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e2::UICorner", 20, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e3", 30, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e3::UICorner", 30, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e4", 40, {
		["BackgroundColor3"] = Color3.new(0.019608, 0.047059, 0.117647),
		["BackgroundTransparency"] = 0.28,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e4::UICorner", 40, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e4::UIStroke", 40, {
		["Color"] = Color3.fromHex("00e5ff"),
		["Transparency"] = 0,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e5", 50, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e5::UICorner", 50, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e6", 60, {
		["BackgroundColor3"] = Color3.new(0.019608, 0.047059, 0.117647),
		["BackgroundTransparency"] = 0.28,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e6::UICorner", 60, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e6::UIStroke", 60, {
		["Color"] = Color3.fromHex("00e5ff"),
		["Transparency"] = 0,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e7", 70, {
		["BackgroundColor3"] = Color3.new(0.019608, 0.047059, 0.117647),
		["BackgroundTransparency"] = 0.28,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e7::UICorner", 70, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e7::UIStroke", 70, {
		["Color"] = Color3.fromHex("00e5ff"),
		["Transparency"] = 0,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e8", 80, {
		["BackgroundColor3"] = Color3.new(0.019608, 0.047059, 0.117647),
		["BackgroundTransparency"] = 0.28,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e8::UICorner", 80, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e8::UIStroke", 80, {
		["Color"] = Color3.fromHex("00e5ff"),
		["Transparency"] = 0,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e9", 90, {
		["BackgroundColor3"] = Color3.new(0.019608, 0.047059, 0.117647),
		["BackgroundTransparency"] = 0.28,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e9::UICorner", 90, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e9::UIStroke", 90, {
		["Color"] = Color3.fromHex("00e5ff"),
		["Transparency"] = 0,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e10", 100, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e10::UICorner", 100, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e11", 110, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e11::UICorner", 110, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e12", 120, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e12::UICorner", 120, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e13", 130, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e13::UICorner", 130, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e14", 140, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e14::UICorner", 140, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e15", 150, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e15::UICorner", 150, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e16", 160, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e16::UICorner", 160, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e17", 170, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e17::UICorner", 170, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e18", 180, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e18::UICorner", 180, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e19", 190, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e19::UICorner", 190, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e20", 200, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e20::UICorner", 200, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e21", 210, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e21::UICorner", 210, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e22", 220, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e22::UICorner", 220, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e23", 230, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e23::UICorner", 230, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e24", 240, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e24::UICorner", 240, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e25", 250, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e25::UICorner", 250, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e26", 260, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e26::UICorner", 260, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e27", 270, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e27::UICorner", 270, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e28", 280, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e28::UICorner", 280, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e29", 290, {
		["BackgroundColor3"] = Color3.new(1, 0.239216, 0.94902),
		["BackgroundTransparency"] = 0.8,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e29::UICorner", 290, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e30", 300, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e30::UICorner", 300, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e31", 310, {
		["BackgroundColor3"] = Color3.new(1, 0.239216, 0.94902),
		["BackgroundTransparency"] = 0.8,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e31::UICorner", 310, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e32", 320, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e32::UICorner", 320, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e33", 330, {
		["BackgroundColor3"] = Color3.new(1, 0.239216, 0.94902),
		["BackgroundTransparency"] = 0.8,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e33::UICorner", 330, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e34", 340, {
		["BackgroundColor3"] = Color3.new(0, 0.898039, 1),
		["BackgroundTransparency"] = 0.8,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e34::UICorner", 340, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e35", 350, {
		["BackgroundColor3"] = Color3.new(1, 0.239216, 0.94902),
		["BackgroundTransparency"] = 0.8,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e35::UICorner", 350, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e36", 360, {
		["BackgroundColor3"] = Color3.new(0, 0.898039, 1),
		["BackgroundTransparency"] = 0.8,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e36::UICorner", 360, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e37", 370, {
		["BackgroundColor3"] = Color3.new(1, 0.239216, 0.94902),
		["BackgroundTransparency"] = 0.8,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e37::UICorner", 370, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e38", 380, {
		["BackgroundColor3"] = Color3.new(0, 0.898039, 1),
		["BackgroundTransparency"] = 0.8,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e38::UICorner", 380, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e39", 390, {
		["BackgroundColor3"] = Color3.new(1, 0.239216, 0.94902),
		["BackgroundTransparency"] = 0.8,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e39::UICorner", 390, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e40", 400, {
		["BackgroundColor3"] = Color3.new(0.019608, 0.047059, 0.117647),
		["BackgroundTransparency"] = 0.28,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e40::UICorner", 400, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e40::UIStroke", 400, {
		["Color"] = Color3.fromHex("00e5ff"),
		["Transparency"] = 0,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e41", 410, {
		["BackgroundColor3"] = Color3.new(0.019608, 0.047059, 0.117647),
		["BackgroundTransparency"] = 0.28,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e41::UICorner", 410, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e41::UIStroke", 410, {
		["Color"] = Color3.fromHex("00e5ff"),
		["Transparency"] = 0,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e42", 420, {
		["BackgroundColor3"] = Color3.new(0.019608, 0.047059, 0.117647),
		["BackgroundTransparency"] = 0.28,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e42::UICorner", 420, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e42::UIStroke", 420, {
		["Color"] = Color3.fromHex("00e5ff"),
		["Transparency"] = 0,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e43", 430, {
		["BackgroundColor3"] = Color3.new(0.019608, 0.047059, 0.117647),
		["BackgroundTransparency"] = 0.28,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e43::UICorner", 430, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e43::UIStroke", 430, {
		["Color"] = Color3.fromHex("00e5ff"),
		["Transparency"] = 0,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e44", 440, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e44::UICorner", 440, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e45", 450, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e45::UICorner", 450, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e45::UIStroke", 450, {
		["Color"] = Color3.fromHex("ff3df2"),
		["Transparency"] = 0,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e46", 460, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e46::UICorner", 460, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e47", 470, {
		["BackgroundColor3"] = Color3.new(0, 0.898039, 1),
		["BackgroundTransparency"] = 0.92,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e47::UICorner", 470, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e48", 480, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e48::UICorner", 480, {
		["CornerRadius"] = UDim.new(0, 0),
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
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e51::UICorner", 510, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e52", 520, {
		["BackgroundColor3"] = Color3.new(0, 0.898039, 1),
		["BackgroundTransparency"] = 0.92,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e52::UICorner", 520, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e53", 530, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e53::UICorner", 530, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e54", 540, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e54::UICorner", 540, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e55", 550, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e55::UICorner", 550, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e56", 560, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e56::UICorner", 560, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e57", 570, {
		["BackgroundColor3"] = Color3.new(0, 0.898039, 1),
		["BackgroundTransparency"] = 0.92,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e57::UICorner", 570, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e58", 580, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e58::UICorner", 580, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e59", 590, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e59::UICorner", 590, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e60", 600, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e60::UICorner", 600, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e61", 610, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e61::UICorner", 610, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e62", 620, {
		["BackgroundColor3"] = Color3.new(0, 0.898039, 1),
		["BackgroundTransparency"] = 0.92,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e62::UICorner", 620, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e63", 630, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e63::UICorner", 630, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e64", 640, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e64::UICorner", 640, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e65", 650, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e65::UICorner", 650, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e66", 660, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e66::UICorner", 660, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e67", 670, {
		["BackgroundColor3"] = Color3.new(0, 0.898039, 1),
		["BackgroundTransparency"] = 0.92,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e67::UICorner", 670, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e68", 680, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e68::UICorner", 680, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e69", 690, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e69::UICorner", 690, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e70", 700, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e70::UICorner", 700, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e71", 710, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e71::UICorner", 710, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e72", 720, {
		["BackgroundColor3"] = Color3.new(0.019608, 0.039216, 0.101961),
		["BackgroundTransparency"] = 0.06,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e72::UICorner", 720, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e72::UIStroke", 720, {
		["Color"] = Color3.fromHex("00e5ff"),
		["Transparency"] = 0,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e73", 730, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e73::UICorner", 730, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e74", 740, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e74::UICorner", 740, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e74::UIStroke", 740, {
		["Color"] = Color3.fromHex("ff3df2"),
		["Transparency"] = 0,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e75", 750, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e75::UICorner", 750, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e76", 760, {
		["BackgroundColor3"] = Color3.new(0, 0.898039, 1),
		["BackgroundTransparency"] = 0.92,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e76::UICorner", 760, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e77", 770, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e77::UICorner", 770, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e78", 780, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e78::UICorner", 780, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e79", 790, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e79::UICorner", 790, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e80", 800, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e80::UICorner", 800, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e81", 810, {
		["BackgroundColor3"] = Color3.new(0, 0.898039, 1),
		["BackgroundTransparency"] = 0.92,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e81::UICorner", 810, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e82", 820, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e82::UICorner", 820, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e83", 830, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e83::UICorner", 830, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e84", 840, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e84::UICorner", 840, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e85", 850, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e85::UICorner", 850, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e86", 860, {
		["BackgroundColor3"] = Color3.new(0, 0.898039, 1),
		["BackgroundTransparency"] = 0.92,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e86::UICorner", 860, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e87", 870, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e87::UICorner", 870, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e88", 880, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e88::UICorner", 880, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e89", 890, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e89::UICorner", 890, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e90", 900, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e90::UICorner", 900, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e91", 910, {
		["BackgroundColor3"] = Color3.new(0, 0.898039, 1),
		["BackgroundTransparency"] = 0.92,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e91::UICorner", 910, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e92", 920, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e92::UICorner", 920, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e93", 930, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e93::UICorner", 930, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e94", 940, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e94::UICorner", 940, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e95", 950, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e95::UICorner", 950, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e96", 960, {
		["BackgroundColor3"] = Color3.new(0, 0.898039, 1),
		["BackgroundTransparency"] = 0.92,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e96::UICorner", 960, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e97", 970, {
		["BackgroundColor3"] = Color3.fromHex("ff3df2"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e97::UICorner", 970, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e98", 980, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e98::UICorner", 980, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e99", 990, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e99::UICorner", 990, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e100", 1000, {
		["BackgroundColor3"] = Color3.fromHex("00e5ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e100::UICorner", 1000, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e101", 1010, {
		["BackgroundColor3"] = Color3.new(0.019608, 0.039216, 0.101961),
		["BackgroundTransparency"] = 0.06,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e101::UICorner", 1010, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e101::UIStroke", 1010, {
		["Color"] = Color3.fromHex("00e5ff"),
		["Transparency"] = 0,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e102", 1020, {
		["BackgroundColor3"] = Color3.new(0.019608, 0.047059, 0.117647),
		["BackgroundTransparency"] = 0.28,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e102::UICorner", 1020, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e102::UIStroke", 1020, {
		["Color"] = Color3.fromHex("00e5ff"),
		["Transparency"] = 0,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, "#frame_1", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_2", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_3", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_4", 1040, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_5", 1040, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#open_shop", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#open_bag", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_map", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_squad", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_10", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_11", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_12", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_13", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_14", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_15", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_16", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_17", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_18", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_19", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_20", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_21", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_22", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_23", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_24", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_25", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_26", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_27", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_28", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_29", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_30", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_31", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_32", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_33", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_34", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_35", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_36", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_37", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_38", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_39", 1040, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_w0", 1040, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_w1", 1040, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_w2", 1040, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_w3", 1040, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#win_shop", 1040, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_45", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#close_shop", 1040, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_47", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_48", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_49", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_50", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_51", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop0", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_53", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_54", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_55", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_56", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop1", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_58", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_59", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_60", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_61", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop2", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_63", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_64", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_65", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_66", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop3", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_68", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_69", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_70", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_71", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop4", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#win_bag", 1040, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_74", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#close_bag", 1040, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_76", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_77", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_78", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_79", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_80", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag0", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_82", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_83", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_84", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_85", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag1", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_87", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_88", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_89", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_90", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag2", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_92", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_93", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_94", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_95", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag3", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_97", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_98", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_99", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_100", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag4", 1040, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toast", 1040, {
		["Position"] = UDim2.new(0.5, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_2", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_3", 1030, {
		["TextColor3"] = Color3.fromHex("8aa4c8"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_4", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_5", 1030, {
		["TextColor3"] = Color3.fromHex("ff3df2"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#open_shop", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#open_bag", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_map", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_squad", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_10", 1030, {
		["TextColor3"] = Color3.fromHex("00e5ff"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_11", 1030, {
		["TextColor3"] = Color3.fromHex("ff3df2"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_w0", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_w1", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_w2", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_w3", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_45", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 24,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#close_shop", 1030, {
		["TextColor3"] = Color3.fromHex("ff3df2"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_50", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_51", 1030, {
		["TextColor3"] = Color3.fromHex("8aa4c8"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop0", 1030, {
		["TextColor3"] = Color3.fromHex("04101f"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_55", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_56", 1030, {
		["TextColor3"] = Color3.fromHex("8aa4c8"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop1", 1030, {
		["TextColor3"] = Color3.fromHex("04101f"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_60", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_61", 1030, {
		["TextColor3"] = Color3.fromHex("8aa4c8"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop2", 1030, {
		["TextColor3"] = Color3.fromHex("04101f"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_65", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_66", 1030, {
		["TextColor3"] = Color3.fromHex("8aa4c8"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop3", 1030, {
		["TextColor3"] = Color3.fromHex("04101f"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_70", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_71", 1030, {
		["TextColor3"] = Color3.fromHex("8aa4c8"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_shop4", 1030, {
		["TextColor3"] = Color3.fromHex("04101f"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_74", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 24,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#close_bag", 1030, {
		["TextColor3"] = Color3.fromHex("ff3df2"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_79", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_80", 1030, {
		["TextColor3"] = Color3.fromHex("8aa4c8"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag0", 1030, {
		["TextColor3"] = Color3.fromHex("04101f"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_84", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_85", 1030, {
		["TextColor3"] = Color3.fromHex("8aa4c8"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag1", 1030, {
		["TextColor3"] = Color3.fromHex("04101f"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_89", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_90", 1030, {
		["TextColor3"] = Color3.fromHex("8aa4c8"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag2", 1030, {
		["TextColor3"] = Color3.fromHex("04101f"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_94", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_95", 1030, {
		["TextColor3"] = Color3.fromHex("8aa4c8"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag3", 1030, {
		["TextColor3"] = Color3.fromHex("04101f"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_99", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_100", 1030, {
		["TextColor3"] = Color3.fromHex("8aa4c8"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#act_bag4", 1030, {
		["TextColor3"] = Color3.fromHex("04101f"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#toast", 1030, {
		["TextColor3"] = Color3.fromHex("e8fbff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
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
			node1.Size = UDim2.new(4 / parentSize.X, 0, 44 / parentSize.Y, 0)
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
	node2.Text = "OPERATOR // COSMO"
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
			node2.Size = UDim2.new(200 / parentSize.X, 0, 26 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node2,
		update = function(parentSize)
			node2.Position = UDim2.new(28 / parentSize.X, 0, 68 / parentSize.Y, 0)
		end,
	})

	local node3 = Runtime.managed(Instance.new("TextLabel"))
	node3.Name = "text_3"
	node3.Text = "RANK 12  ·  SYNC 98%"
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
			node3.Size = UDim2.new(200 / parentSize.X, 0, 20 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node3,
		update = function(parentSize)
			node3.Position = UDim2.new(28 / parentSize.X, 0, 94 / parentSize.Y, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("TextLabel"))
	node4.Name = "text_4"
	node4.Text = "CR  008450"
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
			node4.Size = UDim2.new(200 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node4,
		update = function(parentSize)
			node4.Position = UDim2.new(1 + -216 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node5 = Runtime.managed(Instance.new("TextLabel"))
	node5.Name = "text_5"
	node5.Text = "◆ 120 SHARDS"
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
			node5.Size = UDim2.new(200 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node5,
		update = function(parentSize)
			node5.Position = UDim2.new(1 + -216 / parentSize.X, 0, 104 / parentSize.Y, 0)
		end,
	})

	local node6 = Runtime.managed(Instance.new("TextButton"))
	node6.Name = "open_shop"
	node6.Text = "› ARMORY"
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
			node6.Size = UDim2.new(170 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node6,
		update = function(parentSize)
			node6.Position = UDim2.new(16 / parentSize.X, 0, 180 / parentSize.Y, 0)
		end,
	})

	local node7 = Runtime.managed(Instance.new("TextButton"))
	node7.Name = "open_bag"
	node7.Text = "› LOADOUT"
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
			node7.Size = UDim2.new(170 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node7,
		update = function(parentSize)
			node7.Position = UDim2.new(16 / parentSize.X, 0, 222 / parentSize.Y, 0)
		end,
	})

	local node8 = Runtime.managed(Instance.new("TextButton"))
	node8.Name = "act_map"
	node8.Text = "› SECTOR MAP"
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
			node8.Size = UDim2.new(170 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node8,
		update = function(parentSize)
			node8.Position = UDim2.new(16 / parentSize.X, 0, 264 / parentSize.Y, 0)
		end,
	})

	local node9 = Runtime.managed(Instance.new("TextButton"))
	node9.Name = "act_squad"
	node9.Text = "› SQUAD"
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "e9")
	local corner_node9 = Runtime.managed(Instance.new("UICorner"))
	corner_node9.CornerRadius = UDim.new(0, 0)
	corner_node9.Parent = node9
	node9.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node9,
		update = function(parentSize)
			node9.Size = UDim2.new(170 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node9,
		update = function(parentSize)
			node9.Position = UDim2.new(16 / parentSize.X, 0, 306 / parentSize.Y, 0)
		end,
	})

	local node10 = Runtime.managed(Instance.new("TextLabel"))
	node10.Name = "text_10"
	node10.Text = "SHIELD"
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "e10")
	local corner_node10 = Runtime.managed(Instance.new("UICorner"))
	corner_node10.CornerRadius = UDim.new(0, 0)
	corner_node10.Parent = node10
	node10.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node10,
		update = function(parentSize)
			node10.Size = UDim2.new(52 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node10,
		update = function(parentSize)
			node10.Position = UDim2.new(16 / parentSize.X, 0, 1 + -74 / parentSize.Y, 0)
		end,
	})

	local node11 = Runtime.managed(Instance.new("TextLabel"))
	node11.Name = "text_11"
	node11.Text = "HULL"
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
			node11.Size = UDim2.new(40 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node11,
		update = function(parentSize)
			node11.Position = UDim2.new(16 / parentSize.X, 0, 1 + -38 / parentSize.Y, 0)
		end,
	})

	local node12 = Runtime.managed(Instance.new("Frame"))
	node12.Name = "frame_12"
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "e12")
	local corner_node12 = Runtime.managed(Instance.new("UICorner"))
	corner_node12.CornerRadius = UDim.new(0, 0)
	corner_node12.Parent = node12
	node12.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node12,
		update = function(parentSize)
			node12.Position = UDim2.new(16 / parentSize.X, 0, 1 + -54 / parentSize.Y, 0)
		end,
	})

	local node13 = Runtime.managed(Instance.new("Frame"))
	node13.Name = "frame_13"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "e13")
	local corner_node13 = Runtime.managed(Instance.new("UICorner"))
	corner_node13.CornerRadius = UDim.new(0, 0)
	corner_node13.Parent = node13
	node13.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node13,
		update = function(parentSize)
			node13.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node13,
		update = function(parentSize)
			node13.Position = UDim2.new(16 / parentSize.X, 0, 1 + -20 / parentSize.Y, 0)
		end,
	})

	local node14 = Runtime.managed(Instance.new("Frame"))
	node14.Name = "frame_14"
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "e14")
	local corner_node14 = Runtime.managed(Instance.new("UICorner"))
	corner_node14.CornerRadius = UDim.new(0, 0)
	corner_node14.Parent = node14
	node14.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node14,
		update = function(parentSize)
			node14.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node14,
		update = function(parentSize)
			node14.Position = UDim2.new(33 / parentSize.X, 0, 1 + -54 / parentSize.Y, 0)
		end,
	})

	local node15 = Runtime.managed(Instance.new("Frame"))
	node15.Name = "frame_15"
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "e15")
	local corner_node15 = Runtime.managed(Instance.new("UICorner"))
	corner_node15.CornerRadius = UDim.new(0, 0)
	corner_node15.Parent = node15
	node15.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node15,
		update = function(parentSize)
			node15.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node15,
		update = function(parentSize)
			node15.Position = UDim2.new(33 / parentSize.X, 0, 1 + -20 / parentSize.Y, 0)
		end,
	})

	local node16 = Runtime.managed(Instance.new("Frame"))
	node16.Name = "frame_16"
	CollectionService:AddTag(node16, "LumlBase")
	CollectionService:AddTag(node16, "e16")
	local corner_node16 = Runtime.managed(Instance.new("UICorner"))
	corner_node16.CornerRadius = UDim.new(0, 0)
	corner_node16.Parent = node16
	node16.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node16,
		update = function(parentSize)
			node16.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node16,
		update = function(parentSize)
			node16.Position = UDim2.new(50 / parentSize.X, 0, 1 + -54 / parentSize.Y, 0)
		end,
	})

	local node17 = Runtime.managed(Instance.new("Frame"))
	node17.Name = "frame_17"
	CollectionService:AddTag(node17, "LumlBase")
	CollectionService:AddTag(node17, "e17")
	local corner_node17 = Runtime.managed(Instance.new("UICorner"))
	corner_node17.CornerRadius = UDim.new(0, 0)
	corner_node17.Parent = node17
	node17.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node17,
		update = function(parentSize)
			node17.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node17,
		update = function(parentSize)
			node17.Position = UDim2.new(50 / parentSize.X, 0, 1 + -20 / parentSize.Y, 0)
		end,
	})

	local node18 = Runtime.managed(Instance.new("Frame"))
	node18.Name = "frame_18"
	CollectionService:AddTag(node18, "LumlBase")
	CollectionService:AddTag(node18, "e18")
	local corner_node18 = Runtime.managed(Instance.new("UICorner"))
	corner_node18.CornerRadius = UDim.new(0, 0)
	corner_node18.Parent = node18
	node18.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node18,
		update = function(parentSize)
			node18.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node18,
		update = function(parentSize)
			node18.Position = UDim2.new(67 / parentSize.X, 0, 1 + -54 / parentSize.Y, 0)
		end,
	})

	local node19 = Runtime.managed(Instance.new("Frame"))
	node19.Name = "frame_19"
	CollectionService:AddTag(node19, "LumlBase")
	CollectionService:AddTag(node19, "e19")
	local corner_node19 = Runtime.managed(Instance.new("UICorner"))
	corner_node19.CornerRadius = UDim.new(0, 0)
	corner_node19.Parent = node19
	node19.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node19,
		update = function(parentSize)
			node19.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node19,
		update = function(parentSize)
			node19.Position = UDim2.new(67 / parentSize.X, 0, 1 + -20 / parentSize.Y, 0)
		end,
	})

	local node20 = Runtime.managed(Instance.new("Frame"))
	node20.Name = "frame_20"
	CollectionService:AddTag(node20, "LumlBase")
	CollectionService:AddTag(node20, "e20")
	local corner_node20 = Runtime.managed(Instance.new("UICorner"))
	corner_node20.CornerRadius = UDim.new(0, 0)
	corner_node20.Parent = node20
	node20.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node20,
		update = function(parentSize)
			node20.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node20,
		update = function(parentSize)
			node20.Position = UDim2.new(84 / parentSize.X, 0, 1 + -54 / parentSize.Y, 0)
		end,
	})

	local node21 = Runtime.managed(Instance.new("Frame"))
	node21.Name = "frame_21"
	CollectionService:AddTag(node21, "LumlBase")
	CollectionService:AddTag(node21, "e21")
	local corner_node21 = Runtime.managed(Instance.new("UICorner"))
	corner_node21.CornerRadius = UDim.new(0, 0)
	corner_node21.Parent = node21
	node21.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node21,
		update = function(parentSize)
			node21.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node21,
		update = function(parentSize)
			node21.Position = UDim2.new(84 / parentSize.X, 0, 1 + -20 / parentSize.Y, 0)
		end,
	})

	local node22 = Runtime.managed(Instance.new("Frame"))
	node22.Name = "frame_22"
	CollectionService:AddTag(node22, "LumlBase")
	CollectionService:AddTag(node22, "e22")
	local corner_node22 = Runtime.managed(Instance.new("UICorner"))
	corner_node22.CornerRadius = UDim.new(0, 0)
	corner_node22.Parent = node22
	node22.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node22,
		update = function(parentSize)
			node22.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node22,
		update = function(parentSize)
			node22.Position = UDim2.new(101 / parentSize.X, 0, 1 + -54 / parentSize.Y, 0)
		end,
	})

	local node23 = Runtime.managed(Instance.new("Frame"))
	node23.Name = "frame_23"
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
			node23.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node23,
		update = function(parentSize)
			node23.Position = UDim2.new(101 / parentSize.X, 0, 1 + -20 / parentSize.Y, 0)
		end,
	})

	local node24 = Runtime.managed(Instance.new("Frame"))
	node24.Name = "frame_24"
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
			node24.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node24,
		update = function(parentSize)
			node24.Position = UDim2.new(118 / parentSize.X, 0, 1 + -54 / parentSize.Y, 0)
		end,
	})

	local node25 = Runtime.managed(Instance.new("Frame"))
	node25.Name = "frame_25"
	CollectionService:AddTag(node25, "LumlBase")
	CollectionService:AddTag(node25, "e25")
	local corner_node25 = Runtime.managed(Instance.new("UICorner"))
	corner_node25.CornerRadius = UDim.new(0, 0)
	corner_node25.Parent = node25
	node25.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node25,
		update = function(parentSize)
			node25.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node25,
		update = function(parentSize)
			node25.Position = UDim2.new(118 / parentSize.X, 0, 1 + -20 / parentSize.Y, 0)
		end,
	})

	local node26 = Runtime.managed(Instance.new("Frame"))
	node26.Name = "frame_26"
	CollectionService:AddTag(node26, "LumlBase")
	CollectionService:AddTag(node26, "e26")
	local corner_node26 = Runtime.managed(Instance.new("UICorner"))
	corner_node26.CornerRadius = UDim.new(0, 0)
	corner_node26.Parent = node26
	node26.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node26,
		update = function(parentSize)
			node26.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node26,
		update = function(parentSize)
			node26.Position = UDim2.new(135 / parentSize.X, 0, 1 + -54 / parentSize.Y, 0)
		end,
	})

	local node27 = Runtime.managed(Instance.new("Frame"))
	node27.Name = "frame_27"
	CollectionService:AddTag(node27, "LumlBase")
	CollectionService:AddTag(node27, "e27")
	local corner_node27 = Runtime.managed(Instance.new("UICorner"))
	corner_node27.CornerRadius = UDim.new(0, 0)
	corner_node27.Parent = node27
	node27.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node27,
		update = function(parentSize)
			node27.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node27,
		update = function(parentSize)
			node27.Position = UDim2.new(135 / parentSize.X, 0, 1 + -20 / parentSize.Y, 0)
		end,
	})

	local node28 = Runtime.managed(Instance.new("Frame"))
	node28.Name = "frame_28"
	CollectionService:AddTag(node28, "LumlBase")
	CollectionService:AddTag(node28, "e28")
	local corner_node28 = Runtime.managed(Instance.new("UICorner"))
	corner_node28.CornerRadius = UDim.new(0, 0)
	corner_node28.Parent = node28
	node28.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node28,
		update = function(parentSize)
			node28.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node28,
		update = function(parentSize)
			node28.Position = UDim2.new(152 / parentSize.X, 0, 1 + -54 / parentSize.Y, 0)
		end,
	})

	local node29 = Runtime.managed(Instance.new("Frame"))
	node29.Name = "frame_29"
	CollectionService:AddTag(node29, "LumlBase")
	CollectionService:AddTag(node29, "e29")
	local corner_node29 = Runtime.managed(Instance.new("UICorner"))
	corner_node29.CornerRadius = UDim.new(0, 0)
	corner_node29.Parent = node29
	node29.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node29,
		update = function(parentSize)
			node29.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node29,
		update = function(parentSize)
			node29.Position = UDim2.new(152 / parentSize.X, 0, 1 + -20 / parentSize.Y, 0)
		end,
	})

	local node30 = Runtime.managed(Instance.new("Frame"))
	node30.Name = "frame_30"
	CollectionService:AddTag(node30, "LumlBase")
	CollectionService:AddTag(node30, "e30")
	local corner_node30 = Runtime.managed(Instance.new("UICorner"))
	corner_node30.CornerRadius = UDim.new(0, 0)
	corner_node30.Parent = node30
	node30.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node30,
		update = function(parentSize)
			node30.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node30,
		update = function(parentSize)
			node30.Position = UDim2.new(169 / parentSize.X, 0, 1 + -54 / parentSize.Y, 0)
		end,
	})

	local node31 = Runtime.managed(Instance.new("Frame"))
	node31.Name = "frame_31"
	CollectionService:AddTag(node31, "LumlBase")
	CollectionService:AddTag(node31, "e31")
	local corner_node31 = Runtime.managed(Instance.new("UICorner"))
	corner_node31.CornerRadius = UDim.new(0, 0)
	corner_node31.Parent = node31
	node31.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node31,
		update = function(parentSize)
			node31.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node31,
		update = function(parentSize)
			node31.Position = UDim2.new(169 / parentSize.X, 0, 1 + -20 / parentSize.Y, 0)
		end,
	})

	local node32 = Runtime.managed(Instance.new("Frame"))
	node32.Name = "frame_32"
	CollectionService:AddTag(node32, "LumlBase")
	CollectionService:AddTag(node32, "e32")
	local corner_node32 = Runtime.managed(Instance.new("UICorner"))
	corner_node32.CornerRadius = UDim.new(0, 0)
	corner_node32.Parent = node32
	node32.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node32,
		update = function(parentSize)
			node32.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node32,
		update = function(parentSize)
			node32.Position = UDim2.new(186 / parentSize.X, 0, 1 + -54 / parentSize.Y, 0)
		end,
	})

	local node33 = Runtime.managed(Instance.new("Frame"))
	node33.Name = "frame_33"
	CollectionService:AddTag(node33, "LumlBase")
	CollectionService:AddTag(node33, "e33")
	local corner_node33 = Runtime.managed(Instance.new("UICorner"))
	corner_node33.CornerRadius = UDim.new(0, 0)
	corner_node33.Parent = node33
	node33.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node33,
		update = function(parentSize)
			node33.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node33,
		update = function(parentSize)
			node33.Position = UDim2.new(186 / parentSize.X, 0, 1 + -20 / parentSize.Y, 0)
		end,
	})

	local node34 = Runtime.managed(Instance.new("Frame"))
	node34.Name = "frame_34"
	CollectionService:AddTag(node34, "LumlBase")
	CollectionService:AddTag(node34, "e34")
	local corner_node34 = Runtime.managed(Instance.new("UICorner"))
	corner_node34.CornerRadius = UDim.new(0, 0)
	corner_node34.Parent = node34
	node34.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node34,
		update = function(parentSize)
			node34.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node34,
		update = function(parentSize)
			node34.Position = UDim2.new(203 / parentSize.X, 0, 1 + -54 / parentSize.Y, 0)
		end,
	})

	local node35 = Runtime.managed(Instance.new("Frame"))
	node35.Name = "frame_35"
	CollectionService:AddTag(node35, "LumlBase")
	CollectionService:AddTag(node35, "e35")
	local corner_node35 = Runtime.managed(Instance.new("UICorner"))
	corner_node35.CornerRadius = UDim.new(0, 0)
	corner_node35.Parent = node35
	node35.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node35,
		update = function(parentSize)
			node35.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node35,
		update = function(parentSize)
			node35.Position = UDim2.new(203 / parentSize.X, 0, 1 + -20 / parentSize.Y, 0)
		end,
	})

	local node36 = Runtime.managed(Instance.new("Frame"))
	node36.Name = "frame_36"
	CollectionService:AddTag(node36, "LumlBase")
	CollectionService:AddTag(node36, "e36")
	local corner_node36 = Runtime.managed(Instance.new("UICorner"))
	corner_node36.CornerRadius = UDim.new(0, 0)
	corner_node36.Parent = node36
	node36.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node36,
		update = function(parentSize)
			node36.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node36,
		update = function(parentSize)
			node36.Position = UDim2.new(220 / parentSize.X, 0, 1 + -54 / parentSize.Y, 0)
		end,
	})

	local node37 = Runtime.managed(Instance.new("Frame"))
	node37.Name = "frame_37"
	CollectionService:AddTag(node37, "LumlBase")
	CollectionService:AddTag(node37, "e37")
	local corner_node37 = Runtime.managed(Instance.new("UICorner"))
	corner_node37.CornerRadius = UDim.new(0, 0)
	corner_node37.Parent = node37
	node37.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node37,
		update = function(parentSize)
			node37.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node37,
		update = function(parentSize)
			node37.Position = UDim2.new(220 / parentSize.X, 0, 1 + -20 / parentSize.Y, 0)
		end,
	})

	local node38 = Runtime.managed(Instance.new("Frame"))
	node38.Name = "frame_38"
	CollectionService:AddTag(node38, "LumlBase")
	CollectionService:AddTag(node38, "e38")
	local corner_node38 = Runtime.managed(Instance.new("UICorner"))
	corner_node38.CornerRadius = UDim.new(0, 0)
	corner_node38.Parent = node38
	node38.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node38,
		update = function(parentSize)
			node38.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node38,
		update = function(parentSize)
			node38.Position = UDim2.new(237 / parentSize.X, 0, 1 + -54 / parentSize.Y, 0)
		end,
	})

	local node39 = Runtime.managed(Instance.new("Frame"))
	node39.Name = "frame_39"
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
			node39.Size = UDim2.new(13 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node39,
		update = function(parentSize)
			node39.Position = UDim2.new(237 / parentSize.X, 0, 1 + -20 / parentSize.Y, 0)
		end,
	})

	local node40 = Runtime.managed(Instance.new("TextButton"))
	node40.Name = "act_w0"
	node40.Text = "1  PULSE"
	CollectionService:AddTag(node40, "LumlBase")
	CollectionService:AddTag(node40, "e40")
	local corner_node40 = Runtime.managed(Instance.new("UICorner"))
	corner_node40.CornerRadius = UDim.new(0, 0)
	corner_node40.Parent = node40
	node40.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node40,
		update = function(parentSize)
			node40.Size = UDim2.new(110 / parentSize.X, 0, 58 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node40,
		update = function(parentSize)
			node40.Position = UDim2.new(1 + -126 / parentSize.X, 0, 200 / parentSize.Y, 0)
		end,
	})

	local node41 = Runtime.managed(Instance.new("TextButton"))
	node41.Name = "act_w1"
	node41.Text = "2  RAIL"
	CollectionService:AddTag(node41, "LumlBase")
	CollectionService:AddTag(node41, "e41")
	local corner_node41 = Runtime.managed(Instance.new("UICorner"))
	corner_node41.CornerRadius = UDim.new(0, 0)
	corner_node41.Parent = node41
	node41.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node41,
		update = function(parentSize)
			node41.Size = UDim2.new(110 / parentSize.X, 0, 58 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node41,
		update = function(parentSize)
			node41.Position = UDim2.new(1 + -126 / parentSize.X, 0, 266 / parentSize.Y, 0)
		end,
	})

	local node42 = Runtime.managed(Instance.new("TextButton"))
	node42.Name = "act_w2"
	node42.Text = "3  DRONE"
	CollectionService:AddTag(node42, "LumlBase")
	CollectionService:AddTag(node42, "e42")
	local corner_node42 = Runtime.managed(Instance.new("UICorner"))
	corner_node42.CornerRadius = UDim.new(0, 0)
	corner_node42.Parent = node42
	node42.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node42,
		update = function(parentSize)
			node42.Size = UDim2.new(110 / parentSize.X, 0, 58 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node42,
		update = function(parentSize)
			node42.Position = UDim2.new(1 + -126 / parentSize.X, 0, 332 / parentSize.Y, 0)
		end,
	})

	local node43 = Runtime.managed(Instance.new("TextButton"))
	node43.Name = "act_w3"
	node43.Text = "4  EMP"
	CollectionService:AddTag(node43, "LumlBase")
	CollectionService:AddTag(node43, "e43")
	local corner_node43 = Runtime.managed(Instance.new("UICorner"))
	corner_node43.CornerRadius = UDim.new(0, 0)
	corner_node43.Parent = node43
	node43.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node43,
		update = function(parentSize)
			node43.Size = UDim2.new(110 / parentSize.X, 0, 58 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node43,
		update = function(parentSize)
			node43.Position = UDim2.new(1 + -126 / parentSize.X, 0, 398 / parentSize.Y, 0)
		end,
	})

	local node44 = Runtime.managed(Instance.new("Frame"))
	node44.Name = "win_shop"
	node44.Visible = false
	CollectionService:AddTag(node44, "LumlBase")
	CollectionService:AddTag(node44, "e72")
	local corner_node44 = Runtime.managed(Instance.new("UICorner"))
	corner_node44.CornerRadius = UDim.new(0, 0)
	corner_node44.Parent = node44
	node44.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node44,
		update = function(parentSize)
			node44.Size = UDim2.new(380 / parentSize.X, 0, 500 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node44,
		update = function(parentSize)
			node44.Position = UDim2.new(1 + -380 / parentSize.X, 0, 0, 0)
		end,
	})

	local node45 = Runtime.managed(Instance.new("TextLabel"))
	node45.Name = "text_45"
	node45.Text = "ARMORY"
	CollectionService:AddTag(node45, "LumlBase")
	CollectionService:AddTag(node45, "e44")
	local corner_node45 = Runtime.managed(Instance.new("UICorner"))
	corner_node45.CornerRadius = UDim.new(0, 0)
	corner_node45.Parent = node45
	node45.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node45,
		update = function(parentSize)
			node45.Size = UDim2.new(200 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node45,
		update = function(parentSize)
			node45.Position = UDim2.new(20 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})

	local node46 = Runtime.managed(Instance.new("TextButton"))
	node46.Name = "close_shop"
	node46.Text = "X"
	CollectionService:AddTag(node46, "LumlBase")
	CollectionService:AddTag(node46, "e45")
	local corner_node46 = Runtime.managed(Instance.new("UICorner"))
	corner_node46.CornerRadius = UDim.new(0, 0)
	corner_node46.Parent = node46
	node46.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node46,
		update = function(parentSize)
			node46.Size = UDim2.new(36 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node46,
		update = function(parentSize)
			node46.Position = UDim2.new(1 + -56 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})

	local node47 = Runtime.managed(Instance.new("Frame"))
	node47.Name = "frame_47"
	CollectionService:AddTag(node47, "LumlBase")
	CollectionService:AddTag(node47, "e46")
	local corner_node47 = Runtime.managed(Instance.new("UICorner"))
	corner_node47.CornerRadius = UDim.new(0, 0)
	corner_node47.Parent = node47
	node47.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node47,
		update = function(parentSize)
			node47.Size = UDim2.new(340 / parentSize.X, 0, 2 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node47,
		update = function(parentSize)
			node47.Position = UDim2.new(20 / parentSize.X, 0, 58 / parentSize.Y, 0)
		end,
	})

	local node48 = Runtime.managed(Instance.new("Frame"))
	node48.Name = "frame_48"
	CollectionService:AddTag(node48, "LumlBase")
	CollectionService:AddTag(node48, "e47")
	local corner_node48 = Runtime.managed(Instance.new("UICorner"))
	corner_node48.CornerRadius = UDim.new(0, 0)
	corner_node48.Parent = node48
	node48.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node48,
		update = function(parentSize)
			node48.Size = UDim2.new(340 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node48,
		update = function(parentSize)
			node48.Position = UDim2.new(20 / parentSize.X, 0, 76 / parentSize.Y, 0)
		end,
	})

	local node49 = Runtime.managed(Instance.new("Frame"))
	node49.Name = "frame_49"
	CollectionService:AddTag(node49, "LumlBase")
	CollectionService:AddTag(node49, "e48")
	local corner_node49 = Runtime.managed(Instance.new("UICorner"))
	corner_node49.CornerRadius = UDim.new(0, 0)
	corner_node49.Parent = node49
	node49.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node49,
		update = function(parentSize)
			node49.Size = UDim2.new(3 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node49,
		update = function(parentSize)
			node49.Position = UDim2.new(20 / parentSize.X, 0, 76 / parentSize.Y, 0)
		end,
	})

	local node50 = Runtime.managed(Instance.new("TextLabel"))
	node50.Name = "text_50"
	node50.Text = "PLASMA CORE"
	CollectionService:AddTag(node50, "LumlBase")
	CollectionService:AddTag(node50, "e49")
	local corner_node50 = Runtime.managed(Instance.new("UICorner"))
	corner_node50.CornerRadius = UDim.new(0, 0)
	corner_node50.Parent = node50
	node50.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node50,
		update = function(parentSize)
			node50.Size = UDim2.new(180 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node50,
		update = function(parentSize)
			node50.Position = UDim2.new(32 / parentSize.X, 0, 80 / parentSize.Y, 0)
		end,
	})

	local node51 = Runtime.managed(Instance.new("TextLabel"))
	node51.Name = "text_51"
	node51.Text = "2400 CR"
	CollectionService:AddTag(node51, "LumlBase")
	CollectionService:AddTag(node51, "e50")
	local corner_node51 = Runtime.managed(Instance.new("UICorner"))
	corner_node51.CornerRadius = UDim.new(0, 0)
	corner_node51.Parent = node51
	node51.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node51,
		update = function(parentSize)
			node51.Size = UDim2.new(180 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node51,
		update = function(parentSize)
			node51.Position = UDim2.new(32 / parentSize.X, 0, 104 / parentSize.Y, 0)
		end,
	})

	local node52 = Runtime.managed(Instance.new("TextButton"))
	node52.Name = "act_shop0"
	node52.Text = "BUY"
	CollectionService:AddTag(node52, "LumlBase")
	CollectionService:AddTag(node52, "e51")
	local corner_node52 = Runtime.managed(Instance.new("UICorner"))
	corner_node52.CornerRadius = UDim.new(0, 0)
	corner_node52.Parent = node52
	node52.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node52,
		update = function(parentSize)
			node52.Size = UDim2.new(100 / parentSize.X, 0, 32 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node52,
		update = function(parentSize)
			node52.Position = UDim2.new(250 / parentSize.X, 0, 86 / parentSize.Y, 0)
		end,
	})

	local node53 = Runtime.managed(Instance.new("Frame"))
	node53.Name = "frame_53"
	CollectionService:AddTag(node53, "LumlBase")
	CollectionService:AddTag(node53, "e52")
	local corner_node53 = Runtime.managed(Instance.new("UICorner"))
	corner_node53.CornerRadius = UDim.new(0, 0)
	corner_node53.Parent = node53
	node53.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node53,
		update = function(parentSize)
			node53.Size = UDim2.new(340 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node53,
		update = function(parentSize)
			node53.Position = UDim2.new(20 / parentSize.X, 0, 138 / parentSize.Y, 0)
		end,
	})

	local node54 = Runtime.managed(Instance.new("Frame"))
	node54.Name = "frame_54"
	CollectionService:AddTag(node54, "LumlBase")
	CollectionService:AddTag(node54, "e53")
	local corner_node54 = Runtime.managed(Instance.new("UICorner"))
	corner_node54.CornerRadius = UDim.new(0, 0)
	corner_node54.Parent = node54
	node54.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node54,
		update = function(parentSize)
			node54.Size = UDim2.new(3 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node54,
		update = function(parentSize)
			node54.Position = UDim2.new(20 / parentSize.X, 0, 138 / parentSize.Y, 0)
		end,
	})

	local node55 = Runtime.managed(Instance.new("TextLabel"))
	node55.Name = "text_55"
	node55.Text = "ION BOOSTER"
	CollectionService:AddTag(node55, "LumlBase")
	CollectionService:AddTag(node55, "e54")
	local corner_node55 = Runtime.managed(Instance.new("UICorner"))
	corner_node55.CornerRadius = UDim.new(0, 0)
	corner_node55.Parent = node55
	node55.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node55,
		update = function(parentSize)
			node55.Size = UDim2.new(180 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node55,
		update = function(parentSize)
			node55.Position = UDim2.new(32 / parentSize.X, 0, 142 / parentSize.Y, 0)
		end,
	})

	local node56 = Runtime.managed(Instance.new("TextLabel"))
	node56.Name = "text_56"
	node56.Text = "1800 CR"
	CollectionService:AddTag(node56, "LumlBase")
	CollectionService:AddTag(node56, "e55")
	local corner_node56 = Runtime.managed(Instance.new("UICorner"))
	corner_node56.CornerRadius = UDim.new(0, 0)
	corner_node56.Parent = node56
	node56.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node56,
		update = function(parentSize)
			node56.Size = UDim2.new(180 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node56,
		update = function(parentSize)
			node56.Position = UDim2.new(32 / parentSize.X, 0, 166 / parentSize.Y, 0)
		end,
	})

	local node57 = Runtime.managed(Instance.new("TextButton"))
	node57.Name = "act_shop1"
	node57.Text = "BUY"
	CollectionService:AddTag(node57, "LumlBase")
	CollectionService:AddTag(node57, "e56")
	local corner_node57 = Runtime.managed(Instance.new("UICorner"))
	corner_node57.CornerRadius = UDim.new(0, 0)
	corner_node57.Parent = node57
	node57.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node57,
		update = function(parentSize)
			node57.Size = UDim2.new(100 / parentSize.X, 0, 32 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node57,
		update = function(parentSize)
			node57.Position = UDim2.new(250 / parentSize.X, 0, 148 / parentSize.Y, 0)
		end,
	})

	local node58 = Runtime.managed(Instance.new("Frame"))
	node58.Name = "frame_58"
	CollectionService:AddTag(node58, "LumlBase")
	CollectionService:AddTag(node58, "e57")
	local corner_node58 = Runtime.managed(Instance.new("UICorner"))
	corner_node58.CornerRadius = UDim.new(0, 0)
	corner_node58.Parent = node58
	node58.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node58,
		update = function(parentSize)
			node58.Size = UDim2.new(340 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node58,
		update = function(parentSize)
			node58.Position = UDim2.new(20 / parentSize.X, 0, 200 / parentSize.Y, 0)
		end,
	})

	local node59 = Runtime.managed(Instance.new("Frame"))
	node59.Name = "frame_59"
	CollectionService:AddTag(node59, "LumlBase")
	CollectionService:AddTag(node59, "e58")
	local corner_node59 = Runtime.managed(Instance.new("UICorner"))
	corner_node59.CornerRadius = UDim.new(0, 0)
	corner_node59.Parent = node59
	node59.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node59,
		update = function(parentSize)
			node59.Size = UDim2.new(3 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node59,
		update = function(parentSize)
			node59.Position = UDim2.new(20 / parentSize.X, 0, 200 / parentSize.Y, 0)
		end,
	})

	local node60 = Runtime.managed(Instance.new("TextLabel"))
	node60.Name = "text_60"
	node60.Text = "GHOST SKIN"
	CollectionService:AddTag(node60, "LumlBase")
	CollectionService:AddTag(node60, "e59")
	local corner_node60 = Runtime.managed(Instance.new("UICorner"))
	corner_node60.CornerRadius = UDim.new(0, 0)
	corner_node60.Parent = node60
	node60.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node60,
		update = function(parentSize)
			node60.Size = UDim2.new(180 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node60,
		update = function(parentSize)
			node60.Position = UDim2.new(32 / parentSize.X, 0, 204 / parentSize.Y, 0)
		end,
	})

	local node61 = Runtime.managed(Instance.new("TextLabel"))
	node61.Name = "text_61"
	node61.Text = "5200 CR"
	CollectionService:AddTag(node61, "LumlBase")
	CollectionService:AddTag(node61, "e60")
	local corner_node61 = Runtime.managed(Instance.new("UICorner"))
	corner_node61.CornerRadius = UDim.new(0, 0)
	corner_node61.Parent = node61
	node61.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node61,
		update = function(parentSize)
			node61.Size = UDim2.new(180 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node61,
		update = function(parentSize)
			node61.Position = UDim2.new(32 / parentSize.X, 0, 228 / parentSize.Y, 0)
		end,
	})

	local node62 = Runtime.managed(Instance.new("TextButton"))
	node62.Name = "act_shop2"
	node62.Text = "BUY"
	CollectionService:AddTag(node62, "LumlBase")
	CollectionService:AddTag(node62, "e61")
	local corner_node62 = Runtime.managed(Instance.new("UICorner"))
	corner_node62.CornerRadius = UDim.new(0, 0)
	corner_node62.Parent = node62
	node62.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node62,
		update = function(parentSize)
			node62.Size = UDim2.new(100 / parentSize.X, 0, 32 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node62,
		update = function(parentSize)
			node62.Position = UDim2.new(250 / parentSize.X, 0, 210 / parentSize.Y, 0)
		end,
	})

	local node63 = Runtime.managed(Instance.new("Frame"))
	node63.Name = "frame_63"
	CollectionService:AddTag(node63, "LumlBase")
	CollectionService:AddTag(node63, "e62")
	local corner_node63 = Runtime.managed(Instance.new("UICorner"))
	corner_node63.CornerRadius = UDim.new(0, 0)
	corner_node63.Parent = node63
	node63.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node63,
		update = function(parentSize)
			node63.Size = UDim2.new(340 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node63,
		update = function(parentSize)
			node63.Position = UDim2.new(20 / parentSize.X, 0, 262 / parentSize.Y, 0)
		end,
	})

	local node64 = Runtime.managed(Instance.new("Frame"))
	node64.Name = "frame_64"
	CollectionService:AddTag(node64, "LumlBase")
	CollectionService:AddTag(node64, "e63")
	local corner_node64 = Runtime.managed(Instance.new("UICorner"))
	corner_node64.CornerRadius = UDim.new(0, 0)
	corner_node64.Parent = node64
	node64.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node64,
		update = function(parentSize)
			node64.Size = UDim2.new(3 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node64,
		update = function(parentSize)
			node64.Position = UDim2.new(20 / parentSize.X, 0, 262 / parentSize.Y, 0)
		end,
	})

	local node65 = Runtime.managed(Instance.new("TextLabel"))
	node65.Name = "text_65"
	node65.Text = "NANO KIT"
	CollectionService:AddTag(node65, "LumlBase")
	CollectionService:AddTag(node65, "e64")
	local corner_node65 = Runtime.managed(Instance.new("UICorner"))
	corner_node65.CornerRadius = UDim.new(0, 0)
	corner_node65.Parent = node65
	node65.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node65,
		update = function(parentSize)
			node65.Size = UDim2.new(180 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node65,
		update = function(parentSize)
			node65.Position = UDim2.new(32 / parentSize.X, 0, 266 / parentSize.Y, 0)
		end,
	})

	local node66 = Runtime.managed(Instance.new("TextLabel"))
	node66.Name = "text_66"
	node66.Text = "650 CR"
	CollectionService:AddTag(node66, "LumlBase")
	CollectionService:AddTag(node66, "e65")
	local corner_node66 = Runtime.managed(Instance.new("UICorner"))
	corner_node66.CornerRadius = UDim.new(0, 0)
	corner_node66.Parent = node66
	node66.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node66,
		update = function(parentSize)
			node66.Size = UDim2.new(180 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node66,
		update = function(parentSize)
			node66.Position = UDim2.new(32 / parentSize.X, 0, 290 / parentSize.Y, 0)
		end,
	})

	local node67 = Runtime.managed(Instance.new("TextButton"))
	node67.Name = "act_shop3"
	node67.Text = "BUY"
	CollectionService:AddTag(node67, "LumlBase")
	CollectionService:AddTag(node67, "e66")
	local corner_node67 = Runtime.managed(Instance.new("UICorner"))
	corner_node67.CornerRadius = UDim.new(0, 0)
	corner_node67.Parent = node67
	node67.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node67,
		update = function(parentSize)
			node67.Size = UDim2.new(100 / parentSize.X, 0, 32 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node67,
		update = function(parentSize)
			node67.Position = UDim2.new(250 / parentSize.X, 0, 272 / parentSize.Y, 0)
		end,
	})

	local node68 = Runtime.managed(Instance.new("Frame"))
	node68.Name = "frame_68"
	CollectionService:AddTag(node68, "LumlBase")
	CollectionService:AddTag(node68, "e67")
	local corner_node68 = Runtime.managed(Instance.new("UICorner"))
	corner_node68.CornerRadius = UDim.new(0, 0)
	corner_node68.Parent = node68
	node68.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node68,
		update = function(parentSize)
			node68.Size = UDim2.new(340 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node68,
		update = function(parentSize)
			node68.Position = UDim2.new(20 / parentSize.X, 0, 324 / parentSize.Y, 0)
		end,
	})

	local node69 = Runtime.managed(Instance.new("Frame"))
	node69.Name = "frame_69"
	CollectionService:AddTag(node69, "LumlBase")
	CollectionService:AddTag(node69, "e68")
	local corner_node69 = Runtime.managed(Instance.new("UICorner"))
	corner_node69.CornerRadius = UDim.new(0, 0)
	corner_node69.Parent = node69
	node69.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node69,
		update = function(parentSize)
			node69.Size = UDim2.new(3 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node69,
		update = function(parentSize)
			node69.Position = UDim2.new(20 / parentSize.X, 0, 324 / parentSize.Y, 0)
		end,
	})

	local node70 = Runtime.managed(Instance.new("TextLabel"))
	node70.Name = "text_70"
	node70.Text = "VOID LENS"
	CollectionService:AddTag(node70, "LumlBase")
	CollectionService:AddTag(node70, "e69")
	local corner_node70 = Runtime.managed(Instance.new("UICorner"))
	corner_node70.CornerRadius = UDim.new(0, 0)
	corner_node70.Parent = node70
	node70.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node70,
		update = function(parentSize)
			node70.Size = UDim2.new(180 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node70,
		update = function(parentSize)
			node70.Position = UDim2.new(32 / parentSize.X, 0, 328 / parentSize.Y, 0)
		end,
	})

	local node71 = Runtime.managed(Instance.new("TextLabel"))
	node71.Name = "text_71"
	node71.Text = "9900 CR"
	CollectionService:AddTag(node71, "LumlBase")
	CollectionService:AddTag(node71, "e70")
	local corner_node71 = Runtime.managed(Instance.new("UICorner"))
	corner_node71.CornerRadius = UDim.new(0, 0)
	corner_node71.Parent = node71
	node71.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node71,
		update = function(parentSize)
			node71.Size = UDim2.new(180 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node71,
		update = function(parentSize)
			node71.Position = UDim2.new(32 / parentSize.X, 0, 352 / parentSize.Y, 0)
		end,
	})

	local node72 = Runtime.managed(Instance.new("TextButton"))
	node72.Name = "act_shop4"
	node72.Text = "BUY"
	CollectionService:AddTag(node72, "LumlBase")
	CollectionService:AddTag(node72, "e71")
	local corner_node72 = Runtime.managed(Instance.new("UICorner"))
	corner_node72.CornerRadius = UDim.new(0, 0)
	corner_node72.Parent = node72
	node72.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node72,
		update = function(parentSize)
			node72.Size = UDim2.new(100 / parentSize.X, 0, 32 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node72,
		update = function(parentSize)
			node72.Position = UDim2.new(250 / parentSize.X, 0, 334 / parentSize.Y, 0)
		end,
	})

	local node73 = Runtime.managed(Instance.new("Frame"))
	node73.Name = "win_bag"
	node73.Visible = false
	CollectionService:AddTag(node73, "LumlBase")
	CollectionService:AddTag(node73, "e101")
	local corner_node73 = Runtime.managed(Instance.new("UICorner"))
	corner_node73.CornerRadius = UDim.new(0, 0)
	corner_node73.Parent = node73
	node73.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node73,
		update = function(parentSize)
			node73.Size = UDim2.new(380 / parentSize.X, 0, 500 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node73,
		update = function(parentSize)
			node73.Position = UDim2.new(1 + -380 / parentSize.X, 0, 0, 0)
		end,
	})

	local node74 = Runtime.managed(Instance.new("TextLabel"))
	node74.Name = "text_74"
	node74.Text = "LOADOUT"
	CollectionService:AddTag(node74, "LumlBase")
	CollectionService:AddTag(node74, "e73")
	local corner_node74 = Runtime.managed(Instance.new("UICorner"))
	corner_node74.CornerRadius = UDim.new(0, 0)
	corner_node74.Parent = node74
	node74.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node74,
		update = function(parentSize)
			node74.Size = UDim2.new(200 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node74,
		update = function(parentSize)
			node74.Position = UDim2.new(20 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})

	local node75 = Runtime.managed(Instance.new("TextButton"))
	node75.Name = "close_bag"
	node75.Text = "X"
	CollectionService:AddTag(node75, "LumlBase")
	CollectionService:AddTag(node75, "e74")
	local corner_node75 = Runtime.managed(Instance.new("UICorner"))
	corner_node75.CornerRadius = UDim.new(0, 0)
	corner_node75.Parent = node75
	node75.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node75,
		update = function(parentSize)
			node75.Size = UDim2.new(36 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node75,
		update = function(parentSize)
			node75.Position = UDim2.new(1 + -56 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})

	local node76 = Runtime.managed(Instance.new("Frame"))
	node76.Name = "frame_76"
	CollectionService:AddTag(node76, "LumlBase")
	CollectionService:AddTag(node76, "e75")
	local corner_node76 = Runtime.managed(Instance.new("UICorner"))
	corner_node76.CornerRadius = UDim.new(0, 0)
	corner_node76.Parent = node76
	node76.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node76,
		update = function(parentSize)
			node76.Size = UDim2.new(340 / parentSize.X, 0, 2 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node76,
		update = function(parentSize)
			node76.Position = UDim2.new(20 / parentSize.X, 0, 58 / parentSize.Y, 0)
		end,
	})

	local node77 = Runtime.managed(Instance.new("Frame"))
	node77.Name = "frame_77"
	CollectionService:AddTag(node77, "LumlBase")
	CollectionService:AddTag(node77, "e76")
	local corner_node77 = Runtime.managed(Instance.new("UICorner"))
	corner_node77.CornerRadius = UDim.new(0, 0)
	corner_node77.Parent = node77
	node77.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node77,
		update = function(parentSize)
			node77.Size = UDim2.new(340 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node77,
		update = function(parentSize)
			node77.Position = UDim2.new(20 / parentSize.X, 0, 76 / parentSize.Y, 0)
		end,
	})

	local node78 = Runtime.managed(Instance.new("Frame"))
	node78.Name = "frame_78"
	CollectionService:AddTag(node78, "LumlBase")
	CollectionService:AddTag(node78, "e77")
	local corner_node78 = Runtime.managed(Instance.new("UICorner"))
	corner_node78.CornerRadius = UDim.new(0, 0)
	corner_node78.Parent = node78
	node78.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node78,
		update = function(parentSize)
			node78.Size = UDim2.new(3 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node78,
		update = function(parentSize)
			node78.Position = UDim2.new(20 / parentSize.X, 0, 76 / parentSize.Y, 0)
		end,
	})

	local node79 = Runtime.managed(Instance.new("TextLabel"))
	node79.Name = "text_79"
	node79.Text = "PULSE RIFLE"
	CollectionService:AddTag(node79, "LumlBase")
	CollectionService:AddTag(node79, "e78")
	local corner_node79 = Runtime.managed(Instance.new("UICorner"))
	corner_node79.CornerRadius = UDim.new(0, 0)
	corner_node79.Parent = node79
	node79.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node79,
		update = function(parentSize)
			node79.Size = UDim2.new(180 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node79,
		update = function(parentSize)
			node79.Position = UDim2.new(32 / parentSize.X, 0, 80 / parentSize.Y, 0)
		end,
	})

	local node80 = Runtime.managed(Instance.new("TextLabel"))
	node80.Name = "text_80"
	node80.Text = "LV 7"
	CollectionService:AddTag(node80, "LumlBase")
	CollectionService:AddTag(node80, "e79")
	local corner_node80 = Runtime.managed(Instance.new("UICorner"))
	corner_node80.CornerRadius = UDim.new(0, 0)
	corner_node80.Parent = node80
	node80.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node80,
		update = function(parentSize)
			node80.Size = UDim2.new(180 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node80,
		update = function(parentSize)
			node80.Position = UDim2.new(32 / parentSize.X, 0, 104 / parentSize.Y, 0)
		end,
	})

	local node81 = Runtime.managed(Instance.new("TextButton"))
	node81.Name = "act_bag0"
	node81.Text = "EQUIP"
	CollectionService:AddTag(node81, "LumlBase")
	CollectionService:AddTag(node81, "e80")
	local corner_node81 = Runtime.managed(Instance.new("UICorner"))
	corner_node81.CornerRadius = UDim.new(0, 0)
	corner_node81.Parent = node81
	node81.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node81,
		update = function(parentSize)
			node81.Size = UDim2.new(100 / parentSize.X, 0, 32 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node81,
		update = function(parentSize)
			node81.Position = UDim2.new(250 / parentSize.X, 0, 86 / parentSize.Y, 0)
		end,
	})

	local node82 = Runtime.managed(Instance.new("Frame"))
	node82.Name = "frame_82"
	CollectionService:AddTag(node82, "LumlBase")
	CollectionService:AddTag(node82, "e81")
	local corner_node82 = Runtime.managed(Instance.new("UICorner"))
	corner_node82.CornerRadius = UDim.new(0, 0)
	corner_node82.Parent = node82
	node82.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node82,
		update = function(parentSize)
			node82.Size = UDim2.new(340 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node82,
		update = function(parentSize)
			node82.Position = UDim2.new(20 / parentSize.X, 0, 138 / parentSize.Y, 0)
		end,
	})

	local node83 = Runtime.managed(Instance.new("Frame"))
	node83.Name = "frame_83"
	CollectionService:AddTag(node83, "LumlBase")
	CollectionService:AddTag(node83, "e82")
	local corner_node83 = Runtime.managed(Instance.new("UICorner"))
	corner_node83.CornerRadius = UDim.new(0, 0)
	corner_node83.Parent = node83
	node83.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node83,
		update = function(parentSize)
			node83.Size = UDim2.new(3 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node83,
		update = function(parentSize)
			node83.Position = UDim2.new(20 / parentSize.X, 0, 138 / parentSize.Y, 0)
		end,
	})

	local node84 = Runtime.managed(Instance.new("TextLabel"))
	node84.Name = "text_84"
	node84.Text = "RAIL GUN"
	CollectionService:AddTag(node84, "LumlBase")
	CollectionService:AddTag(node84, "e83")
	local corner_node84 = Runtime.managed(Instance.new("UICorner"))
	corner_node84.CornerRadius = UDim.new(0, 0)
	corner_node84.Parent = node84
	node84.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node84,
		update = function(parentSize)
			node84.Size = UDim2.new(180 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node84,
		update = function(parentSize)
			node84.Position = UDim2.new(32 / parentSize.X, 0, 142 / parentSize.Y, 0)
		end,
	})

	local node85 = Runtime.managed(Instance.new("TextLabel"))
	node85.Name = "text_85"
	node85.Text = "LV 4"
	CollectionService:AddTag(node85, "LumlBase")
	CollectionService:AddTag(node85, "e84")
	local corner_node85 = Runtime.managed(Instance.new("UICorner"))
	corner_node85.CornerRadius = UDim.new(0, 0)
	corner_node85.Parent = node85
	node85.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node85,
		update = function(parentSize)
			node85.Size = UDim2.new(180 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node85,
		update = function(parentSize)
			node85.Position = UDim2.new(32 / parentSize.X, 0, 166 / parentSize.Y, 0)
		end,
	})

	local node86 = Runtime.managed(Instance.new("TextButton"))
	node86.Name = "act_bag1"
	node86.Text = "EQUIP"
	CollectionService:AddTag(node86, "LumlBase")
	CollectionService:AddTag(node86, "e85")
	local corner_node86 = Runtime.managed(Instance.new("UICorner"))
	corner_node86.CornerRadius = UDim.new(0, 0)
	corner_node86.Parent = node86
	node86.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node86,
		update = function(parentSize)
			node86.Size = UDim2.new(100 / parentSize.X, 0, 32 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node86,
		update = function(parentSize)
			node86.Position = UDim2.new(250 / parentSize.X, 0, 148 / parentSize.Y, 0)
		end,
	})

	local node87 = Runtime.managed(Instance.new("Frame"))
	node87.Name = "frame_87"
	CollectionService:AddTag(node87, "LumlBase")
	CollectionService:AddTag(node87, "e86")
	local corner_node87 = Runtime.managed(Instance.new("UICorner"))
	corner_node87.CornerRadius = UDim.new(0, 0)
	corner_node87.Parent = node87
	node87.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node87,
		update = function(parentSize)
			node87.Size = UDim2.new(340 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node87,
		update = function(parentSize)
			node87.Position = UDim2.new(20 / parentSize.X, 0, 200 / parentSize.Y, 0)
		end,
	})

	local node88 = Runtime.managed(Instance.new("Frame"))
	node88.Name = "frame_88"
	CollectionService:AddTag(node88, "LumlBase")
	CollectionService:AddTag(node88, "e87")
	local corner_node88 = Runtime.managed(Instance.new("UICorner"))
	corner_node88.CornerRadius = UDim.new(0, 0)
	corner_node88.Parent = node88
	node88.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node88,
		update = function(parentSize)
			node88.Size = UDim2.new(3 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node88,
		update = function(parentSize)
			node88.Position = UDim2.new(20 / parentSize.X, 0, 200 / parentSize.Y, 0)
		end,
	})

	local node89 = Runtime.managed(Instance.new("TextLabel"))
	node89.Name = "text_89"
	node89.Text = "SCOUT DRONE"
	CollectionService:AddTag(node89, "LumlBase")
	CollectionService:AddTag(node89, "e88")
	local corner_node89 = Runtime.managed(Instance.new("UICorner"))
	corner_node89.CornerRadius = UDim.new(0, 0)
	corner_node89.Parent = node89
	node89.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node89,
		update = function(parentSize)
			node89.Size = UDim2.new(180 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node89,
		update = function(parentSize)
			node89.Position = UDim2.new(32 / parentSize.X, 0, 204 / parentSize.Y, 0)
		end,
	})

	local node90 = Runtime.managed(Instance.new("TextLabel"))
	node90.Name = "text_90"
	node90.Text = "LV 9"
	CollectionService:AddTag(node90, "LumlBase")
	CollectionService:AddTag(node90, "e89")
	local corner_node90 = Runtime.managed(Instance.new("UICorner"))
	corner_node90.CornerRadius = UDim.new(0, 0)
	corner_node90.Parent = node90
	node90.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node90,
		update = function(parentSize)
			node90.Size = UDim2.new(180 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node90,
		update = function(parentSize)
			node90.Position = UDim2.new(32 / parentSize.X, 0, 228 / parentSize.Y, 0)
		end,
	})

	local node91 = Runtime.managed(Instance.new("TextButton"))
	node91.Name = "act_bag2"
	node91.Text = "EQUIP"
	CollectionService:AddTag(node91, "LumlBase")
	CollectionService:AddTag(node91, "e90")
	local corner_node91 = Runtime.managed(Instance.new("UICorner"))
	corner_node91.CornerRadius = UDim.new(0, 0)
	corner_node91.Parent = node91
	node91.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node91,
		update = function(parentSize)
			node91.Size = UDim2.new(100 / parentSize.X, 0, 32 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node91,
		update = function(parentSize)
			node91.Position = UDim2.new(250 / parentSize.X, 0, 210 / parentSize.Y, 0)
		end,
	})

	local node92 = Runtime.managed(Instance.new("Frame"))
	node92.Name = "frame_92"
	CollectionService:AddTag(node92, "LumlBase")
	CollectionService:AddTag(node92, "e91")
	local corner_node92 = Runtime.managed(Instance.new("UICorner"))
	corner_node92.CornerRadius = UDim.new(0, 0)
	corner_node92.Parent = node92
	node92.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node92,
		update = function(parentSize)
			node92.Size = UDim2.new(340 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node92,
		update = function(parentSize)
			node92.Position = UDim2.new(20 / parentSize.X, 0, 262 / parentSize.Y, 0)
		end,
	})

	local node93 = Runtime.managed(Instance.new("Frame"))
	node93.Name = "frame_93"
	CollectionService:AddTag(node93, "LumlBase")
	CollectionService:AddTag(node93, "e92")
	local corner_node93 = Runtime.managed(Instance.new("UICorner"))
	corner_node93.CornerRadius = UDim.new(0, 0)
	corner_node93.Parent = node93
	node93.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node93,
		update = function(parentSize)
			node93.Size = UDim2.new(3 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node93,
		update = function(parentSize)
			node93.Position = UDim2.new(20 / parentSize.X, 0, 262 / parentSize.Y, 0)
		end,
	})

	local node94 = Runtime.managed(Instance.new("TextLabel"))
	node94.Name = "text_94"
	node94.Text = "EMP CHARGE"
	CollectionService:AddTag(node94, "LumlBase")
	CollectionService:AddTag(node94, "e93")
	local corner_node94 = Runtime.managed(Instance.new("UICorner"))
	corner_node94.CornerRadius = UDim.new(0, 0)
	corner_node94.Parent = node94
	node94.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node94,
		update = function(parentSize)
			node94.Size = UDim2.new(180 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node94,
		update = function(parentSize)
			node94.Position = UDim2.new(32 / parentSize.X, 0, 266 / parentSize.Y, 0)
		end,
	})

	local node95 = Runtime.managed(Instance.new("TextLabel"))
	node95.Name = "text_95"
	node95.Text = "x3"
	CollectionService:AddTag(node95, "LumlBase")
	CollectionService:AddTag(node95, "e94")
	local corner_node95 = Runtime.managed(Instance.new("UICorner"))
	corner_node95.CornerRadius = UDim.new(0, 0)
	corner_node95.Parent = node95
	node95.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node95,
		update = function(parentSize)
			node95.Size = UDim2.new(180 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node95,
		update = function(parentSize)
			node95.Position = UDim2.new(32 / parentSize.X, 0, 290 / parentSize.Y, 0)
		end,
	})

	local node96 = Runtime.managed(Instance.new("TextButton"))
	node96.Name = "act_bag3"
	node96.Text = "EQUIP"
	CollectionService:AddTag(node96, "LumlBase")
	CollectionService:AddTag(node96, "e95")
	local corner_node96 = Runtime.managed(Instance.new("UICorner"))
	corner_node96.CornerRadius = UDim.new(0, 0)
	corner_node96.Parent = node96
	node96.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node96,
		update = function(parentSize)
			node96.Size = UDim2.new(100 / parentSize.X, 0, 32 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node96,
		update = function(parentSize)
			node96.Position = UDim2.new(250 / parentSize.X, 0, 272 / parentSize.Y, 0)
		end,
	})

	local node97 = Runtime.managed(Instance.new("Frame"))
	node97.Name = "frame_97"
	CollectionService:AddTag(node97, "LumlBase")
	CollectionService:AddTag(node97, "e96")
	local corner_node97 = Runtime.managed(Instance.new("UICorner"))
	corner_node97.CornerRadius = UDim.new(0, 0)
	corner_node97.Parent = node97
	node97.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node97,
		update = function(parentSize)
			node97.Size = UDim2.new(340 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node97,
		update = function(parentSize)
			node97.Position = UDim2.new(20 / parentSize.X, 0, 324 / parentSize.Y, 0)
		end,
	})

	local node98 = Runtime.managed(Instance.new("Frame"))
	node98.Name = "frame_98"
	CollectionService:AddTag(node98, "LumlBase")
	CollectionService:AddTag(node98, "e97")
	local corner_node98 = Runtime.managed(Instance.new("UICorner"))
	corner_node98.CornerRadius = UDim.new(0, 0)
	corner_node98.Parent = node98
	node98.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node98,
		update = function(parentSize)
			node98.Size = UDim2.new(3 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node98,
		update = function(parentSize)
			node98.Position = UDim2.new(20 / parentSize.X, 0, 324 / parentSize.Y, 0)
		end,
	})

	local node99 = Runtime.managed(Instance.new("TextLabel"))
	node99.Name = "text_99"
	node99.Text = "MED GEL"
	CollectionService:AddTag(node99, "LumlBase")
	CollectionService:AddTag(node99, "e98")
	local corner_node99 = Runtime.managed(Instance.new("UICorner"))
	corner_node99.CornerRadius = UDim.new(0, 0)
	corner_node99.Parent = node99
	node99.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node99,
		update = function(parentSize)
			node99.Size = UDim2.new(180 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node99,
		update = function(parentSize)
			node99.Position = UDim2.new(32 / parentSize.X, 0, 328 / parentSize.Y, 0)
		end,
	})

	local node100 = Runtime.managed(Instance.new("TextLabel"))
	node100.Name = "text_100"
	node100.Text = "x8"
	CollectionService:AddTag(node100, "LumlBase")
	CollectionService:AddTag(node100, "e99")
	local corner_node100 = Runtime.managed(Instance.new("UICorner"))
	corner_node100.CornerRadius = UDim.new(0, 0)
	corner_node100.Parent = node100
	node100.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node100,
		update = function(parentSize)
			node100.Size = UDim2.new(180 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node100,
		update = function(parentSize)
			node100.Position = UDim2.new(32 / parentSize.X, 0, 352 / parentSize.Y, 0)
		end,
	})

	local node101 = Runtime.managed(Instance.new("TextButton"))
	node101.Name = "act_bag4"
	node101.Text = "EQUIP"
	CollectionService:AddTag(node101, "LumlBase")
	CollectionService:AddTag(node101, "e100")
	local corner_node101 = Runtime.managed(Instance.new("UICorner"))
	corner_node101.CornerRadius = UDim.new(0, 0)
	corner_node101.Parent = node101
	node101.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node101,
		update = function(parentSize)
			node101.Size = UDim2.new(100 / parentSize.X, 0, 32 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = node101,
		update = function(parentSize)
			node101.Position = UDim2.new(250 / parentSize.X, 0, 334 / parentSize.Y, 0)
		end,
	})

	local node102 = Runtime.managed(Instance.new("TextLabel"))
	node102.Name = "toast"
	node102.Visible = false
	node102.Text = "Done!"
	CollectionService:AddTag(node102, "LumlBase")
	CollectionService:AddTag(node102, "e102")
	local corner_node102 = Runtime.managed(Instance.new("UICorner"))
	corner_node102.CornerRadius = UDim.new(0, 0)
	corner_node102.Parent = node102
	node102.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node102,
		update = function(parentSize)
			node102.Size = UDim2.new(300 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node102,
		update = function(parentSize)
			node102.Position = UDim2.new(0.5 + -150 / parentSize.X, 0, 350 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["open_shop"] = node6,
		["open_bag"] = node7,
		["act_map"] = node8,
		["act_squad"] = node9,
		["act_w0"] = node40,
		["act_w1"] = node41,
		["act_w2"] = node42,
		["act_w3"] = node43,
		["win_shop"] = node44,
		["close_shop"] = node46,
		["act_shop0"] = node52,
		["act_shop1"] = node57,
		["act_shop2"] = node62,
		["act_shop3"] = node67,
		["act_shop4"] = node72,
		["win_bag"] = node73,
		["close_bag"] = node75,
		["act_bag0"] = node81,
		["act_bag1"] = node86,
		["act_bag2"] = node91,
		["act_bag3"] = node96,
		["act_bag4"] = node101,
		["toast"] = node102,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return Neon