local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local VariantC = {}

function VariantC.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "VariantC"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "VariantCStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "VariantCStyleLink"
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
	Runtime.addStyleRule(styleSheet, ".t", 10, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
	})
	Runtime.addStyleRule(styleSheet, ".b::UICorner", 20, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".b::UIStroke", 20, {
		["Color"] = Color3.fromHex("7a4a1f"),
		["Transparency"] = 0,
		["Thickness"] = 5,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".box", 30, {
		["BackgroundTransparency"] = 1,
	})
	Runtime.addStyleRule(styleSheet, ".box::UIGradient", 30, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.984314, 0.913725, 0.741176)), ColorSequenceKeypoint.new(1, Color3.new(0.85098, 0.662745, 0.360784))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".box::UICorner", 30, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".box::UIStroke", 30, {
		["Color"] = Color3.fromHex("7a4a1f"),
		["Transparency"] = 0,
		["Thickness"] = 5,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".card", 40, {
		["BackgroundColor3"] = Color3.fromHex("fff4d6"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".card::UICorner", 40, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".card::UIStroke", 40, {
		["Color"] = Color3.fromHex("7a4a1f"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".fill", 50, {
		["BackgroundColor3"] = Color3.fromHex("7a4a1f"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".fill::UICorner", 50, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".c0", 60, {
		["BackgroundColor3"] = Color3.fromHex("a8322d"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".c1", 70, {
		["BackgroundColor3"] = Color3.fromHex("2f6b3a"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".c2", 80, {
		["BackgroundColor3"] = Color3.fromHex("2d5a8c"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".c3", 90, {
		["BackgroundColor3"] = Color3.fromHex("b07a12"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".e1", 100, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e2", 110, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e3", 120, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e4", 130, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e5", 140, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e6", 150, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e7", 160, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e8", 170, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e9", 180, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e10", 190, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e11", 200, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e12", 210, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e13", 220, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e14", 230, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e15", 240, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e16", 250, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e17", 260, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e18", 270, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e19", 280, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e20", 290, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e21", 300, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e22", 310, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e23", 320, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e24", 330, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e25", 340, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e26", 350, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e27", 360, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e28", 370, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e29", 380, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e30", 390, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e31", 400, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e32", 410, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e33", 420, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e34", 430, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e35", 440, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e36", 450, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e37", 460, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e38", 470, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e39", 480, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e40", 490, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e41", 500, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e42", 510, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e43", 520, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e44", 530, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e45", 540, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e46", 550, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e47", 560, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e48", 570, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e49", 580, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e50", 590, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e51", 600, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e52", 610, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e53", 620, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e54", 630, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e55", 640, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e56", 650, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e57", 660, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e58", 670, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e59", 680, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e60", 690, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e61", 700, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e62", 710, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e63", 720, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e64", 730, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e65", 740, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e66", 750, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e67", 760, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e68", 770, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e69", 780, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e70", 790, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e71", 800, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e72", 810, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e73", 820, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e74", 830, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e75", 840, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e76", 850, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e77", 860, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e78", 870, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e79", 880, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e80", 890, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e81", 900, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e82", 910, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e83", 920, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e84", 930, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e85", 940, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e86", 950, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e87", 960, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e88", 970, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e89", 980, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e90", 990, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e91", 1000, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e92", 1010, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e93", 1020, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e94", 1030, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e95", 1040, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e96", 1050, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".c0:Hover", 1060, {
		["BackgroundColor3"] = Color3.new(0.658824, 0.196078, 0.176471),
		["BackgroundTransparency"] = 0.2,
	})
	Runtime.addStyleRule(styleSheet, ".c1:Hover", 1070, {
		["BackgroundColor3"] = Color3.new(0.184314, 0.419608, 0.227451),
		["BackgroundTransparency"] = 0.2,
	})
	Runtime.addStyleRule(styleSheet, ".c2:Hover", 1080, {
		["BackgroundColor3"] = Color3.new(0.176471, 0.352941, 0.54902),
		["BackgroundTransparency"] = 0.2,
	})
	Runtime.addStyleRule(styleSheet, ".c3:Hover", 1090, {
		["BackgroundColor3"] = Color3.new(0.690196, 0.478431, 0.070588),
		["BackgroundTransparency"] = 0.2,
	})
	Runtime.addStyleRule(styleSheet, "#frame_1", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_2", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_3", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_4", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_5", 1110, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_6", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_7", 1110, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_8", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_9", 1110, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_10", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_11", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_12", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_13", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#openShop", 1110, {
		["Position"] = UDim2.new(0.5, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#openBag", 1110, {
		["Position"] = UDim2.new(0.5, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#openSettings", 1110, {
		["Position"] = UDim2.new(0.5, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#openButtons", 1110, {
		["Position"] = UDim2.new(0.5, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_18", 1110, {
		["Position"] = UDim2.new(0.5, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#slot1", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#slot2", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#slot3", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#slot4", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#slot5", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#panel", 1110, {
		["Position"] = UDim2.new(0.5, 0, 0.5, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#title", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#close", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#pageShop", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_28", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_29", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_30", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_31", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#buy1", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_33", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_34", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_35", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_36", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#buy2", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_38", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_39", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_40", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_41", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#buy3", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#pageBag", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_44", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_45", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_46", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_47", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_48", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_49", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_50", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_51", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_52", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_53", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_54", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_55", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_56", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_57", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_58", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_59", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_60", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_61", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_62", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_63", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_64", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_65", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_66", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_67", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_68", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_69", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_70", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_71", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_72", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_73", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#pageSettings", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_75", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_76", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toggle1", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_78", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_79", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toggle2", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_81", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_82", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toggle3", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_84", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_85", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toggle4", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#pageButtons", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#button_88", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#button_89", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#button_90", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#button_91", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#button_92", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#button_93", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#button_94", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toast", 1110, {
		["Position"] = UDim2.new(0.5, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toastText", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_2", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_6", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_8", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_10", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_11", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#openShop", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#openBag", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#openSettings", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#openButtons", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#slot1", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#slot2", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#slot3", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#slot4", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#slot5", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#title", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#close", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_29", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_30", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_31", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#buy1", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_34", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_35", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_36", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#buy2", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_39", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_40", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_41", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#buy3", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_45", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_46", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_48", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_49", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_51", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_52", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_54", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_55", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_57", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_58", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_60", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_61", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_63", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_64", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_66", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_67", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_69", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_70", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_72", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_73", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_76", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#toggle1", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_79", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#toggle2", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_82", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#toggle3", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#text_85", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#toggle4", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#button_88", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#button_89", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#button_90", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#button_91", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#button_92", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#button_93", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#button_94", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#toastText", 1100, {
		["TextColor3"] = Color3.fromHex("5a3416"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "frame_1"
	CollectionService:AddTag(node1, "LumlBase")
	CollectionService:AddTag(node1, "box")
	CollectionService:AddTag(node1, "e4")
	local corner_node1 = Runtime.managed(Instance.new("UICorner"))
	corner_node1.CornerRadius = UDim.new(0, 0)
	corner_node1.Parent = node1
	node1.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node1,
		update = function(parentSize)
			node1.Size = UDim2.new(220 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = corner_node1,
		update = function(parentSize)
			corner_node1.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node1,
		update = function(parentSize)
			node1.Position = UDim2.new(16 / parentSize.X, 0, 56 / parentSize.Y, 0)
		end,
	})

	local node2 = Runtime.managed(Instance.new("TextLabel"))
	node2.Name = "text_2"
	node2.Text = "Quest Realm  •  Lv 12"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "t")
	CollectionService:AddTag(node2, "e1")
	node2.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node2,
		update = function(parentSize)
			node2.Size = UDim2.new(220 / parentSize.X, 0, 26 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node2,
		update = function(parentSize)
			node2.Position = UDim2.new(0, 0, 6 / parentSize.Y, 0)
		end,
	})

	local node3 = Runtime.managed(Instance.new("Frame"))
	node3.Name = "frame_3"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "card")
	CollectionService:AddTag(node3, "e3")
	local corner_node3 = Runtime.managed(Instance.new("UICorner"))
	corner_node3.CornerRadius = UDim.new(0, 0)
	corner_node3.Parent = node3
	node3.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node3,
		update = function(parentSize)
			node3.Size = UDim2.new(188 / parentSize.X, 0, 14 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node3,
		target = corner_node3,
		update = function(parentSize)
			corner_node3.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node3,
		update = function(parentSize)
			node3.Position = UDim2.new(16 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("Frame"))
	node4.Name = "frame_4"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "fill")
	CollectionService:AddTag(node4, "e2")
	local corner_node4 = Runtime.managed(Instance.new("UICorner"))
	corner_node4.CornerRadius = UDim.new(0, 0)
	corner_node4.Parent = node4
	node4.Parent = node3
	table.insert(responsiveBindings, {
		parent = node3,
		target = node4,
		update = function(parentSize)
			node4.Size = UDim2.new(124 / parentSize.X, 0, 14 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node4,
		target = corner_node4,
		update = function(parentSize)
			corner_node4.CornerRadius = UDim.new(0, 10)
		end,
	})

	local node5 = Runtime.managed(Instance.new("Frame"))
	node5.Name = "frame_5"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "box")
	CollectionService:AddTag(node5, "e6")
	local corner_node5 = Runtime.managed(Instance.new("UICorner"))
	corner_node5.CornerRadius = UDim.new(0, 0)
	corner_node5.Parent = node5
	node5.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node5,
		update = function(parentSize)
			node5.Size = UDim2.new(140 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node5,
		target = corner_node5,
		update = function(parentSize)
			corner_node5.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node5,
		update = function(parentSize)
			node5.Position = UDim2.new(1 + -156 / parentSize.X, 0, 56 / parentSize.Y, 0)
		end,
	})

	local node6 = Runtime.managed(Instance.new("TextLabel"))
	node6.Name = "text_6"
	node6.Text = "🪙 8,450"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "t")
	CollectionService:AddTag(node6, "e5")
	node6.Parent = node5
	table.insert(responsiveBindings, {
		parent = node5,
		target = node6,
		update = function(parentSize)
			node6.Size = UDim2.new(140 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})

	local node7 = Runtime.managed(Instance.new("Frame"))
	node7.Name = "frame_7"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "box")
	CollectionService:AddTag(node7, "e8")
	local corner_node7 = Runtime.managed(Instance.new("UICorner"))
	corner_node7.CornerRadius = UDim.new(0, 0)
	corner_node7.Parent = node7
	node7.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node7,
		update = function(parentSize)
			node7.Size = UDim2.new(140 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node7,
		target = corner_node7,
		update = function(parentSize)
			corner_node7.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node7,
		update = function(parentSize)
			node7.Position = UDim2.new(1 + -156 / parentSize.X, 0, 104 / parentSize.Y, 0)
		end,
	})

	local node8 = Runtime.managed(Instance.new("TextLabel"))
	node8.Name = "text_8"
	node8.Text = "💎 120"
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "t")
	CollectionService:AddTag(node8, "e7")
	node8.Parent = node7
	table.insert(responsiveBindings, {
		parent = node7,
		target = node8,
		update = function(parentSize)
			node8.Size = UDim2.new(140 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})

	local node9 = Runtime.managed(Instance.new("Frame"))
	node9.Name = "frame_9"
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "box")
	CollectionService:AddTag(node9, "e13")
	local corner_node9 = Runtime.managed(Instance.new("UICorner"))
	corner_node9.CornerRadius = UDim.new(0, 0)
	corner_node9.Parent = node9
	node9.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node9,
		update = function(parentSize)
			node9.Size = UDim2.new(180 / parentSize.X, 0, 96 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = corner_node9,
		update = function(parentSize)
			corner_node9.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node9,
		update = function(parentSize)
			node9.Position = UDim2.new(1 + -196 / parentSize.X, 0, 160 / parentSize.Y, 0)
		end,
	})

	local node10 = Runtime.managed(Instance.new("TextLabel"))
	node10.Name = "text_10"
	node10.Text = "Daily quest"
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "t")
	CollectionService:AddTag(node10, "e9")
	node10.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node10,
		update = function(parentSize)
			node10.Size = UDim2.new(180 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node10,
		update = function(parentSize)
			node10.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node11 = Runtime.managed(Instance.new("TextLabel"))
	node11.Name = "text_11"
	node11.Text = "Collect  3/5"
	CollectionService:AddTag(node11, "LumlBase")
	CollectionService:AddTag(node11, "t")
	CollectionService:AddTag(node11, "e10")
	node11.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node11,
		update = function(parentSize)
			node11.Size = UDim2.new(180 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node11,
		update = function(parentSize)
			node11.Position = UDim2.new(0, 0, 36 / parentSize.Y, 0)
		end,
	})

	local node12 = Runtime.managed(Instance.new("Frame"))
	node12.Name = "frame_12"
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "card")
	CollectionService:AddTag(node12, "e12")
	local corner_node12 = Runtime.managed(Instance.new("UICorner"))
	corner_node12.CornerRadius = UDim.new(0, 0)
	corner_node12.Parent = node12
	node12.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(140 / parentSize.X, 0, 12 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = corner_node12,
		update = function(parentSize)
			corner_node12.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node12,
		update = function(parentSize)
			node12.Position = UDim2.new(20 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node13 = Runtime.managed(Instance.new("Frame"))
	node13.Name = "frame_13"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "fill")
	CollectionService:AddTag(node13, "e11")
	local corner_node13 = Runtime.managed(Instance.new("UICorner"))
	corner_node13.CornerRadius = UDim.new(0, 0)
	corner_node13.Parent = node13
	node13.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node13,
		update = function(parentSize)
			node13.Size = UDim2.new(84 / parentSize.X, 0, 12 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node13,
		target = corner_node13,
		update = function(parentSize)
			corner_node13.CornerRadius = UDim.new(0, 10)
		end,
	})

	local node14 = Runtime.managed(Instance.new("TextButton"))
	node14.Name = "openShop"
	node14.Text = "🛍️ Shop"
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "b")
	CollectionService:AddTag(node14, "c0")
	CollectionService:AddTag(node14, "e14")
	local corner_node14 = Runtime.managed(Instance.new("UICorner"))
	corner_node14.CornerRadius = UDim.new(0, 0)
	corner_node14.Parent = node14
	node14.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node14,
		update = function(parentSize)
			node14.Size = UDim2.new(110 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node14,
		target = corner_node14,
		update = function(parentSize)
			corner_node14.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node14,
		update = function(parentSize)
			node14.Position = UDim2.new(0.5 + -230 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})

	local node15 = Runtime.managed(Instance.new("TextButton"))
	node15.Name = "openBag"
	node15.Text = "🎒 Bag"
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "b")
	CollectionService:AddTag(node15, "c1")
	CollectionService:AddTag(node15, "e15")
	local corner_node15 = Runtime.managed(Instance.new("UICorner"))
	corner_node15.CornerRadius = UDim.new(0, 0)
	corner_node15.Parent = node15
	node15.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node15,
		update = function(parentSize)
			node15.Size = UDim2.new(110 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node15,
		target = corner_node15,
		update = function(parentSize)
			corner_node15.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node15,
		update = function(parentSize)
			node15.Position = UDim2.new(0.5 + -112 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})

	local node16 = Runtime.managed(Instance.new("TextButton"))
	node16.Name = "openSettings"
	node16.Text = "⚙️ Settings"
	CollectionService:AddTag(node16, "LumlBase")
	CollectionService:AddTag(node16, "b")
	CollectionService:AddTag(node16, "c2")
	CollectionService:AddTag(node16, "e16")
	local corner_node16 = Runtime.managed(Instance.new("UICorner"))
	corner_node16.CornerRadius = UDim.new(0, 0)
	corner_node16.Parent = node16
	node16.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node16,
		update = function(parentSize)
			node16.Size = UDim2.new(110 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node16,
		target = corner_node16,
		update = function(parentSize)
			corner_node16.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node16,
		update = function(parentSize)
			node16.Position = UDim2.new(0.5 + 6 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})

	local node17 = Runtime.managed(Instance.new("TextButton"))
	node17.Name = "openButtons"
	node17.Text = "✨ Styles"
	CollectionService:AddTag(node17, "LumlBase")
	CollectionService:AddTag(node17, "b")
	CollectionService:AddTag(node17, "c3")
	CollectionService:AddTag(node17, "e17")
	local corner_node17 = Runtime.managed(Instance.new("UICorner"))
	corner_node17.CornerRadius = UDim.new(0, 0)
	corner_node17.Parent = node17
	node17.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node17,
		update = function(parentSize)
			node17.Size = UDim2.new(110 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node17,
		target = corner_node17,
		update = function(parentSize)
			corner_node17.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node17,
		update = function(parentSize)
			node17.Position = UDim2.new(0.5 + 124 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})

	local node18 = Runtime.managed(Instance.new("Frame"))
	node18.Name = "frame_18"
	CollectionService:AddTag(node18, "LumlBase")
	CollectionService:AddTag(node18, "box")
	CollectionService:AddTag(node18, "e23")
	local corner_node18 = Runtime.managed(Instance.new("UICorner"))
	corner_node18.CornerRadius = UDim.new(0, 0)
	corner_node18.Parent = node18
	node18.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node18,
		update = function(parentSize)
			node18.Size = UDim2.new(320 / parentSize.X, 0, 68 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = corner_node18,
		update = function(parentSize)
			corner_node18.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node18,
		update = function(parentSize)
			node18.Position = UDim2.new(0.5 + -160 / parentSize.X, 0, 1 + -82 / parentSize.Y, 0)
		end,
	})

	local node19 = Runtime.managed(Instance.new("TextButton"))
	node19.Name = "slot1"
	node19.Text = "⚔️"
	CollectionService:AddTag(node19, "LumlBase")
	CollectionService:AddTag(node19, "b")
	CollectionService:AddTag(node19, "c0")
	CollectionService:AddTag(node19, "e18")
	local corner_node19 = Runtime.managed(Instance.new("UICorner"))
	corner_node19.CornerRadius = UDim.new(0, 0)
	corner_node19.Parent = node19
	node19.Parent = node18
	table.insert(responsiveBindings, {
		parent = node18,
		target = node19,
		update = function(parentSize)
			node19.Size = UDim2.new(54 / parentSize.X, 0, 54 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node19,
		target = corner_node19,
		update = function(parentSize)
			corner_node19.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = node19,
		update = function(parentSize)
			node19.Position = UDim2.new(9 / parentSize.X, 0, 7 / parentSize.Y, 0)
		end,
	})

	local node20 = Runtime.managed(Instance.new("TextButton"))
	node20.Name = "slot2"
	node20.Text = "🏹"
	CollectionService:AddTag(node20, "LumlBase")
	CollectionService:AddTag(node20, "b")
	CollectionService:AddTag(node20, "c1")
	CollectionService:AddTag(node20, "e19")
	local corner_node20 = Runtime.managed(Instance.new("UICorner"))
	corner_node20.CornerRadius = UDim.new(0, 0)
	corner_node20.Parent = node20
	node20.Parent = node18
	table.insert(responsiveBindings, {
		parent = node18,
		target = node20,
		update = function(parentSize)
			node20.Size = UDim2.new(54 / parentSize.X, 0, 54 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node20,
		target = corner_node20,
		update = function(parentSize)
			corner_node20.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = node20,
		update = function(parentSize)
			node20.Position = UDim2.new(71 / parentSize.X, 0, 7 / parentSize.Y, 0)
		end,
	})

	local node21 = Runtime.managed(Instance.new("TextButton"))
	node21.Name = "slot3"
	node21.Text = "🧪"
	CollectionService:AddTag(node21, "LumlBase")
	CollectionService:AddTag(node21, "b")
	CollectionService:AddTag(node21, "c2")
	CollectionService:AddTag(node21, "e20")
	local corner_node21 = Runtime.managed(Instance.new("UICorner"))
	corner_node21.CornerRadius = UDim.new(0, 0)
	corner_node21.Parent = node21
	node21.Parent = node18
	table.insert(responsiveBindings, {
		parent = node18,
		target = node21,
		update = function(parentSize)
			node21.Size = UDim2.new(54 / parentSize.X, 0, 54 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node21,
		target = corner_node21,
		update = function(parentSize)
			corner_node21.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = node21,
		update = function(parentSize)
			node21.Position = UDim2.new(133 / parentSize.X, 0, 7 / parentSize.Y, 0)
		end,
	})

	local node22 = Runtime.managed(Instance.new("TextButton"))
	node22.Name = "slot4"
	node22.Text = "🗝️"
	CollectionService:AddTag(node22, "LumlBase")
	CollectionService:AddTag(node22, "b")
	CollectionService:AddTag(node22, "c3")
	CollectionService:AddTag(node22, "e21")
	local corner_node22 = Runtime.managed(Instance.new("UICorner"))
	corner_node22.CornerRadius = UDim.new(0, 0)
	corner_node22.Parent = node22
	node22.Parent = node18
	table.insert(responsiveBindings, {
		parent = node18,
		target = node22,
		update = function(parentSize)
			node22.Size = UDim2.new(54 / parentSize.X, 0, 54 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node22,
		target = corner_node22,
		update = function(parentSize)
			corner_node22.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = node22,
		update = function(parentSize)
			node22.Position = UDim2.new(195 / parentSize.X, 0, 7 / parentSize.Y, 0)
		end,
	})

	local node23 = Runtime.managed(Instance.new("TextButton"))
	node23.Name = "slot5"
	node23.Text = "📜"
	CollectionService:AddTag(node23, "LumlBase")
	CollectionService:AddTag(node23, "b")
	CollectionService:AddTag(node23, "c0")
	CollectionService:AddTag(node23, "e22")
	local corner_node23 = Runtime.managed(Instance.new("UICorner"))
	corner_node23.CornerRadius = UDim.new(0, 0)
	corner_node23.Parent = node23
	node23.Parent = node18
	table.insert(responsiveBindings, {
		parent = node18,
		target = node23,
		update = function(parentSize)
			node23.Size = UDim2.new(54 / parentSize.X, 0, 54 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node23,
		target = corner_node23,
		update = function(parentSize)
			corner_node23.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = node23,
		update = function(parentSize)
			node23.Position = UDim2.new(257 / parentSize.X, 0, 7 / parentSize.Y, 0)
		end,
	})

	local node24 = Runtime.managed(Instance.new("Frame"))
	node24.Name = "panel"
	node24.Visible = false
	CollectionService:AddTag(node24, "LumlBase")
	CollectionService:AddTag(node24, "box")
	CollectionService:AddTag(node24, "e94")
	local corner_node24 = Runtime.managed(Instance.new("UICorner"))
	corner_node24.CornerRadius = UDim.new(0, 0)
	corner_node24.Parent = node24
	node24.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node24,
		update = function(parentSize)
			node24.Size = UDim2.new(480 / parentSize.X, 0, 290 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = corner_node24,
		update = function(parentSize)
			corner_node24.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node24,
		update = function(parentSize)
			node24.Position = UDim2.new(0.5 + -240 / parentSize.X, 0, 0.5 + -140 / parentSize.Y, 0)
		end,
	})

	local node25 = Runtime.managed(Instance.new("TextLabel"))
	node25.Name = "title"
	node25.Text = "Shop"
	CollectionService:AddTag(node25, "LumlBase")
	CollectionService:AddTag(node25, "t")
	CollectionService:AddTag(node25, "e92")
	node25.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node25,
		update = function(parentSize)
			node25.Size = UDim2.new(240 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node25,
		update = function(parentSize)
			node25.Position = UDim2.new(20 / parentSize.X, 0, 14 / parentSize.Y, 0)
		end,
	})

	local node26 = Runtime.managed(Instance.new("TextButton"))
	node26.Name = "close"
	node26.Text = "X"
	CollectionService:AddTag(node26, "LumlBase")
	CollectionService:AddTag(node26, "b")
	CollectionService:AddTag(node26, "c0")
	CollectionService:AddTag(node26, "e93")
	local corner_node26 = Runtime.managed(Instance.new("UICorner"))
	corner_node26.CornerRadius = UDim.new(0, 0)
	corner_node26.Parent = node26
	node26.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node26,
		update = function(parentSize)
			node26.Size = UDim2.new(40 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node26,
		target = corner_node26,
		update = function(parentSize)
			corner_node26.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node26,
		update = function(parentSize)
			node26.Position = UDim2.new(424 / parentSize.X, 0, 12 / parentSize.Y, 0)
		end,
	})

	local node27 = Runtime.managed(Instance.new("Frame"))
	node27.Name = "pageShop"
	node27.Visible = true
	CollectionService:AddTag(node27, "LumlBase")
	CollectionService:AddTag(node27, "t")
	CollectionService:AddTag(node27, "e88")
	node27.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node27,
		update = function(parentSize)
			node27.Size = UDim2.new(480 / parentSize.X, 0, 210 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node27,
		update = function(parentSize)
			node27.Position = UDim2.new(0, 0, 66 / parentSize.Y, 0)
		end,
	})

	local node28 = Runtime.managed(Instance.new("Frame"))
	node28.Name = "frame_28"
	CollectionService:AddTag(node28, "LumlBase")
	CollectionService:AddTag(node28, "card")
	CollectionService:AddTag(node28, "e28")
	local corner_node28 = Runtime.managed(Instance.new("UICorner"))
	corner_node28.CornerRadius = UDim.new(0, 0)
	corner_node28.Parent = node28
	node28.Parent = node27
	table.insert(responsiveBindings, {
		parent = node27,
		target = node28,
		update = function(parentSize)
			node28.Size = UDim2.new(144 / parentSize.X, 0, 200 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node28,
		target = corner_node28,
		update = function(parentSize)
			corner_node28.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node27,
		target = node28,
		update = function(parentSize)
			node28.Position = UDim2.new(16 / parentSize.X, 0, 0, 0)
		end,
	})

	local node29 = Runtime.managed(Instance.new("TextLabel"))
	node29.Name = "text_29"
	node29.Text = "🗡️"
	CollectionService:AddTag(node29, "LumlBase")
	CollectionService:AddTag(node29, "t")
	CollectionService:AddTag(node29, "e24")
	node29.Parent = node28
	table.insert(responsiveBindings, {
		parent = node28,
		target = node29,
		update = function(parentSize)
			node29.Size = UDim2.new(144 / parentSize.X, 0, 64 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node28,
		target = node29,
		update = function(parentSize)
			node29.Position = UDim2.new(0, 0, 12 / parentSize.Y, 0)
		end,
	})

	local node30 = Runtime.managed(Instance.new("TextLabel"))
	node30.Name = "text_30"
	node30.Text = "Blade"
	CollectionService:AddTag(node30, "LumlBase")
	CollectionService:AddTag(node30, "t")
	CollectionService:AddTag(node30, "e25")
	node30.Parent = node28
	table.insert(responsiveBindings, {
		parent = node28,
		target = node30,
		update = function(parentSize)
			node30.Size = UDim2.new(144 / parentSize.X, 0, 26 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node28,
		target = node30,
		update = function(parentSize)
			node30.Position = UDim2.new(0, 0, 86 / parentSize.Y, 0)
		end,
	})

	local node31 = Runtime.managed(Instance.new("TextLabel"))
	node31.Name = "text_31"
	node31.Text = "🪙 250"
	CollectionService:AddTag(node31, "LumlBase")
	CollectionService:AddTag(node31, "t")
	CollectionService:AddTag(node31, "e26")
	node31.Parent = node28
	table.insert(responsiveBindings, {
		parent = node28,
		target = node31,
		update = function(parentSize)
			node31.Size = UDim2.new(144 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node28,
		target = node31,
		update = function(parentSize)
			node31.Position = UDim2.new(0, 0, 116 / parentSize.Y, 0)
		end,
	})

	local node32 = Runtime.managed(Instance.new("TextButton"))
	node32.Name = "buy1"
	node32.Text = "Buy"
	CollectionService:AddTag(node32, "LumlBase")
	CollectionService:AddTag(node32, "b")
	CollectionService:AddTag(node32, "c0")
	CollectionService:AddTag(node32, "e27")
	local corner_node32 = Runtime.managed(Instance.new("UICorner"))
	corner_node32.CornerRadius = UDim.new(0, 0)
	corner_node32.Parent = node32
	node32.Parent = node28
	table.insert(responsiveBindings, {
		parent = node28,
		target = node32,
		update = function(parentSize)
			node32.Size = UDim2.new(112 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node32,
		target = corner_node32,
		update = function(parentSize)
			corner_node32.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node28,
		target = node32,
		update = function(parentSize)
			node32.Position = UDim2.new(16 / parentSize.X, 0, 148 / parentSize.Y, 0)
		end,
	})

	local node33 = Runtime.managed(Instance.new("Frame"))
	node33.Name = "frame_33"
	CollectionService:AddTag(node33, "LumlBase")
	CollectionService:AddTag(node33, "card")
	CollectionService:AddTag(node33, "e33")
	local corner_node33 = Runtime.managed(Instance.new("UICorner"))
	corner_node33.CornerRadius = UDim.new(0, 0)
	corner_node33.Parent = node33
	node33.Parent = node27
	table.insert(responsiveBindings, {
		parent = node27,
		target = node33,
		update = function(parentSize)
			node33.Size = UDim2.new(144 / parentSize.X, 0, 200 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node33,
		target = corner_node33,
		update = function(parentSize)
			corner_node33.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node27,
		target = node33,
		update = function(parentSize)
			node33.Position = UDim2.new(172 / parentSize.X, 0, 0, 0)
		end,
	})

	local node34 = Runtime.managed(Instance.new("TextLabel"))
	node34.Name = "text_34"
	node34.Text = "🧙"
	CollectionService:AddTag(node34, "LumlBase")
	CollectionService:AddTag(node34, "t")
	CollectionService:AddTag(node34, "e29")
	node34.Parent = node33
	table.insert(responsiveBindings, {
		parent = node33,
		target = node34,
		update = function(parentSize)
			node34.Size = UDim2.new(144 / parentSize.X, 0, 64 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node33,
		target = node34,
		update = function(parentSize)
			node34.Position = UDim2.new(0, 0, 12 / parentSize.Y, 0)
		end,
	})

	local node35 = Runtime.managed(Instance.new("TextLabel"))
	node35.Name = "text_35"
	node35.Text = "Cloak"
	CollectionService:AddTag(node35, "LumlBase")
	CollectionService:AddTag(node35, "t")
	CollectionService:AddTag(node35, "e30")
	node35.Parent = node33
	table.insert(responsiveBindings, {
		parent = node33,
		target = node35,
		update = function(parentSize)
			node35.Size = UDim2.new(144 / parentSize.X, 0, 26 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node33,
		target = node35,
		update = function(parentSize)
			node35.Position = UDim2.new(0, 0, 86 / parentSize.Y, 0)
		end,
	})

	local node36 = Runtime.managed(Instance.new("TextLabel"))
	node36.Name = "text_36"
	node36.Text = "🪙 500"
	CollectionService:AddTag(node36, "LumlBase")
	CollectionService:AddTag(node36, "t")
	CollectionService:AddTag(node36, "e31")
	node36.Parent = node33
	table.insert(responsiveBindings, {
		parent = node33,
		target = node36,
		update = function(parentSize)
			node36.Size = UDim2.new(144 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node33,
		target = node36,
		update = function(parentSize)
			node36.Position = UDim2.new(0, 0, 116 / parentSize.Y, 0)
		end,
	})

	local node37 = Runtime.managed(Instance.new("TextButton"))
	node37.Name = "buy2"
	node37.Text = "Buy"
	CollectionService:AddTag(node37, "LumlBase")
	CollectionService:AddTag(node37, "b")
	CollectionService:AddTag(node37, "c1")
	CollectionService:AddTag(node37, "e32")
	local corner_node37 = Runtime.managed(Instance.new("UICorner"))
	corner_node37.CornerRadius = UDim.new(0, 0)
	corner_node37.Parent = node37
	node37.Parent = node33
	table.insert(responsiveBindings, {
		parent = node33,
		target = node37,
		update = function(parentSize)
			node37.Size = UDim2.new(112 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node37,
		target = corner_node37,
		update = function(parentSize)
			corner_node37.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node33,
		target = node37,
		update = function(parentSize)
			node37.Position = UDim2.new(16 / parentSize.X, 0, 148 / parentSize.Y, 0)
		end,
	})

	local node38 = Runtime.managed(Instance.new("Frame"))
	node38.Name = "frame_38"
	CollectionService:AddTag(node38, "LumlBase")
	CollectionService:AddTag(node38, "card")
	CollectionService:AddTag(node38, "e38")
	local corner_node38 = Runtime.managed(Instance.new("UICorner"))
	corner_node38.CornerRadius = UDim.new(0, 0)
	corner_node38.Parent = node38
	node38.Parent = node27
	table.insert(responsiveBindings, {
		parent = node27,
		target = node38,
		update = function(parentSize)
			node38.Size = UDim2.new(144 / parentSize.X, 0, 200 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node38,
		target = corner_node38,
		update = function(parentSize)
			corner_node38.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node27,
		target = node38,
		update = function(parentSize)
			node38.Position = UDim2.new(328 / parentSize.X, 0, 0, 0)
		end,
	})

	local node39 = Runtime.managed(Instance.new("TextLabel"))
	node39.Name = "text_39"
	node39.Text = "🐲"
	CollectionService:AddTag(node39, "LumlBase")
	CollectionService:AddTag(node39, "t")
	CollectionService:AddTag(node39, "e34")
	node39.Parent = node38
	table.insert(responsiveBindings, {
		parent = node38,
		target = node39,
		update = function(parentSize)
			node39.Size = UDim2.new(144 / parentSize.X, 0, 64 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node38,
		target = node39,
		update = function(parentSize)
			node39.Position = UDim2.new(0, 0, 12 / parentSize.Y, 0)
		end,
	})

	local node40 = Runtime.managed(Instance.new("TextLabel"))
	node40.Name = "text_40"
	node40.Text = "Egg"
	CollectionService:AddTag(node40, "LumlBase")
	CollectionService:AddTag(node40, "t")
	CollectionService:AddTag(node40, "e35")
	node40.Parent = node38
	table.insert(responsiveBindings, {
		parent = node38,
		target = node40,
		update = function(parentSize)
			node40.Size = UDim2.new(144 / parentSize.X, 0, 26 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node38,
		target = node40,
		update = function(parentSize)
			node40.Position = UDim2.new(0, 0, 86 / parentSize.Y, 0)
		end,
	})

	local node41 = Runtime.managed(Instance.new("TextLabel"))
	node41.Name = "text_41"
	node41.Text = "🪙 750"
	CollectionService:AddTag(node41, "LumlBase")
	CollectionService:AddTag(node41, "t")
	CollectionService:AddTag(node41, "e36")
	node41.Parent = node38
	table.insert(responsiveBindings, {
		parent = node38,
		target = node41,
		update = function(parentSize)
			node41.Size = UDim2.new(144 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node38,
		target = node41,
		update = function(parentSize)
			node41.Position = UDim2.new(0, 0, 116 / parentSize.Y, 0)
		end,
	})

	local node42 = Runtime.managed(Instance.new("TextButton"))
	node42.Name = "buy3"
	node42.Text = "Buy"
	CollectionService:AddTag(node42, "LumlBase")
	CollectionService:AddTag(node42, "b")
	CollectionService:AddTag(node42, "c2")
	CollectionService:AddTag(node42, "e37")
	local corner_node42 = Runtime.managed(Instance.new("UICorner"))
	corner_node42.CornerRadius = UDim.new(0, 0)
	corner_node42.Parent = node42
	node42.Parent = node38
	table.insert(responsiveBindings, {
		parent = node38,
		target = node42,
		update = function(parentSize)
			node42.Size = UDim2.new(112 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node42,
		target = corner_node42,
		update = function(parentSize)
			corner_node42.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node38,
		target = node42,
		update = function(parentSize)
			node42.Position = UDim2.new(16 / parentSize.X, 0, 148 / parentSize.Y, 0)
		end,
	})

	local node43 = Runtime.managed(Instance.new("Frame"))
	node43.Name = "pageBag"
	node43.Visible = false
	CollectionService:AddTag(node43, "LumlBase")
	CollectionService:AddTag(node43, "t")
	CollectionService:AddTag(node43, "e89")
	node43.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node43,
		update = function(parentSize)
			node43.Size = UDim2.new(480 / parentSize.X, 0, 210 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node43,
		update = function(parentSize)
			node43.Position = UDim2.new(0, 0, 66 / parentSize.Y, 0)
		end,
	})

	local node44 = Runtime.managed(Instance.new("Frame"))
	node44.Name = "frame_44"
	CollectionService:AddTag(node44, "LumlBase")
	CollectionService:AddTag(node44, "card")
	CollectionService:AddTag(node44, "e41")
	local corner_node44 = Runtime.managed(Instance.new("UICorner"))
	corner_node44.CornerRadius = UDim.new(0, 0)
	corner_node44.Parent = node44
	node44.Parent = node43
	table.insert(responsiveBindings, {
		parent = node43,
		target = node44,
		update = function(parentSize)
			node44.Size = UDim2.new(80 / parentSize.X, 0, 84 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = corner_node44,
		update = function(parentSize)
			corner_node44.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node43,
		target = node44,
		update = function(parentSize)
			node44.Position = UDim2.new(20 / parentSize.X, 0, 0, 0)
		end,
	})

	local node45 = Runtime.managed(Instance.new("TextLabel"))
	node45.Name = "text_45"
	node45.Text = "🗡️"
	CollectionService:AddTag(node45, "LumlBase")
	CollectionService:AddTag(node45, "t")
	CollectionService:AddTag(node45, "e39")
	node45.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node45,
		update = function(parentSize)
			node45.Size = UDim2.new(80 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node45,
		update = function(parentSize)
			node45.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node46 = Runtime.managed(Instance.new("TextLabel"))
	node46.Name = "text_46"
	node46.Text = "x1"
	CollectionService:AddTag(node46, "LumlBase")
	CollectionService:AddTag(node46, "t")
	CollectionService:AddTag(node46, "e40")
	node46.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node46,
		update = function(parentSize)
			node46.Size = UDim2.new(80 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node46,
		update = function(parentSize)
			node46.Position = UDim2.new(0, 0, 56 / parentSize.Y, 0)
		end,
	})

	local node47 = Runtime.managed(Instance.new("Frame"))
	node47.Name = "frame_47"
	CollectionService:AddTag(node47, "LumlBase")
	CollectionService:AddTag(node47, "card")
	CollectionService:AddTag(node47, "e44")
	local corner_node47 = Runtime.managed(Instance.new("UICorner"))
	corner_node47.CornerRadius = UDim.new(0, 0)
	corner_node47.Parent = node47
	node47.Parent = node43
	table.insert(responsiveBindings, {
		parent = node43,
		target = node47,
		update = function(parentSize)
			node47.Size = UDim2.new(80 / parentSize.X, 0, 84 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node47,
		target = corner_node47,
		update = function(parentSize)
			corner_node47.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node43,
		target = node47,
		update = function(parentSize)
			node47.Position = UDim2.new(112 / parentSize.X, 0, 0, 0)
		end,
	})

	local node48 = Runtime.managed(Instance.new("TextLabel"))
	node48.Name = "text_48"
	node48.Text = "🧙"
	CollectionService:AddTag(node48, "LumlBase")
	CollectionService:AddTag(node48, "t")
	CollectionService:AddTag(node48, "e42")
	node48.Parent = node47
	table.insert(responsiveBindings, {
		parent = node47,
		target = node48,
		update = function(parentSize)
			node48.Size = UDim2.new(80 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node47,
		target = node48,
		update = function(parentSize)
			node48.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node49 = Runtime.managed(Instance.new("TextLabel"))
	node49.Name = "text_49"
	node49.Text = "x2"
	CollectionService:AddTag(node49, "LumlBase")
	CollectionService:AddTag(node49, "t")
	CollectionService:AddTag(node49, "e43")
	node49.Parent = node47
	table.insert(responsiveBindings, {
		parent = node47,
		target = node49,
		update = function(parentSize)
			node49.Size = UDim2.new(80 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node47,
		target = node49,
		update = function(parentSize)
			node49.Position = UDim2.new(0, 0, 56 / parentSize.Y, 0)
		end,
	})

	local node50 = Runtime.managed(Instance.new("Frame"))
	node50.Name = "frame_50"
	CollectionService:AddTag(node50, "LumlBase")
	CollectionService:AddTag(node50, "card")
	CollectionService:AddTag(node50, "e47")
	local corner_node50 = Runtime.managed(Instance.new("UICorner"))
	corner_node50.CornerRadius = UDim.new(0, 0)
	corner_node50.Parent = node50
	node50.Parent = node43
	table.insert(responsiveBindings, {
		parent = node43,
		target = node50,
		update = function(parentSize)
			node50.Size = UDim2.new(80 / parentSize.X, 0, 84 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node50,
		target = corner_node50,
		update = function(parentSize)
			corner_node50.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node43,
		target = node50,
		update = function(parentSize)
			node50.Position = UDim2.new(204 / parentSize.X, 0, 0, 0)
		end,
	})

	local node51 = Runtime.managed(Instance.new("TextLabel"))
	node51.Name = "text_51"
	node51.Text = "🐲"
	CollectionService:AddTag(node51, "LumlBase")
	CollectionService:AddTag(node51, "t")
	CollectionService:AddTag(node51, "e45")
	node51.Parent = node50
	table.insert(responsiveBindings, {
		parent = node50,
		target = node51,
		update = function(parentSize)
			node51.Size = UDim2.new(80 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node50,
		target = node51,
		update = function(parentSize)
			node51.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node52 = Runtime.managed(Instance.new("TextLabel"))
	node52.Name = "text_52"
	node52.Text = "x3"
	CollectionService:AddTag(node52, "LumlBase")
	CollectionService:AddTag(node52, "t")
	CollectionService:AddTag(node52, "e46")
	node52.Parent = node50
	table.insert(responsiveBindings, {
		parent = node50,
		target = node52,
		update = function(parentSize)
			node52.Size = UDim2.new(80 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node50,
		target = node52,
		update = function(parentSize)
			node52.Position = UDim2.new(0, 0, 56 / parentSize.Y, 0)
		end,
	})

	local node53 = Runtime.managed(Instance.new("Frame"))
	node53.Name = "frame_53"
	CollectionService:AddTag(node53, "LumlBase")
	CollectionService:AddTag(node53, "card")
	CollectionService:AddTag(node53, "e50")
	local corner_node53 = Runtime.managed(Instance.new("UICorner"))
	corner_node53.CornerRadius = UDim.new(0, 0)
	corner_node53.Parent = node53
	node53.Parent = node43
	table.insert(responsiveBindings, {
		parent = node43,
		target = node53,
		update = function(parentSize)
			node53.Size = UDim2.new(80 / parentSize.X, 0, 84 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node53,
		target = corner_node53,
		update = function(parentSize)
			corner_node53.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node43,
		target = node53,
		update = function(parentSize)
			node53.Position = UDim2.new(296 / parentSize.X, 0, 0, 0)
		end,
	})

	local node54 = Runtime.managed(Instance.new("TextLabel"))
	node54.Name = "text_54"
	node54.Text = "🗡️"
	CollectionService:AddTag(node54, "LumlBase")
	CollectionService:AddTag(node54, "t")
	CollectionService:AddTag(node54, "e48")
	node54.Parent = node53
	table.insert(responsiveBindings, {
		parent = node53,
		target = node54,
		update = function(parentSize)
			node54.Size = UDim2.new(80 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node53,
		target = node54,
		update = function(parentSize)
			node54.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node55 = Runtime.managed(Instance.new("TextLabel"))
	node55.Name = "text_55"
	node55.Text = "x4"
	CollectionService:AddTag(node55, "LumlBase")
	CollectionService:AddTag(node55, "t")
	CollectionService:AddTag(node55, "e49")
	node55.Parent = node53
	table.insert(responsiveBindings, {
		parent = node53,
		target = node55,
		update = function(parentSize)
			node55.Size = UDim2.new(80 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node53,
		target = node55,
		update = function(parentSize)
			node55.Position = UDim2.new(0, 0, 56 / parentSize.Y, 0)
		end,
	})

	local node56 = Runtime.managed(Instance.new("Frame"))
	node56.Name = "frame_56"
	CollectionService:AddTag(node56, "LumlBase")
	CollectionService:AddTag(node56, "card")
	CollectionService:AddTag(node56, "e53")
	local corner_node56 = Runtime.managed(Instance.new("UICorner"))
	corner_node56.CornerRadius = UDim.new(0, 0)
	corner_node56.Parent = node56
	node56.Parent = node43
	table.insert(responsiveBindings, {
		parent = node43,
		target = node56,
		update = function(parentSize)
			node56.Size = UDim2.new(80 / parentSize.X, 0, 84 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node56,
		target = corner_node56,
		update = function(parentSize)
			corner_node56.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node43,
		target = node56,
		update = function(parentSize)
			node56.Position = UDim2.new(388 / parentSize.X, 0, 0, 0)
		end,
	})

	local node57 = Runtime.managed(Instance.new("TextLabel"))
	node57.Name = "text_57"
	node57.Text = "🧙"
	CollectionService:AddTag(node57, "LumlBase")
	CollectionService:AddTag(node57, "t")
	CollectionService:AddTag(node57, "e51")
	node57.Parent = node56
	table.insert(responsiveBindings, {
		parent = node56,
		target = node57,
		update = function(parentSize)
			node57.Size = UDim2.new(80 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node56,
		target = node57,
		update = function(parentSize)
			node57.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node58 = Runtime.managed(Instance.new("TextLabel"))
	node58.Name = "text_58"
	node58.Text = "x5"
	CollectionService:AddTag(node58, "LumlBase")
	CollectionService:AddTag(node58, "t")
	CollectionService:AddTag(node58, "e52")
	node58.Parent = node56
	table.insert(responsiveBindings, {
		parent = node56,
		target = node58,
		update = function(parentSize)
			node58.Size = UDim2.new(80 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node56,
		target = node58,
		update = function(parentSize)
			node58.Position = UDim2.new(0, 0, 56 / parentSize.Y, 0)
		end,
	})

	local node59 = Runtime.managed(Instance.new("Frame"))
	node59.Name = "frame_59"
	CollectionService:AddTag(node59, "LumlBase")
	CollectionService:AddTag(node59, "card")
	CollectionService:AddTag(node59, "e56")
	local corner_node59 = Runtime.managed(Instance.new("UICorner"))
	corner_node59.CornerRadius = UDim.new(0, 0)
	corner_node59.Parent = node59
	node59.Parent = node43
	table.insert(responsiveBindings, {
		parent = node43,
		target = node59,
		update = function(parentSize)
			node59.Size = UDim2.new(80 / parentSize.X, 0, 84 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node59,
		target = corner_node59,
		update = function(parentSize)
			corner_node59.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node43,
		target = node59,
		update = function(parentSize)
			node59.Position = UDim2.new(20 / parentSize.X, 0, 96 / parentSize.Y, 0)
		end,
	})

	local node60 = Runtime.managed(Instance.new("TextLabel"))
	node60.Name = "text_60"
	node60.Text = "🐲"
	CollectionService:AddTag(node60, "LumlBase")
	CollectionService:AddTag(node60, "t")
	CollectionService:AddTag(node60, "e54")
	node60.Parent = node59
	table.insert(responsiveBindings, {
		parent = node59,
		target = node60,
		update = function(parentSize)
			node60.Size = UDim2.new(80 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node59,
		target = node60,
		update = function(parentSize)
			node60.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node61 = Runtime.managed(Instance.new("TextLabel"))
	node61.Name = "text_61"
	node61.Text = "x6"
	CollectionService:AddTag(node61, "LumlBase")
	CollectionService:AddTag(node61, "t")
	CollectionService:AddTag(node61, "e55")
	node61.Parent = node59
	table.insert(responsiveBindings, {
		parent = node59,
		target = node61,
		update = function(parentSize)
			node61.Size = UDim2.new(80 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node59,
		target = node61,
		update = function(parentSize)
			node61.Position = UDim2.new(0, 0, 56 / parentSize.Y, 0)
		end,
	})

	local node62 = Runtime.managed(Instance.new("Frame"))
	node62.Name = "frame_62"
	CollectionService:AddTag(node62, "LumlBase")
	CollectionService:AddTag(node62, "card")
	CollectionService:AddTag(node62, "e59")
	local corner_node62 = Runtime.managed(Instance.new("UICorner"))
	corner_node62.CornerRadius = UDim.new(0, 0)
	corner_node62.Parent = node62
	node62.Parent = node43
	table.insert(responsiveBindings, {
		parent = node43,
		target = node62,
		update = function(parentSize)
			node62.Size = UDim2.new(80 / parentSize.X, 0, 84 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node62,
		target = corner_node62,
		update = function(parentSize)
			corner_node62.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node43,
		target = node62,
		update = function(parentSize)
			node62.Position = UDim2.new(112 / parentSize.X, 0, 96 / parentSize.Y, 0)
		end,
	})

	local node63 = Runtime.managed(Instance.new("TextLabel"))
	node63.Name = "text_63"
	node63.Text = "🗡️"
	CollectionService:AddTag(node63, "LumlBase")
	CollectionService:AddTag(node63, "t")
	CollectionService:AddTag(node63, "e57")
	node63.Parent = node62
	table.insert(responsiveBindings, {
		parent = node62,
		target = node63,
		update = function(parentSize)
			node63.Size = UDim2.new(80 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node62,
		target = node63,
		update = function(parentSize)
			node63.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node64 = Runtime.managed(Instance.new("TextLabel"))
	node64.Name = "text_64"
	node64.Text = "x7"
	CollectionService:AddTag(node64, "LumlBase")
	CollectionService:AddTag(node64, "t")
	CollectionService:AddTag(node64, "e58")
	node64.Parent = node62
	table.insert(responsiveBindings, {
		parent = node62,
		target = node64,
		update = function(parentSize)
			node64.Size = UDim2.new(80 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node62,
		target = node64,
		update = function(parentSize)
			node64.Position = UDim2.new(0, 0, 56 / parentSize.Y, 0)
		end,
	})

	local node65 = Runtime.managed(Instance.new("Frame"))
	node65.Name = "frame_65"
	CollectionService:AddTag(node65, "LumlBase")
	CollectionService:AddTag(node65, "card")
	CollectionService:AddTag(node65, "e62")
	local corner_node65 = Runtime.managed(Instance.new("UICorner"))
	corner_node65.CornerRadius = UDim.new(0, 0)
	corner_node65.Parent = node65
	node65.Parent = node43
	table.insert(responsiveBindings, {
		parent = node43,
		target = node65,
		update = function(parentSize)
			node65.Size = UDim2.new(80 / parentSize.X, 0, 84 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node65,
		target = corner_node65,
		update = function(parentSize)
			corner_node65.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node43,
		target = node65,
		update = function(parentSize)
			node65.Position = UDim2.new(204 / parentSize.X, 0, 96 / parentSize.Y, 0)
		end,
	})

	local node66 = Runtime.managed(Instance.new("TextLabel"))
	node66.Name = "text_66"
	node66.Text = "🧙"
	CollectionService:AddTag(node66, "LumlBase")
	CollectionService:AddTag(node66, "t")
	CollectionService:AddTag(node66, "e60")
	node66.Parent = node65
	table.insert(responsiveBindings, {
		parent = node65,
		target = node66,
		update = function(parentSize)
			node66.Size = UDim2.new(80 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node65,
		target = node66,
		update = function(parentSize)
			node66.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node67 = Runtime.managed(Instance.new("TextLabel"))
	node67.Name = "text_67"
	node67.Text = "x8"
	CollectionService:AddTag(node67, "LumlBase")
	CollectionService:AddTag(node67, "t")
	CollectionService:AddTag(node67, "e61")
	node67.Parent = node65
	table.insert(responsiveBindings, {
		parent = node65,
		target = node67,
		update = function(parentSize)
			node67.Size = UDim2.new(80 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node65,
		target = node67,
		update = function(parentSize)
			node67.Position = UDim2.new(0, 0, 56 / parentSize.Y, 0)
		end,
	})

	local node68 = Runtime.managed(Instance.new("Frame"))
	node68.Name = "frame_68"
	CollectionService:AddTag(node68, "LumlBase")
	CollectionService:AddTag(node68, "card")
	CollectionService:AddTag(node68, "e65")
	local corner_node68 = Runtime.managed(Instance.new("UICorner"))
	corner_node68.CornerRadius = UDim.new(0, 0)
	corner_node68.Parent = node68
	node68.Parent = node43
	table.insert(responsiveBindings, {
		parent = node43,
		target = node68,
		update = function(parentSize)
			node68.Size = UDim2.new(80 / parentSize.X, 0, 84 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node68,
		target = corner_node68,
		update = function(parentSize)
			corner_node68.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node43,
		target = node68,
		update = function(parentSize)
			node68.Position = UDim2.new(296 / parentSize.X, 0, 96 / parentSize.Y, 0)
		end,
	})

	local node69 = Runtime.managed(Instance.new("TextLabel"))
	node69.Name = "text_69"
	node69.Text = "🐲"
	CollectionService:AddTag(node69, "LumlBase")
	CollectionService:AddTag(node69, "t")
	CollectionService:AddTag(node69, "e63")
	node69.Parent = node68
	table.insert(responsiveBindings, {
		parent = node68,
		target = node69,
		update = function(parentSize)
			node69.Size = UDim2.new(80 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node68,
		target = node69,
		update = function(parentSize)
			node69.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node70 = Runtime.managed(Instance.new("TextLabel"))
	node70.Name = "text_70"
	node70.Text = "x9"
	CollectionService:AddTag(node70, "LumlBase")
	CollectionService:AddTag(node70, "t")
	CollectionService:AddTag(node70, "e64")
	node70.Parent = node68
	table.insert(responsiveBindings, {
		parent = node68,
		target = node70,
		update = function(parentSize)
			node70.Size = UDim2.new(80 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node68,
		target = node70,
		update = function(parentSize)
			node70.Position = UDim2.new(0, 0, 56 / parentSize.Y, 0)
		end,
	})

	local node71 = Runtime.managed(Instance.new("Frame"))
	node71.Name = "frame_71"
	CollectionService:AddTag(node71, "LumlBase")
	CollectionService:AddTag(node71, "card")
	CollectionService:AddTag(node71, "e68")
	local corner_node71 = Runtime.managed(Instance.new("UICorner"))
	corner_node71.CornerRadius = UDim.new(0, 0)
	corner_node71.Parent = node71
	node71.Parent = node43
	table.insert(responsiveBindings, {
		parent = node43,
		target = node71,
		update = function(parentSize)
			node71.Size = UDim2.new(80 / parentSize.X, 0, 84 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node71,
		target = corner_node71,
		update = function(parentSize)
			corner_node71.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node43,
		target = node71,
		update = function(parentSize)
			node71.Position = UDim2.new(388 / parentSize.X, 0, 96 / parentSize.Y, 0)
		end,
	})

	local node72 = Runtime.managed(Instance.new("TextLabel"))
	node72.Name = "text_72"
	node72.Text = "🗡️"
	CollectionService:AddTag(node72, "LumlBase")
	CollectionService:AddTag(node72, "t")
	CollectionService:AddTag(node72, "e66")
	node72.Parent = node71
	table.insert(responsiveBindings, {
		parent = node71,
		target = node72,
		update = function(parentSize)
			node72.Size = UDim2.new(80 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node71,
		target = node72,
		update = function(parentSize)
			node72.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node73 = Runtime.managed(Instance.new("TextLabel"))
	node73.Name = "text_73"
	node73.Text = "x10"
	CollectionService:AddTag(node73, "LumlBase")
	CollectionService:AddTag(node73, "t")
	CollectionService:AddTag(node73, "e67")
	node73.Parent = node71
	table.insert(responsiveBindings, {
		parent = node71,
		target = node73,
		update = function(parentSize)
			node73.Size = UDim2.new(80 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node71,
		target = node73,
		update = function(parentSize)
			node73.Position = UDim2.new(0, 0, 56 / parentSize.Y, 0)
		end,
	})

	local node74 = Runtime.managed(Instance.new("Frame"))
	node74.Name = "pageSettings"
	node74.Visible = false
	CollectionService:AddTag(node74, "LumlBase")
	CollectionService:AddTag(node74, "t")
	CollectionService:AddTag(node74, "e90")
	node74.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node74,
		update = function(parentSize)
			node74.Size = UDim2.new(480 / parentSize.X, 0, 210 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node74,
		update = function(parentSize)
			node74.Position = UDim2.new(0, 0, 66 / parentSize.Y, 0)
		end,
	})

	local node75 = Runtime.managed(Instance.new("Frame"))
	node75.Name = "frame_75"
	CollectionService:AddTag(node75, "LumlBase")
	CollectionService:AddTag(node75, "card")
	CollectionService:AddTag(node75, "e71")
	local corner_node75 = Runtime.managed(Instance.new("UICorner"))
	corner_node75.CornerRadius = UDim.new(0, 0)
	corner_node75.Parent = node75
	node75.Parent = node74
	table.insert(responsiveBindings, {
		parent = node74,
		target = node75,
		update = function(parentSize)
			node75.Size = UDim2.new(448 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node75,
		target = corner_node75,
		update = function(parentSize)
			corner_node75.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node74,
		target = node75,
		update = function(parentSize)
			node75.Position = UDim2.new(16 / parentSize.X, 0, 0, 0)
		end,
	})

	local node76 = Runtime.managed(Instance.new("TextLabel"))
	node76.Name = "text_76"
	node76.Text = "Music"
	CollectionService:AddTag(node76, "LumlBase")
	CollectionService:AddTag(node76, "t")
	CollectionService:AddTag(node76, "e69")
	node76.Parent = node75
	table.insert(responsiveBindings, {
		parent = node75,
		target = node76,
		update = function(parentSize)
			node76.Size = UDim2.new(200 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node75,
		target = node76,
		update = function(parentSize)
			node76.Position = UDim2.new(16 / parentSize.X, 0, 0, 0)
		end,
	})

	local node77 = Runtime.managed(Instance.new("TextButton"))
	node77.Name = "toggle1"
	node77.Text = "On"
	CollectionService:AddTag(node77, "LumlBase")
	CollectionService:AddTag(node77, "b")
	CollectionService:AddTag(node77, "c2")
	CollectionService:AddTag(node77, "e70")
	local corner_node77 = Runtime.managed(Instance.new("UICorner"))
	corner_node77.CornerRadius = UDim.new(0, 0)
	corner_node77.Parent = node77
	node77.Parent = node75
	table.insert(responsiveBindings, {
		parent = node75,
		target = node77,
		update = function(parentSize)
			node77.Size = UDim2.new(88 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node77,
		target = corner_node77,
		update = function(parentSize)
			corner_node77.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node75,
		target = node77,
		update = function(parentSize)
			node77.Position = UDim2.new(348 / parentSize.X, 0, 4 / parentSize.Y, 0)
		end,
	})

	local node78 = Runtime.managed(Instance.new("Frame"))
	node78.Name = "frame_78"
	CollectionService:AddTag(node78, "LumlBase")
	CollectionService:AddTag(node78, "card")
	CollectionService:AddTag(node78, "e74")
	local corner_node78 = Runtime.managed(Instance.new("UICorner"))
	corner_node78.CornerRadius = UDim.new(0, 0)
	corner_node78.Parent = node78
	node78.Parent = node74
	table.insert(responsiveBindings, {
		parent = node74,
		target = node78,
		update = function(parentSize)
			node78.Size = UDim2.new(448 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node78,
		target = corner_node78,
		update = function(parentSize)
			corner_node78.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node74,
		target = node78,
		update = function(parentSize)
			node78.Position = UDim2.new(16 / parentSize.X, 0, 50 / parentSize.Y, 0)
		end,
	})

	local node79 = Runtime.managed(Instance.new("TextLabel"))
	node79.Name = "text_79"
	node79.Text = "Sounds"
	CollectionService:AddTag(node79, "LumlBase")
	CollectionService:AddTag(node79, "t")
	CollectionService:AddTag(node79, "e72")
	node79.Parent = node78
	table.insert(responsiveBindings, {
		parent = node78,
		target = node79,
		update = function(parentSize)
			node79.Size = UDim2.new(200 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node78,
		target = node79,
		update = function(parentSize)
			node79.Position = UDim2.new(16 / parentSize.X, 0, 0, 0)
		end,
	})

	local node80 = Runtime.managed(Instance.new("TextButton"))
	node80.Name = "toggle2"
	node80.Text = "On"
	CollectionService:AddTag(node80, "LumlBase")
	CollectionService:AddTag(node80, "b")
	CollectionService:AddTag(node80, "c2")
	CollectionService:AddTag(node80, "e73")
	local corner_node80 = Runtime.managed(Instance.new("UICorner"))
	corner_node80.CornerRadius = UDim.new(0, 0)
	corner_node80.Parent = node80
	node80.Parent = node78
	table.insert(responsiveBindings, {
		parent = node78,
		target = node80,
		update = function(parentSize)
			node80.Size = UDim2.new(88 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node80,
		target = corner_node80,
		update = function(parentSize)
			corner_node80.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node78,
		target = node80,
		update = function(parentSize)
			node80.Position = UDim2.new(348 / parentSize.X, 0, 4 / parentSize.Y, 0)
		end,
	})

	local node81 = Runtime.managed(Instance.new("Frame"))
	node81.Name = "frame_81"
	CollectionService:AddTag(node81, "LumlBase")
	CollectionService:AddTag(node81, "card")
	CollectionService:AddTag(node81, "e77")
	local corner_node81 = Runtime.managed(Instance.new("UICorner"))
	corner_node81.CornerRadius = UDim.new(0, 0)
	corner_node81.Parent = node81
	node81.Parent = node74
	table.insert(responsiveBindings, {
		parent = node74,
		target = node81,
		update = function(parentSize)
			node81.Size = UDim2.new(448 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node81,
		target = corner_node81,
		update = function(parentSize)
			corner_node81.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node74,
		target = node81,
		update = function(parentSize)
			node81.Position = UDim2.new(16 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node82 = Runtime.managed(Instance.new("TextLabel"))
	node82.Name = "text_82"
	node82.Text = "Chat bubbles"
	CollectionService:AddTag(node82, "LumlBase")
	CollectionService:AddTag(node82, "t")
	CollectionService:AddTag(node82, "e75")
	node82.Parent = node81
	table.insert(responsiveBindings, {
		parent = node81,
		target = node82,
		update = function(parentSize)
			node82.Size = UDim2.new(200 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node81,
		target = node82,
		update = function(parentSize)
			node82.Position = UDim2.new(16 / parentSize.X, 0, 0, 0)
		end,
	})

	local node83 = Runtime.managed(Instance.new("TextButton"))
	node83.Name = "toggle3"
	node83.Text = "On"
	CollectionService:AddTag(node83, "LumlBase")
	CollectionService:AddTag(node83, "b")
	CollectionService:AddTag(node83, "c2")
	CollectionService:AddTag(node83, "e76")
	local corner_node83 = Runtime.managed(Instance.new("UICorner"))
	corner_node83.CornerRadius = UDim.new(0, 0)
	corner_node83.Parent = node83
	node83.Parent = node81
	table.insert(responsiveBindings, {
		parent = node81,
		target = node83,
		update = function(parentSize)
			node83.Size = UDim2.new(88 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node83,
		target = corner_node83,
		update = function(parentSize)
			corner_node83.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node81,
		target = node83,
		update = function(parentSize)
			node83.Position = UDim2.new(348 / parentSize.X, 0, 4 / parentSize.Y, 0)
		end,
	})

	local node84 = Runtime.managed(Instance.new("Frame"))
	node84.Name = "frame_84"
	CollectionService:AddTag(node84, "LumlBase")
	CollectionService:AddTag(node84, "card")
	CollectionService:AddTag(node84, "e80")
	local corner_node84 = Runtime.managed(Instance.new("UICorner"))
	corner_node84.CornerRadius = UDim.new(0, 0)
	corner_node84.Parent = node84
	node84.Parent = node74
	table.insert(responsiveBindings, {
		parent = node74,
		target = node84,
		update = function(parentSize)
			node84.Size = UDim2.new(448 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node84,
		target = corner_node84,
		update = function(parentSize)
			corner_node84.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node74,
		target = node84,
		update = function(parentSize)
			node84.Position = UDim2.new(16 / parentSize.X, 0, 150 / parentSize.Y, 0)
		end,
	})

	local node85 = Runtime.managed(Instance.new("TextLabel"))
	node85.Name = "text_85"
	node85.Text = "Shadows"
	CollectionService:AddTag(node85, "LumlBase")
	CollectionService:AddTag(node85, "t")
	CollectionService:AddTag(node85, "e78")
	node85.Parent = node84
	table.insert(responsiveBindings, {
		parent = node84,
		target = node85,
		update = function(parentSize)
			node85.Size = UDim2.new(200 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node84,
		target = node85,
		update = function(parentSize)
			node85.Position = UDim2.new(16 / parentSize.X, 0, 0, 0)
		end,
	})

	local node86 = Runtime.managed(Instance.new("TextButton"))
	node86.Name = "toggle4"
	node86.Text = "On"
	CollectionService:AddTag(node86, "LumlBase")
	CollectionService:AddTag(node86, "b")
	CollectionService:AddTag(node86, "c2")
	CollectionService:AddTag(node86, "e79")
	local corner_node86 = Runtime.managed(Instance.new("UICorner"))
	corner_node86.CornerRadius = UDim.new(0, 0)
	corner_node86.Parent = node86
	node86.Parent = node84
	table.insert(responsiveBindings, {
		parent = node84,
		target = node86,
		update = function(parentSize)
			node86.Size = UDim2.new(88 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node86,
		target = corner_node86,
		update = function(parentSize)
			corner_node86.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node84,
		target = node86,
		update = function(parentSize)
			node86.Position = UDim2.new(348 / parentSize.X, 0, 4 / parentSize.Y, 0)
		end,
	})

	local node87 = Runtime.managed(Instance.new("Frame"))
	node87.Name = "pageButtons"
	node87.Visible = false
	CollectionService:AddTag(node87, "LumlBase")
	CollectionService:AddTag(node87, "t")
	CollectionService:AddTag(node87, "e91")
	node87.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node87,
		update = function(parentSize)
			node87.Size = UDim2.new(480 / parentSize.X, 0, 210 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = node87,
		update = function(parentSize)
			node87.Position = UDim2.new(0, 0, 66 / parentSize.Y, 0)
		end,
	})

	local node88 = Runtime.managed(Instance.new("TextButton"))
	node88.Name = "button_88"
	node88.Text = "Primary"
	CollectionService:AddTag(node88, "LumlBase")
	CollectionService:AddTag(node88, "b")
	CollectionService:AddTag(node88, "c0")
	CollectionService:AddTag(node88, "e81")
	local corner_node88 = Runtime.managed(Instance.new("UICorner"))
	corner_node88.CornerRadius = UDim.new(0, 0)
	corner_node88.Parent = node88
	node88.Parent = node87
	table.insert(responsiveBindings, {
		parent = node87,
		target = node88,
		update = function(parentSize)
			node88.Size = UDim2.new(104 / parentSize.X, 0, 46 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node88,
		target = corner_node88,
		update = function(parentSize)
			corner_node88.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node87,
		target = node88,
		update = function(parentSize)
			node88.Position = UDim2.new(16 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})

	local node89 = Runtime.managed(Instance.new("TextButton"))
	node89.Name = "button_89"
	node89.Text = "Magic"
	CollectionService:AddTag(node89, "LumlBase")
	CollectionService:AddTag(node89, "b")
	CollectionService:AddTag(node89, "c1")
	CollectionService:AddTag(node89, "e82")
	local corner_node89 = Runtime.managed(Instance.new("UICorner"))
	corner_node89.CornerRadius = UDim.new(0, 0)
	corner_node89.Parent = node89
	node89.Parent = node87
	table.insert(responsiveBindings, {
		parent = node87,
		target = node89,
		update = function(parentSize)
			node89.Size = UDim2.new(104 / parentSize.X, 0, 46 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node89,
		target = corner_node89,
		update = function(parentSize)
			corner_node89.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node87,
		target = node89,
		update = function(parentSize)
			node89.Position = UDim2.new(130 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})

	local node90 = Runtime.managed(Instance.new("TextButton"))
	node90.Name = "button_90"
	node90.Text = "Success"
	CollectionService:AddTag(node90, "LumlBase")
	CollectionService:AddTag(node90, "b")
	CollectionService:AddTag(node90, "c2")
	CollectionService:AddTag(node90, "e83")
	local corner_node90 = Runtime.managed(Instance.new("UICorner"))
	corner_node90.CornerRadius = UDim.new(0, 0)
	corner_node90.Parent = node90
	node90.Parent = node87
	table.insert(responsiveBindings, {
		parent = node87,
		target = node90,
		update = function(parentSize)
			node90.Size = UDim2.new(104 / parentSize.X, 0, 46 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node90,
		target = corner_node90,
		update = function(parentSize)
			corner_node90.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node87,
		target = node90,
		update = function(parentSize)
			node90.Position = UDim2.new(244 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})

	local node91 = Runtime.managed(Instance.new("TextButton"))
	node91.Name = "button_91"
	node91.Text = "Reward"
	CollectionService:AddTag(node91, "LumlBase")
	CollectionService:AddTag(node91, "b")
	CollectionService:AddTag(node91, "c3")
	CollectionService:AddTag(node91, "e84")
	local corner_node91 = Runtime.managed(Instance.new("UICorner"))
	corner_node91.CornerRadius = UDim.new(0, 0)
	corner_node91.Parent = node91
	node91.Parent = node87
	table.insert(responsiveBindings, {
		parent = node87,
		target = node91,
		update = function(parentSize)
			node91.Size = UDim2.new(104 / parentSize.X, 0, 46 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node91,
		target = corner_node91,
		update = function(parentSize)
			corner_node91.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node87,
		target = node91,
		update = function(parentSize)
			node91.Position = UDim2.new(358 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})

	local node92 = Runtime.managed(Instance.new("TextButton"))
	node92.Name = "button_92"
	node92.Text = "Big call to action"
	CollectionService:AddTag(node92, "LumlBase")
	CollectionService:AddTag(node92, "b")
	CollectionService:AddTag(node92, "c0")
	CollectionService:AddTag(node92, "e85")
	local corner_node92 = Runtime.managed(Instance.new("UICorner"))
	corner_node92.CornerRadius = UDim.new(0, 0)
	corner_node92.Parent = node92
	node92.Parent = node87
	table.insert(responsiveBindings, {
		parent = node87,
		target = node92,
		update = function(parentSize)
			node92.Size = UDim2.new(320 / parentSize.X, 0, 64 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node92,
		target = corner_node92,
		update = function(parentSize)
			corner_node92.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node87,
		target = node92,
		update = function(parentSize)
			node92.Position = UDim2.new(80 / parentSize.X, 0, 86 / parentSize.Y, 0)
		end,
	})

	local node93 = Runtime.managed(Instance.new("TextButton"))
	node93.Name = "button_93"
	node93.Text = "Small"
	CollectionService:AddTag(node93, "LumlBase")
	CollectionService:AddTag(node93, "b")
	CollectionService:AddTag(node93, "c1")
	CollectionService:AddTag(node93, "e86")
	local corner_node93 = Runtime.managed(Instance.new("UICorner"))
	corner_node93.CornerRadius = UDim.new(0, 0)
	corner_node93.Parent = node93
	node93.Parent = node87
	table.insert(responsiveBindings, {
		parent = node87,
		target = node93,
		update = function(parentSize)
			node93.Size = UDim2.new(80 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node93,
		target = corner_node93,
		update = function(parentSize)
			corner_node93.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node87,
		target = node93,
		update = function(parentSize)
			node93.Position = UDim2.new(110 / parentSize.X, 0, 172 / parentSize.Y, 0)
		end,
	})

	local node94 = Runtime.managed(Instance.new("TextButton"))
	node94.Name = "button_94"
	node94.Text = "Medium"
	CollectionService:AddTag(node94, "LumlBase")
	CollectionService:AddTag(node94, "b")
	CollectionService:AddTag(node94, "c2")
	CollectionService:AddTag(node94, "e87")
	local corner_node94 = Runtime.managed(Instance.new("UICorner"))
	corner_node94.CornerRadius = UDim.new(0, 0)
	corner_node94.Parent = node94
	node94.Parent = node87
	table.insert(responsiveBindings, {
		parent = node87,
		target = node94,
		update = function(parentSize)
			node94.Size = UDim2.new(110 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node94,
		target = corner_node94,
		update = function(parentSize)
			corner_node94.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node87,
		target = node94,
		update = function(parentSize)
			node94.Position = UDim2.new(200 / parentSize.X, 0, 168 / parentSize.Y, 0)
		end,
	})

	local node95 = Runtime.managed(Instance.new("Frame"))
	node95.Name = "toast"
	node95.Visible = false
	CollectionService:AddTag(node95, "LumlBase")
	CollectionService:AddTag(node95, "box")
	CollectionService:AddTag(node95, "e96")
	local corner_node95 = Runtime.managed(Instance.new("UICorner"))
	corner_node95.CornerRadius = UDim.new(0, 0)
	corner_node95.Parent = node95
	node95.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node95,
		update = function(parentSize)
			node95.Size = UDim2.new(260 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node95,
		target = corner_node95,
		update = function(parentSize)
			corner_node95.CornerRadius = UDim.new(0, 10)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node95,
		update = function(parentSize)
			node95.Position = UDim2.new(0.5 + -130 / parentSize.X, 0, 1 + -136 / parentSize.Y, 0)
		end,
	})

	local node96 = Runtime.managed(Instance.new("TextLabel"))
	node96.Name = "toastText"
	node96.Text = ""
	CollectionService:AddTag(node96, "LumlBase")
	CollectionService:AddTag(node96, "t")
	CollectionService:AddTag(node96, "e95")
	node96.Parent = node95
	table.insert(responsiveBindings, {
		parent = node95,
		target = node96,
		update = function(parentSize)
			node96.Size = UDim2.new(260 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["openShop"] = node14,
		["openBag"] = node15,
		["openSettings"] = node16,
		["openButtons"] = node17,
		["slot1"] = node19,
		["slot2"] = node20,
		["slot3"] = node21,
		["slot4"] = node22,
		["slot5"] = node23,
		["panel"] = node24,
		["title"] = node25,
		["close"] = node26,
		["pageShop"] = node27,
		["buy1"] = node32,
		["buy2"] = node37,
		["buy3"] = node42,
		["pageBag"] = node43,
		["pageSettings"] = node74,
		["toggle1"] = node77,
		["toggle2"] = node80,
		["toggle3"] = node83,
		["toggle4"] = node86,
		["pageButtons"] = node87,
		["toast"] = node95,
		["toastText"] = node96,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return VariantC