local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local CuteShowcase = {}

function CuteShowcase.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "CuteShowcase"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "CuteShowcaseStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "CuteShowcaseStyleLink"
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
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".pink", 30, {
		["BackgroundColor3"] = Color3.fromHex("ff7eb6"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".mint", 40, {
		["BackgroundColor3"] = Color3.fromHex("53d6a7"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".lilac", 50, {
		["BackgroundColor3"] = Color3.fromHex("b48cff"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".sun", 60, {
		["BackgroundColor3"] = Color3.fromHex("ffb648"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".box", 70, {
		["BackgroundColor3"] = Color3.fromHex("fff3f8"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".box::UICorner", 70, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".box::UIStroke", 70, {
		["Color"] = Color3.fromHex("ff9cc8"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".card", 80, {
		["BackgroundColor3"] = Color3.fromHex("ffffff"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".card::UICorner", 80, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".card::UIStroke", 80, {
		["Color"] = Color3.fromHex("ffd0e4"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".e1", 90, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e2", 100, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e3", 110, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e4", 120, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e5", 130, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e6", 140, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e7", 150, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e8", 160, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e9", 170, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e10", 180, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e11", 190, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e12", 200, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e13", 210, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e14", 220, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e15", 230, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e16", 240, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e17", 250, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e18", 260, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e19", 270, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e20", 280, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e21", 290, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e22", 300, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e23", 310, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e24", 320, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e25", 330, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e26", 340, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e27", 350, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e28", 360, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e29", 370, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e30", 380, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e31", 390, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e32", 400, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e33", 410, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e34", 420, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e35", 430, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e36", 440, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e37", 450, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e38", 460, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e39", 470, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e40", 480, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e41", 490, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e42", 500, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e43", 510, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e44", 520, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e45", 530, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e46", 540, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e47", 550, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e48", 560, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e49", 570, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e50", 580, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e51", 590, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e52", 600, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e53", 610, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e54", 620, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e55", 630, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e56", 640, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e57", 650, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e58", 660, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e59", 670, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e60", 680, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e61", 690, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e62", 700, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e63", 710, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e64", 720, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e65", 730, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e66", 740, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e67", 750, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e68", 760, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e69", 770, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e70", 780, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e71", 790, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e72", 800, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e73", 810, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e74", 820, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e75", 830, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e76", 840, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e77", 850, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e78", 860, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e79", 870, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e80", 880, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e81", 890, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e82", 900, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e83", 910, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e84", 920, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e85", 930, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e86", 940, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e87", 950, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e88", 960, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e89", 970, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e90", 980, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e91", 990, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e92", 1000, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e93", 1010, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e94", 1020, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e95", 1030, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e96", 1040, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".e97", 1050, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".pink:Hover", 1060, {
		["BackgroundColor3"] = Color3.fromHex("ff9cc8"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".mint:Hover", 1070, {
		["BackgroundColor3"] = Color3.fromHex("74e6bd"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".lilac:Hover", 1080, {
		["BackgroundColor3"] = Color3.fromHex("c7a8ff"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".sun:Hover", 1090, {
		["BackgroundColor3"] = Color3.fromHex("ffc873"),
		["BackgroundTransparency"] = 0,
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
		["AnchorPoint"] = Vector2.new(1, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_6", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_7", 1110, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(1, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_8", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#openShop", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#openBag", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#openSettings", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#openButtons", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_13", 1110, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(1, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_14", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_15", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_16", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_17", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#hotbar", 1110, {
		["Position"] = UDim2.new(0.5, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 1),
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
	Runtime.addStyleRule(styleSheet, "#slot6", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#panel", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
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
	Runtime.addStyleRule(styleSheet, "#frame_29", 1110, {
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
	Runtime.addStyleRule(styleSheet, "#text_32", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#buy1", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_34", 1110, {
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
	Runtime.addStyleRule(styleSheet, "#text_37", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#buy2", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_39", 1110, {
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
	Runtime.addStyleRule(styleSheet, "#text_42", 1110, {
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
	Runtime.addStyleRule(styleSheet, "#frame_45", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_46", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_47", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_48", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_49", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_50", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_51", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_52", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_53", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_54", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_55", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_56", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_57", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_58", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_59", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_60", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_61", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_62", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_63", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_64", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_65", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_66", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_67", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_68", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_69", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_70", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_71", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_72", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_73", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_74", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#pageSettings", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_76", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_77", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toggle1", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_79", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_80", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toggle2", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_82", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_83", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toggle3", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_85", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_86", 1110, {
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
	Runtime.addStyleRule(styleSheet, "#button_95", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#button_96", 1110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toast", 1110, {
		["Position"] = UDim2.new(0.35, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_2", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_6", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_8", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#openShop", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#openBag", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#openSettings", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#openButtons", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_14", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_15", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#slot1", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#slot2", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#slot3", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#slot4", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#slot5", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#slot6", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#title", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#close", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_30", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_31", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_32", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#buy1", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_35", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_36", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_37", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#buy2", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_40", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_41", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_42", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#buy3", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_46", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_47", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_49", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_50", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_52", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_53", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_55", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_56", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_58", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_59", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_61", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_62", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_64", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_65", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_67", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_68", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_70", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_71", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_73", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_74", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_77", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#toggle1", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_80", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#toggle2", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_83", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#toggle3", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_86", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#toggle4", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#button_89", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#button_90", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#button_91", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#button_92", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#button_93", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#button_94", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#button_95", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#button_96", 1100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#toast", 1100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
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
			node1.Size = UDim2.new(220 / parentSize.X, 0, 64 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = corner_node1,
		update = function(parentSize)
			corner_node1.CornerRadius = UDim.new(0, 22)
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
	node2.Text = "🐰 Mimi  •  Lv 12"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "t")
	CollectionService:AddTag(node2, "e1")
	node2.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node2,
		update = function(parentSize)
			node2.Size = UDim2.new(220 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node2,
		update = function(parentSize)
			node2.Position = UDim2.new(0, 0, 4 / parentSize.Y, 0)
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
			corner_node3.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node3,
		update = function(parentSize)
			node3.Position = UDim2.new(16 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("Frame"))
	node4.Name = "frame_4"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "mint")
	CollectionService:AddTag(node4, "e2")
	node4.Parent = node3
	table.insert(responsiveBindings, {
		parent = node3,
		target = node4,
		update = function(parentSize)
			node4.Size = UDim2.new(124 / parentSize.X, 0, 14 / parentSize.Y, 0)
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
			node5.Size = UDim2.new(130 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node5,
		target = corner_node5,
		update = function(parentSize)
			corner_node5.CornerRadius = UDim.new(0, 22)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node5,
		update = function(parentSize)
			node5.Position = UDim2.new(1 - 16 / parentSize.X, 0, 56 / parentSize.Y, 0)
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
			node6.Size = UDim2.new(130 / parentSize.X, 0, 44 / parentSize.Y, 0)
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
			node7.Size = UDim2.new(130 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node7,
		target = corner_node7,
		update = function(parentSize)
			corner_node7.CornerRadius = UDim.new(0, 22)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node7,
		update = function(parentSize)
			node7.Position = UDim2.new(1 - 16 / parentSize.X, 0, 108 / parentSize.Y, 0)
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
			node8.Size = UDim2.new(130 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})

	local node9 = Runtime.managed(Instance.new("TextButton"))
	node9.Name = "openShop"
	node9.Text = "🛍️ Shop"
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "b")
	CollectionService:AddTag(node9, "pink")
	CollectionService:AddTag(node9, "e9")
	local corner_node9 = Runtime.managed(Instance.new("UICorner"))
	corner_node9.CornerRadius = UDim.new(0, 0)
	corner_node9.Parent = node9
	node9.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node9,
		update = function(parentSize)
			node9.Size = UDim2.new(130 / parentSize.X, 0, 46 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = corner_node9,
		update = function(parentSize)
			corner_node9.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node9,
		update = function(parentSize)
			node9.Position = UDim2.new(16 / parentSize.X, 0, 140 / parentSize.Y, 0)
		end,
	})

	local node10 = Runtime.managed(Instance.new("TextButton"))
	node10.Name = "openBag"
	node10.Text = "🎒 Bag"
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "b")
	CollectionService:AddTag(node10, "lilac")
	CollectionService:AddTag(node10, "e10")
	local corner_node10 = Runtime.managed(Instance.new("UICorner"))
	corner_node10.CornerRadius = UDim.new(0, 0)
	corner_node10.Parent = node10
	node10.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node10,
		update = function(parentSize)
			node10.Size = UDim2.new(130 / parentSize.X, 0, 46 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node10,
		target = corner_node10,
		update = function(parentSize)
			corner_node10.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node10,
		update = function(parentSize)
			node10.Position = UDim2.new(16 / parentSize.X, 0, 196 / parentSize.Y, 0)
		end,
	})

	local node11 = Runtime.managed(Instance.new("TextButton"))
	node11.Name = "openSettings"
	node11.Text = "⚙️ Settings"
	CollectionService:AddTag(node11, "LumlBase")
	CollectionService:AddTag(node11, "b")
	CollectionService:AddTag(node11, "mint")
	CollectionService:AddTag(node11, "e11")
	local corner_node11 = Runtime.managed(Instance.new("UICorner"))
	corner_node11.CornerRadius = UDim.new(0, 0)
	corner_node11.Parent = node11
	node11.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node11,
		update = function(parentSize)
			node11.Size = UDim2.new(130 / parentSize.X, 0, 46 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node11,
		target = corner_node11,
		update = function(parentSize)
			corner_node11.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node11,
		update = function(parentSize)
			node11.Position = UDim2.new(16 / parentSize.X, 0, 252 / parentSize.Y, 0)
		end,
	})

	local node12 = Runtime.managed(Instance.new("TextButton"))
	node12.Name = "openButtons"
	node12.Text = "✨ Buttons"
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "b")
	CollectionService:AddTag(node12, "sun")
	CollectionService:AddTag(node12, "e12")
	local corner_node12 = Runtime.managed(Instance.new("UICorner"))
	corner_node12.CornerRadius = UDim.new(0, 0)
	corner_node12.Parent = node12
	node12.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(130 / parentSize.X, 0, 46 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = corner_node12,
		update = function(parentSize)
			corner_node12.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node12,
		update = function(parentSize)
			node12.Position = UDim2.new(16 / parentSize.X, 0, 308 / parentSize.Y, 0)
		end,
	})

	local node13 = Runtime.managed(Instance.new("Frame"))
	node13.Name = "frame_13"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "box")
	CollectionService:AddTag(node13, "e17")
	local corner_node13 = Runtime.managed(Instance.new("UICorner"))
	corner_node13.CornerRadius = UDim.new(0, 0)
	corner_node13.Parent = node13
	node13.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node13,
		update = function(parentSize)
			node13.Size = UDim2.new(180 / parentSize.X, 0, 110 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node13,
		target = corner_node13,
		update = function(parentSize)
			corner_node13.CornerRadius = UDim.new(0, 22)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node13,
		update = function(parentSize)
			node13.Position = UDim2.new(1 - 16 / parentSize.X, 0, 170 / parentSize.Y, 0)
		end,
	})

	local node14 = Runtime.managed(Instance.new("TextLabel"))
	node14.Name = "text_14"
	node14.Text = "🌸 Daily quest"
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "t")
	CollectionService:AddTag(node14, "e13")
	node14.Parent = node13
	table.insert(responsiveBindings, {
		parent = node13,
		target = node14,
		update = function(parentSize)
			node14.Size = UDim2.new(180 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node13,
		target = node14,
		update = function(parentSize)
			node14.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node15 = Runtime.managed(Instance.new("TextLabel"))
	node15.Name = "text_15"
	node15.Text = "Pick 5 flowers  3/5"
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "t")
	CollectionService:AddTag(node15, "e14")
	node15.Parent = node13
	table.insert(responsiveBindings, {
		parent = node13,
		target = node15,
		update = function(parentSize)
			node15.Size = UDim2.new(180 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node13,
		target = node15,
		update = function(parentSize)
			node15.Position = UDim2.new(0, 0, 38 / parentSize.Y, 0)
		end,
	})

	local node16 = Runtime.managed(Instance.new("Frame"))
	node16.Name = "frame_16"
	CollectionService:AddTag(node16, "LumlBase")
	CollectionService:AddTag(node16, "card")
	CollectionService:AddTag(node16, "e16")
	local corner_node16 = Runtime.managed(Instance.new("UICorner"))
	corner_node16.CornerRadius = UDim.new(0, 0)
	corner_node16.Parent = node16
	node16.Parent = node13
	table.insert(responsiveBindings, {
		parent = node13,
		target = node16,
		update = function(parentSize)
			node16.Size = UDim2.new(140 / parentSize.X, 0, 14 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node16,
		target = corner_node16,
		update = function(parentSize)
			corner_node16.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node13,
		target = node16,
		update = function(parentSize)
			node16.Position = UDim2.new(20 / parentSize.X, 0, 78 / parentSize.Y, 0)
		end,
	})

	local node17 = Runtime.managed(Instance.new("Frame"))
	node17.Name = "frame_17"
	CollectionService:AddTag(node17, "LumlBase")
	CollectionService:AddTag(node17, "pink")
	CollectionService:AddTag(node17, "e15")
	node17.Parent = node16
	table.insert(responsiveBindings, {
		parent = node16,
		target = node17,
		update = function(parentSize)
			node17.Size = UDim2.new(84 / parentSize.X, 0, 14 / parentSize.Y, 0)
		end,
	})

	local node18 = Runtime.managed(Instance.new("Frame"))
	node18.Name = "hotbar"
	CollectionService:AddTag(node18, "LumlBase")
	CollectionService:AddTag(node18, "box")
	CollectionService:AddTag(node18, "e24")
	local corner_node18 = Runtime.managed(Instance.new("UICorner"))
	corner_node18.CornerRadius = UDim.new(0, 0)
	corner_node18.Parent = node18
	node18.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node18,
		update = function(parentSize)
			node18.Size = UDim2.new(380 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = corner_node18,
		update = function(parentSize)
			corner_node18.CornerRadius = UDim.new(0, 22)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node18,
		update = function(parentSize)
			node18.Position = UDim2.new(0.5, 0, 1 - 12 / parentSize.Y, 0)
		end,
	})

	local node19 = Runtime.managed(Instance.new("TextButton"))
	node19.Name = "slot1"
	node19.Text = "🍓"
	CollectionService:AddTag(node19, "LumlBase")
	CollectionService:AddTag(node19, "b")
	CollectionService:AddTag(node19, "pink")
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
			corner_node19.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = node19,
		update = function(parentSize)
			node19.Position = UDim2.new(8 / parentSize.X, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node20 = Runtime.managed(Instance.new("TextButton"))
	node20.Name = "slot2"
	node20.Text = "🪄"
	CollectionService:AddTag(node20, "LumlBase")
	CollectionService:AddTag(node20, "b")
	CollectionService:AddTag(node20, "lilac")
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
			corner_node20.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = node20,
		update = function(parentSize)
			node20.Position = UDim2.new(70 / parentSize.X, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node21 = Runtime.managed(Instance.new("TextButton"))
	node21.Name = "slot3"
	node21.Text = "🧁"
	CollectionService:AddTag(node21, "LumlBase")
	CollectionService:AddTag(node21, "b")
	CollectionService:AddTag(node21, "lilac")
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
			corner_node21.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = node21,
		update = function(parentSize)
			node21.Position = UDim2.new(132 / parentSize.X, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node22 = Runtime.managed(Instance.new("TextButton"))
	node22.Name = "slot4"
	node22.Text = "🎈"
	CollectionService:AddTag(node22, "LumlBase")
	CollectionService:AddTag(node22, "b")
	CollectionService:AddTag(node22, "lilac")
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
			corner_node22.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = node22,
		update = function(parentSize)
			node22.Position = UDim2.new(194 / parentSize.X, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node23 = Runtime.managed(Instance.new("TextButton"))
	node23.Name = "slot5"
	node23.Text = "🌷"
	CollectionService:AddTag(node23, "LumlBase")
	CollectionService:AddTag(node23, "b")
	CollectionService:AddTag(node23, "lilac")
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
			corner_node23.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = node23,
		update = function(parentSize)
			node23.Position = UDim2.new(256 / parentSize.X, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node24 = Runtime.managed(Instance.new("TextButton"))
	node24.Name = "slot6"
	node24.Text = "🍭"
	CollectionService:AddTag(node24, "LumlBase")
	CollectionService:AddTag(node24, "b")
	CollectionService:AddTag(node24, "lilac")
	CollectionService:AddTag(node24, "e23")
	local corner_node24 = Runtime.managed(Instance.new("UICorner"))
	corner_node24.CornerRadius = UDim.new(0, 0)
	corner_node24.Parent = node24
	node24.Parent = node18
	table.insert(responsiveBindings, {
		parent = node18,
		target = node24,
		update = function(parentSize)
			node24.Size = UDim2.new(54 / parentSize.X, 0, 54 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = corner_node24,
		update = function(parentSize)
			corner_node24.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = node24,
		update = function(parentSize)
			node24.Position = UDim2.new(318 / parentSize.X, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node25 = Runtime.managed(Instance.new("Frame"))
	node25.Name = "panel"
	node25.Visible = false
	CollectionService:AddTag(node25, "LumlBase")
	CollectionService:AddTag(node25, "box")
	CollectionService:AddTag(node25, "e96")
	local corner_node25 = Runtime.managed(Instance.new("UICorner"))
	corner_node25.CornerRadius = UDim.new(0, 0)
	corner_node25.Parent = node25
	node25.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node25,
		update = function(parentSize)
			node25.Size = UDim2.new(480 / parentSize.X, 0, 310 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = corner_node25,
		update = function(parentSize)
			corner_node25.CornerRadius = UDim.new(0, 22)
		end,
	})

	local node26 = Runtime.managed(Instance.new("TextLabel"))
	node26.Name = "title"
	node26.Text = "Shop"
	CollectionService:AddTag(node26, "LumlBase")
	CollectionService:AddTag(node26, "t")
	CollectionService:AddTag(node26, "e94")
	node26.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node26,
		update = function(parentSize)
			node26.Size = UDim2.new(240 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node26,
		update = function(parentSize)
			node26.Position = UDim2.new(20 / parentSize.X, 0, 14 / parentSize.Y, 0)
		end,
	})

	local node27 = Runtime.managed(Instance.new("TextButton"))
	node27.Name = "close"
	node27.Text = "✕"
	CollectionService:AddTag(node27, "LumlBase")
	CollectionService:AddTag(node27, "b")
	CollectionService:AddTag(node27, "pink")
	CollectionService:AddTag(node27, "e95")
	local corner_node27 = Runtime.managed(Instance.new("UICorner"))
	corner_node27.CornerRadius = UDim.new(0, 0)
	corner_node27.Parent = node27
	node27.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node27,
		update = function(parentSize)
			node27.Size = UDim2.new(42 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node27,
		target = corner_node27,
		update = function(parentSize)
			corner_node27.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node27,
		update = function(parentSize)
			node27.Position = UDim2.new(422 / parentSize.X, 0, 14 / parentSize.Y, 0)
		end,
	})

	local node28 = Runtime.managed(Instance.new("Frame"))
	node28.Name = "pageShop"
	node28.Visible = false
	CollectionService:AddTag(node28, "LumlBase")
	CollectionService:AddTag(node28, "t")
	CollectionService:AddTag(node28, "e90")
	node28.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node28,
		update = function(parentSize)
			node28.Size = UDim2.new(480 / parentSize.X, 0, 230 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node28,
		update = function(parentSize)
			node28.Position = UDim2.new(0, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node29 = Runtime.managed(Instance.new("Frame"))
	node29.Name = "frame_29"
	CollectionService:AddTag(node29, "LumlBase")
	CollectionService:AddTag(node29, "card")
	CollectionService:AddTag(node29, "e29")
	local corner_node29 = Runtime.managed(Instance.new("UICorner"))
	corner_node29.CornerRadius = UDim.new(0, 0)
	corner_node29.Parent = node29
	node29.Parent = node28
	table.insert(responsiveBindings, {
		parent = node28,
		target = node29,
		update = function(parentSize)
			node29.Size = UDim2.new(144 / parentSize.X, 0, 206 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node29,
		target = corner_node29,
		update = function(parentSize)
			corner_node29.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node28,
		target = node29,
		update = function(parentSize)
			node29.Position = UDim2.new(16 / parentSize.X, 0, 0, 0)
		end,
	})

	local node30 = Runtime.managed(Instance.new("TextLabel"))
	node30.Name = "text_30"
	node30.Text = "🎀"
	CollectionService:AddTag(node30, "LumlBase")
	CollectionService:AddTag(node30, "t")
	CollectionService:AddTag(node30, "e25")
	node30.Parent = node29
	table.insert(responsiveBindings, {
		parent = node29,
		target = node30,
		update = function(parentSize)
			node30.Size = UDim2.new(144 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node29,
		target = node30,
		update = function(parentSize)
			node30.Position = UDim2.new(0, 0, 10 / parentSize.Y, 0)
		end,
	})

	local node31 = Runtime.managed(Instance.new("TextLabel"))
	node31.Name = "text_31"
	node31.Text = "Bow"
	CollectionService:AddTag(node31, "LumlBase")
	CollectionService:AddTag(node31, "t")
	CollectionService:AddTag(node31, "e26")
	node31.Parent = node29
	table.insert(responsiveBindings, {
		parent = node29,
		target = node31,
		update = function(parentSize)
			node31.Size = UDim2.new(144 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node29,
		target = node31,
		update = function(parentSize)
			node31.Position = UDim2.new(0, 0, 88 / parentSize.Y, 0)
		end,
	})

	local node32 = Runtime.managed(Instance.new("TextLabel"))
	node32.Name = "text_32"
	node32.Text = "🪙 250"
	CollectionService:AddTag(node32, "LumlBase")
	CollectionService:AddTag(node32, "t")
	CollectionService:AddTag(node32, "e27")
	node32.Parent = node29
	table.insert(responsiveBindings, {
		parent = node29,
		target = node32,
		update = function(parentSize)
			node32.Size = UDim2.new(144 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node29,
		target = node32,
		update = function(parentSize)
			node32.Position = UDim2.new(0, 0, 118 / parentSize.Y, 0)
		end,
	})

	local node33 = Runtime.managed(Instance.new("TextButton"))
	node33.Name = "buy1"
	node33.Text = "Buy"
	CollectionService:AddTag(node33, "LumlBase")
	CollectionService:AddTag(node33, "b")
	CollectionService:AddTag(node33, "mint")
	CollectionService:AddTag(node33, "e28")
	local corner_node33 = Runtime.managed(Instance.new("UICorner"))
	corner_node33.CornerRadius = UDim.new(0, 0)
	corner_node33.Parent = node33
	node33.Parent = node29
	table.insert(responsiveBindings, {
		parent = node29,
		target = node33,
		update = function(parentSize)
			node33.Size = UDim2.new(112 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node33,
		target = corner_node33,
		update = function(parentSize)
			corner_node33.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node29,
		target = node33,
		update = function(parentSize)
			node33.Position = UDim2.new(16 / parentSize.X, 0, 152 / parentSize.Y, 0)
		end,
	})

	local node34 = Runtime.managed(Instance.new("Frame"))
	node34.Name = "frame_34"
	CollectionService:AddTag(node34, "LumlBase")
	CollectionService:AddTag(node34, "card")
	CollectionService:AddTag(node34, "e34")
	local corner_node34 = Runtime.managed(Instance.new("UICorner"))
	corner_node34.CornerRadius = UDim.new(0, 0)
	corner_node34.Parent = node34
	node34.Parent = node28
	table.insert(responsiveBindings, {
		parent = node28,
		target = node34,
		update = function(parentSize)
			node34.Size = UDim2.new(144 / parentSize.X, 0, 206 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node34,
		target = corner_node34,
		update = function(parentSize)
			corner_node34.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node28,
		target = node34,
		update = function(parentSize)
			node34.Position = UDim2.new(172 / parentSize.X, 0, 0, 0)
		end,
	})

	local node35 = Runtime.managed(Instance.new("TextLabel"))
	node35.Name = "text_35"
	node35.Text = "👑"
	CollectionService:AddTag(node35, "LumlBase")
	CollectionService:AddTag(node35, "t")
	CollectionService:AddTag(node35, "e30")
	node35.Parent = node34
	table.insert(responsiveBindings, {
		parent = node34,
		target = node35,
		update = function(parentSize)
			node35.Size = UDim2.new(144 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node34,
		target = node35,
		update = function(parentSize)
			node35.Position = UDim2.new(0, 0, 10 / parentSize.Y, 0)
		end,
	})

	local node36 = Runtime.managed(Instance.new("TextLabel"))
	node36.Name = "text_36"
	node36.Text = "Tiara"
	CollectionService:AddTag(node36, "LumlBase")
	CollectionService:AddTag(node36, "t")
	CollectionService:AddTag(node36, "e31")
	node36.Parent = node34
	table.insert(responsiveBindings, {
		parent = node34,
		target = node36,
		update = function(parentSize)
			node36.Size = UDim2.new(144 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node34,
		target = node36,
		update = function(parentSize)
			node36.Position = UDim2.new(0, 0, 88 / parentSize.Y, 0)
		end,
	})

	local node37 = Runtime.managed(Instance.new("TextLabel"))
	node37.Name = "text_37"
	node37.Text = "🪙 900"
	CollectionService:AddTag(node37, "LumlBase")
	CollectionService:AddTag(node37, "t")
	CollectionService:AddTag(node37, "e32")
	node37.Parent = node34
	table.insert(responsiveBindings, {
		parent = node34,
		target = node37,
		update = function(parentSize)
			node37.Size = UDim2.new(144 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node34,
		target = node37,
		update = function(parentSize)
			node37.Position = UDim2.new(0, 0, 118 / parentSize.Y, 0)
		end,
	})

	local node38 = Runtime.managed(Instance.new("TextButton"))
	node38.Name = "buy2"
	node38.Text = "Buy"
	CollectionService:AddTag(node38, "LumlBase")
	CollectionService:AddTag(node38, "b")
	CollectionService:AddTag(node38, "mint")
	CollectionService:AddTag(node38, "e33")
	local corner_node38 = Runtime.managed(Instance.new("UICorner"))
	corner_node38.CornerRadius = UDim.new(0, 0)
	corner_node38.Parent = node38
	node38.Parent = node34
	table.insert(responsiveBindings, {
		parent = node34,
		target = node38,
		update = function(parentSize)
			node38.Size = UDim2.new(112 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node38,
		target = corner_node38,
		update = function(parentSize)
			corner_node38.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node34,
		target = node38,
		update = function(parentSize)
			node38.Position = UDim2.new(16 / parentSize.X, 0, 152 / parentSize.Y, 0)
		end,
	})

	local node39 = Runtime.managed(Instance.new("Frame"))
	node39.Name = "frame_39"
	CollectionService:AddTag(node39, "LumlBase")
	CollectionService:AddTag(node39, "card")
	CollectionService:AddTag(node39, "e39")
	local corner_node39 = Runtime.managed(Instance.new("UICorner"))
	corner_node39.CornerRadius = UDim.new(0, 0)
	corner_node39.Parent = node39
	node39.Parent = node28
	table.insert(responsiveBindings, {
		parent = node28,
		target = node39,
		update = function(parentSize)
			node39.Size = UDim2.new(144 / parentSize.X, 0, 206 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = corner_node39,
		update = function(parentSize)
			corner_node39.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node28,
		target = node39,
		update = function(parentSize)
			node39.Position = UDim2.new(328 / parentSize.X, 0, 0, 0)
		end,
	})

	local node40 = Runtime.managed(Instance.new("TextLabel"))
	node40.Name = "text_40"
	node40.Text = "🦋"
	CollectionService:AddTag(node40, "LumlBase")
	CollectionService:AddTag(node40, "t")
	CollectionService:AddTag(node40, "e35")
	node40.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node40,
		update = function(parentSize)
			node40.Size = UDim2.new(144 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node40,
		update = function(parentSize)
			node40.Position = UDim2.new(0, 0, 10 / parentSize.Y, 0)
		end,
	})

	local node41 = Runtime.managed(Instance.new("TextLabel"))
	node41.Name = "text_41"
	node41.Text = "Wings"
	CollectionService:AddTag(node41, "LumlBase")
	CollectionService:AddTag(node41, "t")
	CollectionService:AddTag(node41, "e36")
	node41.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node41,
		update = function(parentSize)
			node41.Size = UDim2.new(144 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node41,
		update = function(parentSize)
			node41.Position = UDim2.new(0, 0, 88 / parentSize.Y, 0)
		end,
	})

	local node42 = Runtime.managed(Instance.new("TextLabel"))
	node42.Name = "text_42"
	node42.Text = "🪙 1,500"
	CollectionService:AddTag(node42, "LumlBase")
	CollectionService:AddTag(node42, "t")
	CollectionService:AddTag(node42, "e37")
	node42.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node42,
		update = function(parentSize)
			node42.Size = UDim2.new(144 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node42,
		update = function(parentSize)
			node42.Position = UDim2.new(0, 0, 118 / parentSize.Y, 0)
		end,
	})

	local node43 = Runtime.managed(Instance.new("TextButton"))
	node43.Name = "buy3"
	node43.Text = "Buy"
	CollectionService:AddTag(node43, "LumlBase")
	CollectionService:AddTag(node43, "b")
	CollectionService:AddTag(node43, "mint")
	CollectionService:AddTag(node43, "e38")
	local corner_node43 = Runtime.managed(Instance.new("UICorner"))
	corner_node43.CornerRadius = UDim.new(0, 0)
	corner_node43.Parent = node43
	node43.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node43,
		update = function(parentSize)
			node43.Size = UDim2.new(112 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node43,
		target = corner_node43,
		update = function(parentSize)
			corner_node43.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = node43,
		update = function(parentSize)
			node43.Position = UDim2.new(16 / parentSize.X, 0, 152 / parentSize.Y, 0)
		end,
	})

	local node44 = Runtime.managed(Instance.new("Frame"))
	node44.Name = "pageBag"
	node44.Visible = false
	CollectionService:AddTag(node44, "LumlBase")
	CollectionService:AddTag(node44, "t")
	CollectionService:AddTag(node44, "e91")
	node44.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node44,
		update = function(parentSize)
			node44.Size = UDim2.new(480 / parentSize.X, 0, 230 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node44,
		update = function(parentSize)
			node44.Position = UDim2.new(0, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node45 = Runtime.managed(Instance.new("Frame"))
	node45.Name = "frame_45"
	CollectionService:AddTag(node45, "LumlBase")
	CollectionService:AddTag(node45, "card")
	CollectionService:AddTag(node45, "e42")
	local corner_node45 = Runtime.managed(Instance.new("UICorner"))
	corner_node45.CornerRadius = UDim.new(0, 0)
	corner_node45.Parent = node45
	node45.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node45,
		update = function(parentSize)
			node45.Size = UDim2.new(82 / parentSize.X, 0, 90 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node45,
		target = corner_node45,
		update = function(parentSize)
			corner_node45.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node45,
		update = function(parentSize)
			node45.Position = UDim2.new(22 / parentSize.X, 0, 0, 0)
		end,
	})

	local node46 = Runtime.managed(Instance.new("TextLabel"))
	node46.Name = "text_46"
	node46.Text = "🍓"
	CollectionService:AddTag(node46, "LumlBase")
	CollectionService:AddTag(node46, "t")
	CollectionService:AddTag(node46, "e40")
	node46.Parent = node45
	table.insert(responsiveBindings, {
		parent = node45,
		target = node46,
		update = function(parentSize)
			node46.Size = UDim2.new(82 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node45,
		target = node46,
		update = function(parentSize)
			node46.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node47 = Runtime.managed(Instance.new("TextLabel"))
	node47.Name = "text_47"
	node47.Text = "x12"
	CollectionService:AddTag(node47, "LumlBase")
	CollectionService:AddTag(node47, "t")
	CollectionService:AddTag(node47, "e41")
	node47.Parent = node45
	table.insert(responsiveBindings, {
		parent = node45,
		target = node47,
		update = function(parentSize)
			node47.Size = UDim2.new(82 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node45,
		target = node47,
		update = function(parentSize)
			node47.Position = UDim2.new(0, 0, 60 / parentSize.Y, 0)
		end,
	})

	local node48 = Runtime.managed(Instance.new("Frame"))
	node48.Name = "frame_48"
	CollectionService:AddTag(node48, "LumlBase")
	CollectionService:AddTag(node48, "card")
	CollectionService:AddTag(node48, "e45")
	local corner_node48 = Runtime.managed(Instance.new("UICorner"))
	corner_node48.CornerRadius = UDim.new(0, 0)
	corner_node48.Parent = node48
	node48.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node48,
		update = function(parentSize)
			node48.Size = UDim2.new(82 / parentSize.X, 0, 90 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node48,
		target = corner_node48,
		update = function(parentSize)
			corner_node48.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node48,
		update = function(parentSize)
			node48.Position = UDim2.new(114 / parentSize.X, 0, 0, 0)
		end,
	})

	local node49 = Runtime.managed(Instance.new("TextLabel"))
	node49.Name = "text_49"
	node49.Text = "🧁"
	CollectionService:AddTag(node49, "LumlBase")
	CollectionService:AddTag(node49, "t")
	CollectionService:AddTag(node49, "e43")
	node49.Parent = node48
	table.insert(responsiveBindings, {
		parent = node48,
		target = node49,
		update = function(parentSize)
			node49.Size = UDim2.new(82 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node48,
		target = node49,
		update = function(parentSize)
			node49.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node50 = Runtime.managed(Instance.new("TextLabel"))
	node50.Name = "text_50"
	node50.Text = "x4"
	CollectionService:AddTag(node50, "LumlBase")
	CollectionService:AddTag(node50, "t")
	CollectionService:AddTag(node50, "e44")
	node50.Parent = node48
	table.insert(responsiveBindings, {
		parent = node48,
		target = node50,
		update = function(parentSize)
			node50.Size = UDim2.new(82 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node48,
		target = node50,
		update = function(parentSize)
			node50.Position = UDim2.new(0, 0, 60 / parentSize.Y, 0)
		end,
	})

	local node51 = Runtime.managed(Instance.new("Frame"))
	node51.Name = "frame_51"
	CollectionService:AddTag(node51, "LumlBase")
	CollectionService:AddTag(node51, "card")
	CollectionService:AddTag(node51, "e48")
	local corner_node51 = Runtime.managed(Instance.new("UICorner"))
	corner_node51.CornerRadius = UDim.new(0, 0)
	corner_node51.Parent = node51
	node51.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node51,
		update = function(parentSize)
			node51.Size = UDim2.new(82 / parentSize.X, 0, 90 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node51,
		target = corner_node51,
		update = function(parentSize)
			corner_node51.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node51,
		update = function(parentSize)
			node51.Position = UDim2.new(206 / parentSize.X, 0, 0, 0)
		end,
	})

	local node52 = Runtime.managed(Instance.new("TextLabel"))
	node52.Name = "text_52"
	node52.Text = "🍭"
	CollectionService:AddTag(node52, "LumlBase")
	CollectionService:AddTag(node52, "t")
	CollectionService:AddTag(node52, "e46")
	node52.Parent = node51
	table.insert(responsiveBindings, {
		parent = node51,
		target = node52,
		update = function(parentSize)
			node52.Size = UDim2.new(82 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node51,
		target = node52,
		update = function(parentSize)
			node52.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node53 = Runtime.managed(Instance.new("TextLabel"))
	node53.Name = "text_53"
	node53.Text = "x7"
	CollectionService:AddTag(node53, "LumlBase")
	CollectionService:AddTag(node53, "t")
	CollectionService:AddTag(node53, "e47")
	node53.Parent = node51
	table.insert(responsiveBindings, {
		parent = node51,
		target = node53,
		update = function(parentSize)
			node53.Size = UDim2.new(82 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node51,
		target = node53,
		update = function(parentSize)
			node53.Position = UDim2.new(0, 0, 60 / parentSize.Y, 0)
		end,
	})

	local node54 = Runtime.managed(Instance.new("Frame"))
	node54.Name = "frame_54"
	CollectionService:AddTag(node54, "LumlBase")
	CollectionService:AddTag(node54, "card")
	CollectionService:AddTag(node54, "e51")
	local corner_node54 = Runtime.managed(Instance.new("UICorner"))
	corner_node54.CornerRadius = UDim.new(0, 0)
	corner_node54.Parent = node54
	node54.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node54,
		update = function(parentSize)
			node54.Size = UDim2.new(82 / parentSize.X, 0, 90 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node54,
		target = corner_node54,
		update = function(parentSize)
			corner_node54.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node54,
		update = function(parentSize)
			node54.Position = UDim2.new(298 / parentSize.X, 0, 0, 0)
		end,
	})

	local node55 = Runtime.managed(Instance.new("TextLabel"))
	node55.Name = "text_55"
	node55.Text = "🎈"
	CollectionService:AddTag(node55, "LumlBase")
	CollectionService:AddTag(node55, "t")
	CollectionService:AddTag(node55, "e49")
	node55.Parent = node54
	table.insert(responsiveBindings, {
		parent = node54,
		target = node55,
		update = function(parentSize)
			node55.Size = UDim2.new(82 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node54,
		target = node55,
		update = function(parentSize)
			node55.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node56 = Runtime.managed(Instance.new("TextLabel"))
	node56.Name = "text_56"
	node56.Text = "x2"
	CollectionService:AddTag(node56, "LumlBase")
	CollectionService:AddTag(node56, "t")
	CollectionService:AddTag(node56, "e50")
	node56.Parent = node54
	table.insert(responsiveBindings, {
		parent = node54,
		target = node56,
		update = function(parentSize)
			node56.Size = UDim2.new(82 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node54,
		target = node56,
		update = function(parentSize)
			node56.Position = UDim2.new(0, 0, 60 / parentSize.Y, 0)
		end,
	})

	local node57 = Runtime.managed(Instance.new("Frame"))
	node57.Name = "frame_57"
	CollectionService:AddTag(node57, "LumlBase")
	CollectionService:AddTag(node57, "card")
	CollectionService:AddTag(node57, "e54")
	local corner_node57 = Runtime.managed(Instance.new("UICorner"))
	corner_node57.CornerRadius = UDim.new(0, 0)
	corner_node57.Parent = node57
	node57.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node57,
		update = function(parentSize)
			node57.Size = UDim2.new(82 / parentSize.X, 0, 90 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node57,
		target = corner_node57,
		update = function(parentSize)
			corner_node57.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node57,
		update = function(parentSize)
			node57.Position = UDim2.new(390 / parentSize.X, 0, 0, 0)
		end,
	})

	local node58 = Runtime.managed(Instance.new("TextLabel"))
	node58.Name = "text_58"
	node58.Text = "🌷"
	CollectionService:AddTag(node58, "LumlBase")
	CollectionService:AddTag(node58, "t")
	CollectionService:AddTag(node58, "e52")
	node58.Parent = node57
	table.insert(responsiveBindings, {
		parent = node57,
		target = node58,
		update = function(parentSize)
			node58.Size = UDim2.new(82 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node57,
		target = node58,
		update = function(parentSize)
			node58.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node59 = Runtime.managed(Instance.new("TextLabel"))
	node59.Name = "text_59"
	node59.Text = "x9"
	CollectionService:AddTag(node59, "LumlBase")
	CollectionService:AddTag(node59, "t")
	CollectionService:AddTag(node59, "e53")
	node59.Parent = node57
	table.insert(responsiveBindings, {
		parent = node57,
		target = node59,
		update = function(parentSize)
			node59.Size = UDim2.new(82 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node57,
		target = node59,
		update = function(parentSize)
			node59.Position = UDim2.new(0, 0, 60 / parentSize.Y, 0)
		end,
	})

	local node60 = Runtime.managed(Instance.new("Frame"))
	node60.Name = "frame_60"
	CollectionService:AddTag(node60, "LumlBase")
	CollectionService:AddTag(node60, "card")
	CollectionService:AddTag(node60, "e57")
	local corner_node60 = Runtime.managed(Instance.new("UICorner"))
	corner_node60.CornerRadius = UDim.new(0, 0)
	corner_node60.Parent = node60
	node60.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node60,
		update = function(parentSize)
			node60.Size = UDim2.new(82 / parentSize.X, 0, 90 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node60,
		target = corner_node60,
		update = function(parentSize)
			corner_node60.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node60,
		update = function(parentSize)
			node60.Position = UDim2.new(22 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node61 = Runtime.managed(Instance.new("TextLabel"))
	node61.Name = "text_61"
	node61.Text = "🍩"
	CollectionService:AddTag(node61, "LumlBase")
	CollectionService:AddTag(node61, "t")
	CollectionService:AddTag(node61, "e55")
	node61.Parent = node60
	table.insert(responsiveBindings, {
		parent = node60,
		target = node61,
		update = function(parentSize)
			node61.Size = UDim2.new(82 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node60,
		target = node61,
		update = function(parentSize)
			node61.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node62 = Runtime.managed(Instance.new("TextLabel"))
	node62.Name = "text_62"
	node62.Text = "x3"
	CollectionService:AddTag(node62, "LumlBase")
	CollectionService:AddTag(node62, "t")
	CollectionService:AddTag(node62, "e56")
	node62.Parent = node60
	table.insert(responsiveBindings, {
		parent = node60,
		target = node62,
		update = function(parentSize)
			node62.Size = UDim2.new(82 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node60,
		target = node62,
		update = function(parentSize)
			node62.Position = UDim2.new(0, 0, 60 / parentSize.Y, 0)
		end,
	})

	local node63 = Runtime.managed(Instance.new("Frame"))
	node63.Name = "frame_63"
	CollectionService:AddTag(node63, "LumlBase")
	CollectionService:AddTag(node63, "card")
	CollectionService:AddTag(node63, "e60")
	local corner_node63 = Runtime.managed(Instance.new("UICorner"))
	corner_node63.CornerRadius = UDim.new(0, 0)
	corner_node63.Parent = node63
	node63.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node63,
		update = function(parentSize)
			node63.Size = UDim2.new(82 / parentSize.X, 0, 90 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node63,
		target = corner_node63,
		update = function(parentSize)
			corner_node63.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node63,
		update = function(parentSize)
			node63.Position = UDim2.new(114 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node64 = Runtime.managed(Instance.new("TextLabel"))
	node64.Name = "text_64"
	node64.Text = "🧸"
	CollectionService:AddTag(node64, "LumlBase")
	CollectionService:AddTag(node64, "t")
	CollectionService:AddTag(node64, "e58")
	node64.Parent = node63
	table.insert(responsiveBindings, {
		parent = node63,
		target = node64,
		update = function(parentSize)
			node64.Size = UDim2.new(82 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node63,
		target = node64,
		update = function(parentSize)
			node64.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node65 = Runtime.managed(Instance.new("TextLabel"))
	node65.Name = "text_65"
	node65.Text = "x1"
	CollectionService:AddTag(node65, "LumlBase")
	CollectionService:AddTag(node65, "t")
	CollectionService:AddTag(node65, "e59")
	node65.Parent = node63
	table.insert(responsiveBindings, {
		parent = node63,
		target = node65,
		update = function(parentSize)
			node65.Size = UDim2.new(82 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node63,
		target = node65,
		update = function(parentSize)
			node65.Position = UDim2.new(0, 0, 60 / parentSize.Y, 0)
		end,
	})

	local node66 = Runtime.managed(Instance.new("Frame"))
	node66.Name = "frame_66"
	CollectionService:AddTag(node66, "LumlBase")
	CollectionService:AddTag(node66, "card")
	CollectionService:AddTag(node66, "e63")
	local corner_node66 = Runtime.managed(Instance.new("UICorner"))
	corner_node66.CornerRadius = UDim.new(0, 0)
	corner_node66.Parent = node66
	node66.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node66,
		update = function(parentSize)
			node66.Size = UDim2.new(82 / parentSize.X, 0, 90 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node66,
		target = corner_node66,
		update = function(parentSize)
			corner_node66.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node66,
		update = function(parentSize)
			node66.Position = UDim2.new(206 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node67 = Runtime.managed(Instance.new("TextLabel"))
	node67.Name = "text_67"
	node67.Text = "🍪"
	CollectionService:AddTag(node67, "LumlBase")
	CollectionService:AddTag(node67, "t")
	CollectionService:AddTag(node67, "e61")
	node67.Parent = node66
	table.insert(responsiveBindings, {
		parent = node66,
		target = node67,
		update = function(parentSize)
			node67.Size = UDim2.new(82 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node66,
		target = node67,
		update = function(parentSize)
			node67.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node68 = Runtime.managed(Instance.new("TextLabel"))
	node68.Name = "text_68"
	node68.Text = "x15"
	CollectionService:AddTag(node68, "LumlBase")
	CollectionService:AddTag(node68, "t")
	CollectionService:AddTag(node68, "e62")
	node68.Parent = node66
	table.insert(responsiveBindings, {
		parent = node66,
		target = node68,
		update = function(parentSize)
			node68.Size = UDim2.new(82 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node66,
		target = node68,
		update = function(parentSize)
			node68.Position = UDim2.new(0, 0, 60 / parentSize.Y, 0)
		end,
	})

	local node69 = Runtime.managed(Instance.new("Frame"))
	node69.Name = "frame_69"
	CollectionService:AddTag(node69, "LumlBase")
	CollectionService:AddTag(node69, "card")
	CollectionService:AddTag(node69, "e66")
	local corner_node69 = Runtime.managed(Instance.new("UICorner"))
	corner_node69.CornerRadius = UDim.new(0, 0)
	corner_node69.Parent = node69
	node69.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node69,
		update = function(parentSize)
			node69.Size = UDim2.new(82 / parentSize.X, 0, 90 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node69,
		target = corner_node69,
		update = function(parentSize)
			corner_node69.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node69,
		update = function(parentSize)
			node69.Position = UDim2.new(298 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node70 = Runtime.managed(Instance.new("TextLabel"))
	node70.Name = "text_70"
	node70.Text = "🌈"
	CollectionService:AddTag(node70, "LumlBase")
	CollectionService:AddTag(node70, "t")
	CollectionService:AddTag(node70, "e64")
	node70.Parent = node69
	table.insert(responsiveBindings, {
		parent = node69,
		target = node70,
		update = function(parentSize)
			node70.Size = UDim2.new(82 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node69,
		target = node70,
		update = function(parentSize)
			node70.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node71 = Runtime.managed(Instance.new("TextLabel"))
	node71.Name = "text_71"
	node71.Text = "x1"
	CollectionService:AddTag(node71, "LumlBase")
	CollectionService:AddTag(node71, "t")
	CollectionService:AddTag(node71, "e65")
	node71.Parent = node69
	table.insert(responsiveBindings, {
		parent = node69,
		target = node71,
		update = function(parentSize)
			node71.Size = UDim2.new(82 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node69,
		target = node71,
		update = function(parentSize)
			node71.Position = UDim2.new(0, 0, 60 / parentSize.Y, 0)
		end,
	})

	local node72 = Runtime.managed(Instance.new("Frame"))
	node72.Name = "frame_72"
	CollectionService:AddTag(node72, "LumlBase")
	CollectionService:AddTag(node72, "card")
	CollectionService:AddTag(node72, "e69")
	local corner_node72 = Runtime.managed(Instance.new("UICorner"))
	corner_node72.CornerRadius = UDim.new(0, 0)
	corner_node72.Parent = node72
	node72.Parent = node44
	table.insert(responsiveBindings, {
		parent = node44,
		target = node72,
		update = function(parentSize)
			node72.Size = UDim2.new(82 / parentSize.X, 0, 90 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node72,
		target = corner_node72,
		update = function(parentSize)
			corner_node72.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = node72,
		update = function(parentSize)
			node72.Position = UDim2.new(390 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node73 = Runtime.managed(Instance.new("TextLabel"))
	node73.Name = "text_73"
	node73.Text = "⭐"
	CollectionService:AddTag(node73, "LumlBase")
	CollectionService:AddTag(node73, "t")
	CollectionService:AddTag(node73, "e67")
	node73.Parent = node72
	table.insert(responsiveBindings, {
		parent = node72,
		target = node73,
		update = function(parentSize)
			node73.Size = UDim2.new(82 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node72,
		target = node73,
		update = function(parentSize)
			node73.Position = UDim2.new(0, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node74 = Runtime.managed(Instance.new("TextLabel"))
	node74.Name = "text_74"
	node74.Text = "x30"
	CollectionService:AddTag(node74, "LumlBase")
	CollectionService:AddTag(node74, "t")
	CollectionService:AddTag(node74, "e68")
	node74.Parent = node72
	table.insert(responsiveBindings, {
		parent = node72,
		target = node74,
		update = function(parentSize)
			node74.Size = UDim2.new(82 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node72,
		target = node74,
		update = function(parentSize)
			node74.Position = UDim2.new(0, 0, 60 / parentSize.Y, 0)
		end,
	})

	local node75 = Runtime.managed(Instance.new("Frame"))
	node75.Name = "pageSettings"
	node75.Visible = false
	CollectionService:AddTag(node75, "LumlBase")
	CollectionService:AddTag(node75, "t")
	CollectionService:AddTag(node75, "e92")
	node75.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node75,
		update = function(parentSize)
			node75.Size = UDim2.new(480 / parentSize.X, 0, 230 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node75,
		update = function(parentSize)
			node75.Position = UDim2.new(0, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node76 = Runtime.managed(Instance.new("Frame"))
	node76.Name = "frame_76"
	CollectionService:AddTag(node76, "LumlBase")
	CollectionService:AddTag(node76, "card")
	CollectionService:AddTag(node76, "e72")
	local corner_node76 = Runtime.managed(Instance.new("UICorner"))
	corner_node76.CornerRadius = UDim.new(0, 0)
	corner_node76.Parent = node76
	node76.Parent = node75
	table.insert(responsiveBindings, {
		parent = node75,
		target = node76,
		update = function(parentSize)
			node76.Size = UDim2.new(448 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node76,
		target = corner_node76,
		update = function(parentSize)
			corner_node76.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node75,
		target = node76,
		update = function(parentSize)
			node76.Position = UDim2.new(16 / parentSize.X, 0, 0, 0)
		end,
	})

	local node77 = Runtime.managed(Instance.new("TextLabel"))
	node77.Name = "text_77"
	node77.Text = "🎵 Music"
	CollectionService:AddTag(node77, "LumlBase")
	CollectionService:AddTag(node77, "t")
	CollectionService:AddTag(node77, "e70")
	node77.Parent = node76
	table.insert(responsiveBindings, {
		parent = node76,
		target = node77,
		update = function(parentSize)
			node77.Size = UDim2.new(200 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node76,
		target = node77,
		update = function(parentSize)
			node77.Position = UDim2.new(16 / parentSize.X, 0, 0, 0)
		end,
	})

	local node78 = Runtime.managed(Instance.new("TextButton"))
	node78.Name = "toggle1"
	node78.Text = "On"
	CollectionService:AddTag(node78, "LumlBase")
	CollectionService:AddTag(node78, "b")
	CollectionService:AddTag(node78, "mint")
	CollectionService:AddTag(node78, "e71")
	local corner_node78 = Runtime.managed(Instance.new("UICorner"))
	corner_node78.CornerRadius = UDim.new(0, 0)
	corner_node78.Parent = node78
	node78.Parent = node76
	table.insert(responsiveBindings, {
		parent = node76,
		target = node78,
		update = function(parentSize)
			node78.Size = UDim2.new(88 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node78,
		target = corner_node78,
		update = function(parentSize)
			corner_node78.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node76,
		target = node78,
		update = function(parentSize)
			node78.Position = UDim2.new(348 / parentSize.X, 0, 5 / parentSize.Y, 0)
		end,
	})

	local node79 = Runtime.managed(Instance.new("Frame"))
	node79.Name = "frame_79"
	CollectionService:AddTag(node79, "LumlBase")
	CollectionService:AddTag(node79, "card")
	CollectionService:AddTag(node79, "e75")
	local corner_node79 = Runtime.managed(Instance.new("UICorner"))
	corner_node79.CornerRadius = UDim.new(0, 0)
	corner_node79.Parent = node79
	node79.Parent = node75
	table.insert(responsiveBindings, {
		parent = node75,
		target = node79,
		update = function(parentSize)
			node79.Size = UDim2.new(448 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node79,
		target = corner_node79,
		update = function(parentSize)
			corner_node79.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node75,
		target = node79,
		update = function(parentSize)
			node79.Position = UDim2.new(16 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})

	local node80 = Runtime.managed(Instance.new("TextLabel"))
	node80.Name = "text_80"
	node80.Text = "🔔 Sounds"
	CollectionService:AddTag(node80, "LumlBase")
	CollectionService:AddTag(node80, "t")
	CollectionService:AddTag(node80, "e73")
	node80.Parent = node79
	table.insert(responsiveBindings, {
		parent = node79,
		target = node80,
		update = function(parentSize)
			node80.Size = UDim2.new(200 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node79,
		target = node80,
		update = function(parentSize)
			node80.Position = UDim2.new(16 / parentSize.X, 0, 0, 0)
		end,
	})

	local node81 = Runtime.managed(Instance.new("TextButton"))
	node81.Name = "toggle2"
	node81.Text = "On"
	CollectionService:AddTag(node81, "LumlBase")
	CollectionService:AddTag(node81, "b")
	CollectionService:AddTag(node81, "mint")
	CollectionService:AddTag(node81, "e74")
	local corner_node81 = Runtime.managed(Instance.new("UICorner"))
	corner_node81.CornerRadius = UDim.new(0, 0)
	corner_node81.Parent = node81
	node81.Parent = node79
	table.insert(responsiveBindings, {
		parent = node79,
		target = node81,
		update = function(parentSize)
			node81.Size = UDim2.new(88 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node81,
		target = corner_node81,
		update = function(parentSize)
			corner_node81.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node79,
		target = node81,
		update = function(parentSize)
			node81.Position = UDim2.new(348 / parentSize.X, 0, 5 / parentSize.Y, 0)
		end,
	})

	local node82 = Runtime.managed(Instance.new("Frame"))
	node82.Name = "frame_82"
	CollectionService:AddTag(node82, "LumlBase")
	CollectionService:AddTag(node82, "card")
	CollectionService:AddTag(node82, "e78")
	local corner_node82 = Runtime.managed(Instance.new("UICorner"))
	corner_node82.CornerRadius = UDim.new(0, 0)
	corner_node82.Parent = node82
	node82.Parent = node75
	table.insert(responsiveBindings, {
		parent = node75,
		target = node82,
		update = function(parentSize)
			node82.Size = UDim2.new(448 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node82,
		target = corner_node82,
		update = function(parentSize)
			corner_node82.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node75,
		target = node82,
		update = function(parentSize)
			node82.Position = UDim2.new(16 / parentSize.X, 0, 104 / parentSize.Y, 0)
		end,
	})

	local node83 = Runtime.managed(Instance.new("TextLabel"))
	node83.Name = "text_83"
	node83.Text = "💬 Chat bubbles"
	CollectionService:AddTag(node83, "LumlBase")
	CollectionService:AddTag(node83, "t")
	CollectionService:AddTag(node83, "e76")
	node83.Parent = node82
	table.insert(responsiveBindings, {
		parent = node82,
		target = node83,
		update = function(parentSize)
			node83.Size = UDim2.new(200 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node82,
		target = node83,
		update = function(parentSize)
			node83.Position = UDim2.new(16 / parentSize.X, 0, 0, 0)
		end,
	})

	local node84 = Runtime.managed(Instance.new("TextButton"))
	node84.Name = "toggle3"
	node84.Text = "On"
	CollectionService:AddTag(node84, "LumlBase")
	CollectionService:AddTag(node84, "b")
	CollectionService:AddTag(node84, "mint")
	CollectionService:AddTag(node84, "e77")
	local corner_node84 = Runtime.managed(Instance.new("UICorner"))
	corner_node84.CornerRadius = UDim.new(0, 0)
	corner_node84.Parent = node84
	node84.Parent = node82
	table.insert(responsiveBindings, {
		parent = node82,
		target = node84,
		update = function(parentSize)
			node84.Size = UDim2.new(88 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node84,
		target = corner_node84,
		update = function(parentSize)
			corner_node84.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node82,
		target = node84,
		update = function(parentSize)
			node84.Position = UDim2.new(348 / parentSize.X, 0, 5 / parentSize.Y, 0)
		end,
	})

	local node85 = Runtime.managed(Instance.new("Frame"))
	node85.Name = "frame_85"
	CollectionService:AddTag(node85, "LumlBase")
	CollectionService:AddTag(node85, "card")
	CollectionService:AddTag(node85, "e81")
	local corner_node85 = Runtime.managed(Instance.new("UICorner"))
	corner_node85.CornerRadius = UDim.new(0, 0)
	corner_node85.Parent = node85
	node85.Parent = node75
	table.insert(responsiveBindings, {
		parent = node75,
		target = node85,
		update = function(parentSize)
			node85.Size = UDim2.new(448 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node85,
		target = corner_node85,
		update = function(parentSize)
			corner_node85.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node75,
		target = node85,
		update = function(parentSize)
			node85.Position = UDim2.new(16 / parentSize.X, 0, 156 / parentSize.Y, 0)
		end,
	})

	local node86 = Runtime.managed(Instance.new("TextLabel"))
	node86.Name = "text_86"
	node86.Text = "🌙 Night mode"
	CollectionService:AddTag(node86, "LumlBase")
	CollectionService:AddTag(node86, "t")
	CollectionService:AddTag(node86, "e79")
	node86.Parent = node85
	table.insert(responsiveBindings, {
		parent = node85,
		target = node86,
		update = function(parentSize)
			node86.Size = UDim2.new(200 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node85,
		target = node86,
		update = function(parentSize)
			node86.Position = UDim2.new(16 / parentSize.X, 0, 0, 0)
		end,
	})

	local node87 = Runtime.managed(Instance.new("TextButton"))
	node87.Name = "toggle4"
	node87.Text = "On"
	CollectionService:AddTag(node87, "LumlBase")
	CollectionService:AddTag(node87, "b")
	CollectionService:AddTag(node87, "mint")
	CollectionService:AddTag(node87, "e80")
	local corner_node87 = Runtime.managed(Instance.new("UICorner"))
	corner_node87.CornerRadius = UDim.new(0, 0)
	corner_node87.Parent = node87
	node87.Parent = node85
	table.insert(responsiveBindings, {
		parent = node85,
		target = node87,
		update = function(parentSize)
			node87.Size = UDim2.new(88 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node87,
		target = corner_node87,
		update = function(parentSize)
			corner_node87.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node85,
		target = node87,
		update = function(parentSize)
			node87.Position = UDim2.new(348 / parentSize.X, 0, 5 / parentSize.Y, 0)
		end,
	})

	local node88 = Runtime.managed(Instance.new("Frame"))
	node88.Name = "pageButtons"
	node88.Visible = false
	CollectionService:AddTag(node88, "LumlBase")
	CollectionService:AddTag(node88, "t")
	CollectionService:AddTag(node88, "e93")
	node88.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node88,
		update = function(parentSize)
			node88.Size = UDim2.new(480 / parentSize.X, 0, 230 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node88,
		update = function(parentSize)
			node88.Position = UDim2.new(0, 0, 70 / parentSize.Y, 0)
		end,
	})

	local node89 = Runtime.managed(Instance.new("TextButton"))
	node89.Name = "button_89"
	node89.Text = "Primary"
	CollectionService:AddTag(node89, "LumlBase")
	CollectionService:AddTag(node89, "b")
	CollectionService:AddTag(node89, "pink")
	CollectionService:AddTag(node89, "e82")
	local corner_node89 = Runtime.managed(Instance.new("UICorner"))
	corner_node89.CornerRadius = UDim.new(0, 0)
	corner_node89.Parent = node89
	node89.Parent = node88
	table.insert(responsiveBindings, {
		parent = node88,
		target = node89,
		update = function(parentSize)
			node89.Size = UDim2.new(104 / parentSize.X, 0, 46 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node89,
		target = corner_node89,
		update = function(parentSize)
			corner_node89.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node88,
		target = node89,
		update = function(parentSize)
			node89.Position = UDim2.new(16 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})

	local node90 = Runtime.managed(Instance.new("TextButton"))
	node90.Name = "button_90"
	node90.Text = "Success"
	CollectionService:AddTag(node90, "LumlBase")
	CollectionService:AddTag(node90, "b")
	CollectionService:AddTag(node90, "mint")
	CollectionService:AddTag(node90, "e83")
	local corner_node90 = Runtime.managed(Instance.new("UICorner"))
	corner_node90.CornerRadius = UDim.new(0, 0)
	corner_node90.Parent = node90
	node90.Parent = node88
	table.insert(responsiveBindings, {
		parent = node88,
		target = node90,
		update = function(parentSize)
			node90.Size = UDim2.new(104 / parentSize.X, 0, 46 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node90,
		target = corner_node90,
		update = function(parentSize)
			corner_node90.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node88,
		target = node90,
		update = function(parentSize)
			node90.Position = UDim2.new(130 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})

	local node91 = Runtime.managed(Instance.new("TextButton"))
	node91.Name = "button_91"
	node91.Text = "Magic"
	CollectionService:AddTag(node91, "LumlBase")
	CollectionService:AddTag(node91, "b")
	CollectionService:AddTag(node91, "lilac")
	CollectionService:AddTag(node91, "e84")
	local corner_node91 = Runtime.managed(Instance.new("UICorner"))
	corner_node91.CornerRadius = UDim.new(0, 0)
	corner_node91.Parent = node91
	node91.Parent = node88
	table.insert(responsiveBindings, {
		parent = node88,
		target = node91,
		update = function(parentSize)
			node91.Size = UDim2.new(104 / parentSize.X, 0, 46 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node91,
		target = corner_node91,
		update = function(parentSize)
			corner_node91.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node88,
		target = node91,
		update = function(parentSize)
			node91.Position = UDim2.new(244 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})

	local node92 = Runtime.managed(Instance.new("TextButton"))
	node92.Name = "button_92"
	node92.Text = "Reward"
	CollectionService:AddTag(node92, "LumlBase")
	CollectionService:AddTag(node92, "b")
	CollectionService:AddTag(node92, "sun")
	CollectionService:AddTag(node92, "e85")
	local corner_node92 = Runtime.managed(Instance.new("UICorner"))
	corner_node92.CornerRadius = UDim.new(0, 0)
	corner_node92.Parent = node92
	node92.Parent = node88
	table.insert(responsiveBindings, {
		parent = node88,
		target = node92,
		update = function(parentSize)
			node92.Size = UDim2.new(104 / parentSize.X, 0, 46 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node92,
		target = corner_node92,
		update = function(parentSize)
			corner_node92.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node88,
		target = node92,
		update = function(parentSize)
			node92.Position = UDim2.new(358 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})

	local node93 = Runtime.managed(Instance.new("TextButton"))
	node93.Name = "button_93"
	node93.Text = "💖 Big call to action"
	CollectionService:AddTag(node93, "LumlBase")
	CollectionService:AddTag(node93, "b")
	CollectionService:AddTag(node93, "pink")
	CollectionService:AddTag(node93, "e86")
	local corner_node93 = Runtime.managed(Instance.new("UICorner"))
	corner_node93.CornerRadius = UDim.new(0, 0)
	corner_node93.Parent = node93
	node93.Parent = node88
	table.insert(responsiveBindings, {
		parent = node88,
		target = node93,
		update = function(parentSize)
			node93.Size = UDim2.new(320 / parentSize.X, 0, 64 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node93,
		target = corner_node93,
		update = function(parentSize)
			corner_node93.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node88,
		target = node93,
		update = function(parentSize)
			node93.Position = UDim2.new(80 / parentSize.X, 0, 80 / parentSize.Y, 0)
		end,
	})

	local node94 = Runtime.managed(Instance.new("TextButton"))
	node94.Name = "button_94"
	node94.Text = "🌟"
	CollectionService:AddTag(node94, "LumlBase")
	CollectionService:AddTag(node94, "b")
	CollectionService:AddTag(node94, "sun")
	CollectionService:AddTag(node94, "e87")
	local corner_node94 = Runtime.managed(Instance.new("UICorner"))
	corner_node94.CornerRadius = UDim.new(0, 0)
	corner_node94.Parent = node94
	node94.Parent = node88
	table.insert(responsiveBindings, {
		parent = node88,
		target = node94,
		update = function(parentSize)
			node94.Size = UDim2.new(52 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node94,
		target = corner_node94,
		update = function(parentSize)
			corner_node94.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node88,
		target = node94,
		update = function(parentSize)
			node94.Position = UDim2.new(150 / parentSize.X, 0, 162 / parentSize.Y, 0)
		end,
	})

	local node95 = Runtime.managed(Instance.new("TextButton"))
	node95.Name = "button_95"
	node95.Text = "🍀"
	CollectionService:AddTag(node95, "LumlBase")
	CollectionService:AddTag(node95, "b")
	CollectionService:AddTag(node95, "mint")
	CollectionService:AddTag(node95, "e88")
	local corner_node95 = Runtime.managed(Instance.new("UICorner"))
	corner_node95.CornerRadius = UDim.new(0, 0)
	corner_node95.Parent = node95
	node95.Parent = node88
	table.insert(responsiveBindings, {
		parent = node88,
		target = node95,
		update = function(parentSize)
			node95.Size = UDim2.new(52 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node95,
		target = corner_node95,
		update = function(parentSize)
			corner_node95.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node88,
		target = node95,
		update = function(parentSize)
			node95.Position = UDim2.new(214 / parentSize.X, 0, 162 / parentSize.Y, 0)
		end,
	})

	local node96 = Runtime.managed(Instance.new("TextButton"))
	node96.Name = "button_96"
	node96.Text = "🫧"
	CollectionService:AddTag(node96, "LumlBase")
	CollectionService:AddTag(node96, "b")
	CollectionService:AddTag(node96, "lilac")
	CollectionService:AddTag(node96, "e89")
	local corner_node96 = Runtime.managed(Instance.new("UICorner"))
	corner_node96.CornerRadius = UDim.new(0, 0)
	corner_node96.Parent = node96
	node96.Parent = node88
	table.insert(responsiveBindings, {
		parent = node88,
		target = node96,
		update = function(parentSize)
			node96.Size = UDim2.new(52 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node96,
		target = corner_node96,
		update = function(parentSize)
			corner_node96.CornerRadius = UDim.new(0, 16)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node88,
		target = node96,
		update = function(parentSize)
			node96.Position = UDim2.new(278 / parentSize.X, 0, 162 / parentSize.Y, 0)
		end,
	})

	local node97 = Runtime.managed(Instance.new("TextLabel"))
	node97.Name = "toast"
	node97.Visible = false
	node97.Text = "Yay!"
	CollectionService:AddTag(node97, "LumlBase")
	CollectionService:AddTag(node97, "t")
	CollectionService:AddTag(node97, "box")
	CollectionService:AddTag(node97, "e97")
	local corner_node97 = Runtime.managed(Instance.new("UICorner"))
	corner_node97.CornerRadius = UDim.new(0, 0)
	corner_node97.Parent = node97
	node97.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node97,
		update = function(parentSize)
			node97.Size = UDim2.new(260 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node97,
		target = corner_node97,
		update = function(parentSize)
			corner_node97.CornerRadius = UDim.new(0, 22)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node97,
		update = function(parentSize)
			node97.Position = UDim2.new(0.35, 0, 1 - 92 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["openShop"] = node9,
		["openBag"] = node10,
		["openSettings"] = node11,
		["openButtons"] = node12,
		["hotbar"] = node18,
		["slot1"] = node19,
		["slot2"] = node20,
		["slot3"] = node21,
		["slot4"] = node22,
		["slot5"] = node23,
		["slot6"] = node24,
		["panel"] = node25,
		["title"] = node26,
		["close"] = node27,
		["pageShop"] = node28,
		["buy1"] = node33,
		["buy2"] = node38,
		["buy3"] = node43,
		["pageBag"] = node44,
		["pageSettings"] = node75,
		["toggle1"] = node78,
		["toggle2"] = node81,
		["toggle3"] = node84,
		["toggle4"] = node87,
		["pageButtons"] = node88,
		["toast"] = node97,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return CuteShowcase