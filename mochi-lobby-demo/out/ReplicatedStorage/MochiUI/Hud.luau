local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Hud = {}

function Hud.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Hud"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "HudStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "HudStyleLink"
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
	Runtime.addStyleRule(styleSheet, ".screen", 10, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".panel", 30, {
		["BackgroundColor3"] = Color3.fromHex("f4f7ff"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".panel::UIStroke", 30, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".panel::UICorner", 30, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".window", 40, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".titlebar", 50, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".title", 60, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".line", 70, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".text", 80, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".bar", 90, {
		["BackgroundColor3"] = Color3.fromHex("2b3150"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".bar::UIStroke", 90, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".bar::UICorner", 90, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".barText", 100, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".fill::UICorner", 110, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".hpFill", 120, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.75, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".hpFill::UIGradient", 120, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.580392, 0.619608)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.580392, 0.619608)), ColorSequenceKeypoint.new(0.41, Color3.new(1, 0.301961, 0.368627)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.301961, 0.368627))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.4, 0), NumberSequenceKeypoint.new(0.41, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".lvFill", 130, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.4, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".lvFill::UIGradient", 130, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.509804, 0.737255, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.509804, 0.737255, 1)), ColorSequenceKeypoint.new(0.41, Color3.new(0.184314, 0.54902, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.184314, 0.54902, 1))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.4, 0), NumberSequenceKeypoint.new(0.41, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".questFill", 140, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.7, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".questFill::UIGradient", 140, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.545098, 0.917647, 0.592157)), ColorSequenceKeypoint.new(0.4, Color3.new(0.545098, 0.917647, 0.592157)), ColorSequenceKeypoint.new(0.41, Color3.new(0.239216, 0.862745, 0.329412)), ColorSequenceKeypoint.new(1, Color3.new(0.239216, 0.862745, 0.329412))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.4, 0), NumberSequenceKeypoint.new(0.41, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".stats", 150, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".coin", 160, {
		["BackgroundColor3"] = Color3.fromHex("2b3150"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".coin::UIStroke", 160, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".coin::UICorner", 160, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".dot", 170, {
		["BackgroundColor3"] = Color3.fromHex("ffc629"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".dot::UIStroke", 170, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".dot::UICorner", 170, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".coinText", 180, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".menu", 190, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".menuRow", 200, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".board", 210, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".head", 220, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".rank", 230, {
		["BackgroundColor3"] = Color3.fromHex("dbe3f7"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".rank::UIStroke", 230, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".rank::UICorner", 230, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".first", 240, {
		["BackgroundColor3"] = Color3.fromHex("ffc629"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".quest", 250, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".questText", 260, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".questBar", 270, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".hotbar", 280, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".toast", 290, {
		["BackgroundColor3"] = Color3.fromHex("161b2e"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".toast::UICorner", 290, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".versiontext", 300, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip", 310, {
		["BackgroundColor3"] = Color3.fromHex("161b2e"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip::UIStroke", 310, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip::UICorner", 310, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face::UIStroke", 320, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face::UICorner", 320, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-cap", 330, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-blue", 340, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-blue::UIGradient", 340, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.509804, 0.737255, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.509804, 0.737255, 1)), ColorSequenceKeypoint.new(0.46, Color3.new(0.184314, 0.54902, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.184314, 0.54902, 1))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-green", 350, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-green::UIGradient", 350, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.545098, 0.917647, 0.592157)), ColorSequenceKeypoint.new(0.45, Color3.new(0.545098, 0.917647, 0.592157)), ColorSequenceKeypoint.new(0.46, Color3.new(0.239216, 0.862745, 0.329412)), ColorSequenceKeypoint.new(1, Color3.new(0.239216, 0.862745, 0.329412))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-red", 360, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-red::UIGradient", 360, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.580392, 0.619608)), ColorSequenceKeypoint.new(0.45, Color3.new(1, 0.580392, 0.619608)), ColorSequenceKeypoint.new(0.46, Color3.new(1, 0.301961, 0.368627)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.301961, 0.368627))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-gold", 370, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-gold::UIGradient", 370, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.862745, 0.498039)), ColorSequenceKeypoint.new(0.45, Color3.new(1, 0.862745, 0.498039)), ColorSequenceKeypoint.new(0.46, Color3.new(1, 0.776471, 0.160784)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.776471, 0.160784))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-gray", 380, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-gray::UIGradient", 380, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.760784, 0.784314, 0.831373)), ColorSequenceKeypoint.new(0.45, Color3.new(0.760784, 0.784314, 0.831373)), ColorSequenceKeypoint.new(0.46, Color3.new(0.603922, 0.639216, 0.721569)), ColorSequenceKeypoint.new(1, Color3.new(0.603922, 0.639216, 0.721569))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Slot-slot", 390, {
		["BackgroundColor3"] = Color3.fromHex("dbe3f7"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Slot-slot::UIStroke", 390, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".Slot-slot::UICorner", 390, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Slot-icon", 400, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Slot-note", 410, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, "TextButton.slotOn", 420, {
		["BackgroundColor3"] = Color3.fromHex("ffc629"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, "TextButton.slotOn::UIStroke", 420, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 5,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip.Btn-small", 430, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face.Btn-small", 440, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip.Btn-wide", 450, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face.Btn-wide", 460, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip.Btn-square", 470, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face.Btn-square", 480, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_2", 500, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#hpText", 500, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_8", 500, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_12", 500, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_27", 500, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(1, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_32", 500, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(1, 0),
	})
	Runtime.addStyleRule(styleSheet, "#questText", 500, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_41", 500, {
		["Position"] = UDim2.new(0.5, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_44", 500, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(1, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_47", 500, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(1, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_50", 500, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(1, 1),
	})
	Runtime.addStyleRule(styleSheet, "#toast", 500, {
		["Position"] = UDim2.new(0.5, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_52", 500, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 1),
	})
	Runtime.addStyleRule(styleSheet, "#hpText", 490, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_8", 490, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#coins", 490, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#openBag_face", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_16", 490, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#openShop_face", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_19", 490, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#openDaily_face", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_23", 490, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#openSettings_face", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_26", 490, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_28", 490, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_29", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_30", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#myRank", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_33", 490, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_34", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#questText", 490, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#gem_face", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_40", 490, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#hot1", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_43", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_44", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#hot2", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_46", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_47", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#hot3", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_49", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_50", 490, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#toast", 490, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_52", 490, {
		["TextColor3"] = Color3.new(1, 1, 1),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "frame_1"
	CollectionService:AddTag(node1, "LumlBase")
	CollectionService:AddTag(node1, "screen")
	node1.Parent = screen

	local node2 = Runtime.managed(Instance.new("Frame"))
	node2.Name = "frame_2"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "stats")
	local flow_node2 = Runtime.managed(Instance.new("Frame"))
	flow_node2.Name = "__MochiFlow_node2"
	flow_node2.BackgroundTransparency = 1
	flow_node2.BorderSizePixel = 0
	flow_node2.Position = UDim2.new(0, 0, 0, 0)
	flow_node2.Size = UDim2.new(1, 0, 1, 0)
	flow_node2.Parent = node2
	local layout_node2 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node2.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node2.FillDirection = Enum.FillDirection.Vertical
	layout_node2.Wraps = false
	layout_node2.Padding = UDim.new(0, 0)
	layout_node2.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node2.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node2.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node2.Parent = flow_node2
	node2.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node2,
		update = function(parentSize)
			node2.Size = UDim2.new(210 / parentSize.X, 0, 112 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = layout_node2,
		update = function(parentSize)
			layout_node2.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node2,
		update = function(parentSize)
			node2.Position = UDim2.new(14 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node3 = Runtime.managed(Instance.new("Frame"))
	node3.Name = "frame_3"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "bar")
	node3.LayoutOrder = 1
	local corner_node3 = Runtime.managed(Instance.new("UICorner"))
	corner_node3.CornerRadius = UDim.new(0, 0)
	corner_node3.Parent = node3
	node3.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node3,
		update = function(parentSize)
			node3.Size = UDim2.new(210 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node3,
		target = corner_node3,
		update = function(parentSize)
			corner_node3.CornerRadius = UDim.new(0, 14)
		end,
	})

	local node4 = Runtime.managed(Instance.new("Frame"))
	node4.Name = "hpFill"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "fill")
	CollectionService:AddTag(node4, "hpFill")
	local corner_node4 = Runtime.managed(Instance.new("UICorner"))
	corner_node4.CornerRadius = UDim.new(0, 0)
	corner_node4.Parent = node4
	node4.Parent = node3
	table.insert(responsiveBindings, {
		parent = node4,
		target = corner_node4,
		update = function(parentSize)
			corner_node4.CornerRadius = UDim.new(0, 14)
		end,
	})

	local node5 = Runtime.managed(Instance.new("TextLabel"))
	node5.Name = "hpText"
	node5.Text = "75 / 100"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "barText")
	CollectionService:AddTag(node5, "outline")
	node5.Parent = node3

	local node6 = Runtime.managed(Instance.new("Frame"))
	node6.Name = "frame_6"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "bar")
	node6.LayoutOrder = 2
	local corner_node6 = Runtime.managed(Instance.new("UICorner"))
	corner_node6.CornerRadius = UDim.new(0, 0)
	corner_node6.Parent = node6
	node6.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node6,
		update = function(parentSize)
			node6.Size = UDim2.new(210 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node6,
		target = corner_node6,
		update = function(parentSize)
			corner_node6.CornerRadius = UDim.new(0, 14)
		end,
	})

	local node7 = Runtime.managed(Instance.new("Frame"))
	node7.Name = "frame_7"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "fill")
	CollectionService:AddTag(node7, "lvFill")
	local corner_node7 = Runtime.managed(Instance.new("UICorner"))
	corner_node7.CornerRadius = UDim.new(0, 0)
	corner_node7.Parent = node7
	node7.Parent = node6
	table.insert(responsiveBindings, {
		parent = node7,
		target = corner_node7,
		update = function(parentSize)
			corner_node7.CornerRadius = UDim.new(0, 14)
		end,
	})

	local node8 = Runtime.managed(Instance.new("TextLabel"))
	node8.Name = "text_8"
	node8.Text = "Level 7"
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "barText")
	CollectionService:AddTag(node8, "outline")
	node8.Parent = node6

	local node9 = Runtime.managed(Instance.new("Frame"))
	node9.Name = "frame_9"
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "coin")
	local flow_node9 = Runtime.managed(Instance.new("Frame"))
	flow_node9.Name = "__MochiFlow_node9"
	flow_node9.BackgroundTransparency = 1
	flow_node9.BorderSizePixel = 0
	flow_node9.Position = UDim2.new(0, 0, 0, 0)
	flow_node9.Size = UDim2.new(1, 0, 1, 0)
	flow_node9.Parent = node9
	local layout_node9 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node9.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node9.FillDirection = Enum.FillDirection.Horizontal
	layout_node9.Wraps = false
	layout_node9.Padding = UDim.new(0, 0)
	layout_node9.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node9.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node9.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node9.Parent = flow_node9
	node9.LayoutOrder = 3
	local padding_node9 = Runtime.managed(Instance.new("UIPadding"))
	padding_node9.PaddingTop = UDim.new(0, 0)
	padding_node9.PaddingRight = UDim.new(0, 0)
	padding_node9.PaddingBottom = UDim.new(0, 0)
	padding_node9.PaddingLeft = UDim.new(0, 0)
	padding_node9.Parent = node9
	local corner_node9 = Runtime.managed(Instance.new("UICorner"))
	corner_node9.CornerRadius = UDim.new(0, 0)
	corner_node9.Parent = node9
	node9.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node9,
		update = function(parentSize)
			node9.Size = UDim2.new(140 / parentSize.X, 0, 36 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node9,
		target = layout_node9,
		update = function(parentSize)
			layout_node9.Padding = UDim.new(8 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = padding_node9,
		update = function(parentSize)
			padding_node9.PaddingTop = UDim.new(0 / parentSize.Y, 0)
			padding_node9.PaddingRight = UDim.new(0 / parentSize.X, 0)
			padding_node9.PaddingBottom = UDim.new(0 / parentSize.Y, 0)
			padding_node9.PaddingLeft = UDim.new(5 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = corner_node9,
		update = function(parentSize)
			corner_node9.CornerRadius = UDim.new(0, 18)
		end,
	})

	local node10 = Runtime.managed(Instance.new("Frame"))
	node10.Name = "frame_10"
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "dot")
	node10.LayoutOrder = 1
	local corner_node10 = Runtime.managed(Instance.new("UICorner"))
	corner_node10.CornerRadius = UDim.new(0, 0)
	corner_node10.Parent = node10
	node10.Parent = flow_node9
	table.insert(responsiveBindings, {
		parent = flow_node9,
		target = node10,
		update = function(parentSize)
			node10.Size = UDim2.new(26 / parentSize.X, 0, 26 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node10,
		target = corner_node10,
		update = function(parentSize)
			corner_node10.CornerRadius = UDim.new(0, 13)
		end,
	})

	local node11 = Runtime.managed(Instance.new("TextLabel"))
	node11.Name = "coins"
	node11.Text = "12,450"
	CollectionService:AddTag(node11, "LumlBase")
	CollectionService:AddTag(node11, "coinText")
	CollectionService:AddTag(node11, "outline")
	node11.LayoutOrder = 2
	node11.Parent = flow_node9
	table.insert(responsiveBindings, {
		parent = flow_node9,
		target = node11,
		update = function(parentSize)
			node11.Size = UDim2.new(90 / parentSize.X, 0, 28 / parentSize.Y, 0)
		end,
	})

	local node12 = Runtime.managed(Instance.new("Frame"))
	node12.Name = "frame_12"
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "menu")
	local flow_node12 = Runtime.managed(Instance.new("Frame"))
	flow_node12.Name = "__MochiFlow_node12"
	flow_node12.BackgroundTransparency = 1
	flow_node12.BorderSizePixel = 0
	flow_node12.Position = UDim2.new(0, 0, 0, 0)
	flow_node12.Size = UDim2.new(1, 0, 1, 0)
	flow_node12.Parent = node12
	local layout_node12 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node12.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node12.FillDirection = Enum.FillDirection.Vertical
	layout_node12.Wraps = false
	layout_node12.Padding = UDim.new(0, 0)
	layout_node12.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node12.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node12.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node12.Parent = flow_node12
	node12.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(202 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node12,
		target = layout_node12,
		update = function(parentSize)
			layout_node12.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node12,
		update = function(parentSize)
			node12.Position = UDim2.new(14 / parentSize.X, 0, 250 / parentSize.Y, 0)
		end,
	})

	local node13 = Runtime.managed(Instance.new("Frame"))
	node13.Name = "frame_13"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "menuRow")
	local flow_node13 = Runtime.managed(Instance.new("Frame"))
	flow_node13.Name = "__MochiFlow_node13"
	flow_node13.BackgroundTransparency = 1
	flow_node13.BorderSizePixel = 0
	flow_node13.Position = UDim2.new(0, 0, 0, 0)
	flow_node13.Size = UDim2.new(1, 0, 1, 0)
	flow_node13.Parent = node13
	local layout_node13 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node13.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node13.FillDirection = Enum.FillDirection.Horizontal
	layout_node13.Wraps = false
	layout_node13.Padding = UDim.new(0, 0)
	layout_node13.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node13.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node13.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node13.Parent = flow_node13
	node13.LayoutOrder = 1
	node13.Parent = flow_node12
	table.insert(responsiveBindings, {
		parent = flow_node12,
		target = node13,
		update = function(parentSize)
			node13.Size = UDim2.new(202 / parentSize.X, 0, 45 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node13,
		target = layout_node13,
		update = function(parentSize)
			layout_node13.Padding = UDim.new(10 / parentSize.X, 0)
		end,
	})

	local node14 = Runtime.managed(Instance.new("Frame"))
	node14.Name = "openBag"
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "Btn-lip")
	CollectionService:AddTag(node14, "Btn-small")
	node14.LayoutOrder = 1
	local corner_node14 = Runtime.managed(Instance.new("UICorner"))
	corner_node14.CornerRadius = UDim.new(0, 0)
	corner_node14.Parent = node14
	node14.Parent = flow_node13
	table.insert(responsiveBindings, {
		parent = flow_node13,
		target = node14,
		update = function(parentSize)
			node14.Size = UDim2.new(96 / parentSize.X, 0, 45 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node14,
		target = corner_node14,
		update = function(parentSize)
			corner_node14.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node15 = Runtime.managed(Instance.new("TextButton"))
	node15.Name = "openBag_face"
	node15.Text = ""
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "Btn-face")
	CollectionService:AddTag(node15, "Btn-small")
	CollectionService:AddTag(node15, "Btn-blue")
	local corner_node15 = Runtime.managed(Instance.new("UICorner"))
	corner_node15.CornerRadius = UDim.new(0, 0)
	corner_node15.Parent = node15
	node15.Parent = node14
	table.insert(responsiveBindings, {
		parent = node14,
		target = node15,
		update = function(parentSize)
			node15.Size = UDim2.new(96 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node15,
		target = corner_node15,
		update = function(parentSize)
			corner_node15.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node16 = Runtime.managed(Instance.new("TextLabel"))
	node16.Name = "text_16"
	node16.Text = "🎒 Bag"
	CollectionService:AddTag(node16, "LumlBase")
	CollectionService:AddTag(node16, "Btn-cap")
	CollectionService:AddTag(node16, "Btn-outline")
	node16.Parent = node15

	local node17 = Runtime.managed(Instance.new("Frame"))
	node17.Name = "openShop"
	CollectionService:AddTag(node17, "LumlBase")
	CollectionService:AddTag(node17, "Btn-lip")
	CollectionService:AddTag(node17, "Btn-small")
	node17.LayoutOrder = 2
	local corner_node17 = Runtime.managed(Instance.new("UICorner"))
	corner_node17.CornerRadius = UDim.new(0, 0)
	corner_node17.Parent = node17
	node17.Parent = flow_node13
	table.insert(responsiveBindings, {
		parent = flow_node13,
		target = node17,
		update = function(parentSize)
			node17.Size = UDim2.new(96 / parentSize.X, 0, 45 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node17,
		target = corner_node17,
		update = function(parentSize)
			corner_node17.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node18 = Runtime.managed(Instance.new("TextButton"))
	node18.Name = "openShop_face"
	node18.Text = ""
	CollectionService:AddTag(node18, "LumlBase")
	CollectionService:AddTag(node18, "Btn-face")
	CollectionService:AddTag(node18, "Btn-small")
	CollectionService:AddTag(node18, "Btn-green")
	local corner_node18 = Runtime.managed(Instance.new("UICorner"))
	corner_node18.CornerRadius = UDim.new(0, 0)
	corner_node18.Parent = node18
	node18.Parent = node17
	table.insert(responsiveBindings, {
		parent = node17,
		target = node18,
		update = function(parentSize)
			node18.Size = UDim2.new(96 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = corner_node18,
		update = function(parentSize)
			corner_node18.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node19 = Runtime.managed(Instance.new("TextLabel"))
	node19.Name = "text_19"
	node19.Text = "🛒 Shop"
	CollectionService:AddTag(node19, "LumlBase")
	CollectionService:AddTag(node19, "Btn-cap")
	CollectionService:AddTag(node19, "Btn-outline")
	node19.Parent = node18

	local node20 = Runtime.managed(Instance.new("Frame"))
	node20.Name = "frame_20"
	CollectionService:AddTag(node20, "LumlBase")
	CollectionService:AddTag(node20, "menuRow")
	local flow_node20 = Runtime.managed(Instance.new("Frame"))
	flow_node20.Name = "__MochiFlow_node20"
	flow_node20.BackgroundTransparency = 1
	flow_node20.BorderSizePixel = 0
	flow_node20.Position = UDim2.new(0, 0, 0, 0)
	flow_node20.Size = UDim2.new(1, 0, 1, 0)
	flow_node20.Parent = node20
	local layout_node20 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node20.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node20.FillDirection = Enum.FillDirection.Horizontal
	layout_node20.Wraps = false
	layout_node20.Padding = UDim.new(0, 0)
	layout_node20.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node20.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node20.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node20.Parent = flow_node20
	node20.LayoutOrder = 2
	node20.Parent = flow_node12
	table.insert(responsiveBindings, {
		parent = flow_node12,
		target = node20,
		update = function(parentSize)
			node20.Size = UDim2.new(202 / parentSize.X, 0, 45 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node20,
		target = layout_node20,
		update = function(parentSize)
			layout_node20.Padding = UDim.new(10 / parentSize.X, 0)
		end,
	})

	local node21 = Runtime.managed(Instance.new("Frame"))
	node21.Name = "openDaily"
	CollectionService:AddTag(node21, "LumlBase")
	CollectionService:AddTag(node21, "Btn-lip")
	CollectionService:AddTag(node21, "Btn-small")
	node21.LayoutOrder = 1
	local corner_node21 = Runtime.managed(Instance.new("UICorner"))
	corner_node21.CornerRadius = UDim.new(0, 0)
	corner_node21.Parent = node21
	node21.Parent = flow_node20
	table.insert(responsiveBindings, {
		parent = flow_node20,
		target = node21,
		update = function(parentSize)
			node21.Size = UDim2.new(96 / parentSize.X, 0, 45 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node21,
		target = corner_node21,
		update = function(parentSize)
			corner_node21.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node22 = Runtime.managed(Instance.new("TextButton"))
	node22.Name = "openDaily_face"
	node22.Text = ""
	CollectionService:AddTag(node22, "LumlBase")
	CollectionService:AddTag(node22, "Btn-face")
	CollectionService:AddTag(node22, "Btn-small")
	CollectionService:AddTag(node22, "Btn-gold")
	local corner_node22 = Runtime.managed(Instance.new("UICorner"))
	corner_node22.CornerRadius = UDim.new(0, 0)
	corner_node22.Parent = node22
	node22.Parent = node21
	table.insert(responsiveBindings, {
		parent = node21,
		target = node22,
		update = function(parentSize)
			node22.Size = UDim2.new(96 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node22,
		target = corner_node22,
		update = function(parentSize)
			corner_node22.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node23 = Runtime.managed(Instance.new("TextLabel"))
	node23.Name = "text_23"
	node23.Text = "🎁 Daily"
	CollectionService:AddTag(node23, "LumlBase")
	CollectionService:AddTag(node23, "Btn-cap")
	CollectionService:AddTag(node23, "Btn-outline")
	node23.Parent = node22

	local node24 = Runtime.managed(Instance.new("Frame"))
	node24.Name = "openSettings"
	CollectionService:AddTag(node24, "LumlBase")
	CollectionService:AddTag(node24, "Btn-lip")
	CollectionService:AddTag(node24, "Btn-small")
	node24.LayoutOrder = 2
	local corner_node24 = Runtime.managed(Instance.new("UICorner"))
	corner_node24.CornerRadius = UDim.new(0, 0)
	corner_node24.Parent = node24
	node24.Parent = flow_node20
	table.insert(responsiveBindings, {
		parent = flow_node20,
		target = node24,
		update = function(parentSize)
			node24.Size = UDim2.new(96 / parentSize.X, 0, 45 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node24,
		target = corner_node24,
		update = function(parentSize)
			corner_node24.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node25 = Runtime.managed(Instance.new("TextButton"))
	node25.Name = "openSettings_face"
	node25.Text = ""
	CollectionService:AddTag(node25, "LumlBase")
	CollectionService:AddTag(node25, "Btn-face")
	CollectionService:AddTag(node25, "Btn-small")
	CollectionService:AddTag(node25, "Btn-blue")
	local corner_node25 = Runtime.managed(Instance.new("UICorner"))
	corner_node25.CornerRadius = UDim.new(0, 0)
	corner_node25.Parent = node25
	node25.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node25,
		update = function(parentSize)
			node25.Size = UDim2.new(96 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = corner_node25,
		update = function(parentSize)
			corner_node25.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node26 = Runtime.managed(Instance.new("TextLabel"))
	node26.Name = "text_26"
	node26.Text = "⚙ Menu"
	CollectionService:AddTag(node26, "LumlBase")
	CollectionService:AddTag(node26, "Btn-cap")
	CollectionService:AddTag(node26, "Btn-outline")
	node26.Parent = node25

	local node27 = Runtime.managed(Instance.new("Frame"))
	node27.Name = "frame_27"
	CollectionService:AddTag(node27, "LumlBase")
	CollectionService:AddTag(node27, "board")
	CollectionService:AddTag(node27, "panel")
	local flow_node27 = Runtime.managed(Instance.new("Frame"))
	flow_node27.Name = "__MochiFlow_node27"
	flow_node27.BackgroundTransparency = 1
	flow_node27.BorderSizePixel = 0
	flow_node27.Position = UDim2.new(0, 0, 0, 0)
	flow_node27.Size = UDim2.new(1, 0, 1, 0)
	flow_node27.Parent = node27
	local layout_node27 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node27.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node27.FillDirection = Enum.FillDirection.Vertical
	layout_node27.Wraps = false
	layout_node27.Padding = UDim.new(0, 0)
	layout_node27.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node27.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node27.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node27.Parent = flow_node27
	local padding_node27 = Runtime.managed(Instance.new("UIPadding"))
	padding_node27.PaddingTop = UDim.new(0, 0)
	padding_node27.PaddingRight = UDim.new(0, 0)
	padding_node27.PaddingBottom = UDim.new(0, 0)
	padding_node27.PaddingLeft = UDim.new(0, 0)
	padding_node27.Parent = node27
	local corner_node27 = Runtime.managed(Instance.new("UICorner"))
	corner_node27.CornerRadius = UDim.new(0, 0)
	corner_node27.Parent = node27
	node27.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node27,
		update = function(parentSize)
			node27.Size = UDim2.new(208 / parentSize.X, 0, 130 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node27,
		target = layout_node27,
		update = function(parentSize)
			layout_node27.Padding = UDim.new(6 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node27,
		target = padding_node27,
		update = function(parentSize)
			padding_node27.PaddingTop = UDim.new(8 / parentSize.Y, 0)
			padding_node27.PaddingRight = UDim.new(8 / parentSize.X, 0)
			padding_node27.PaddingBottom = UDim.new(8 / parentSize.Y, 0)
			padding_node27.PaddingLeft = UDim.new(8 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node27,
		target = corner_node27,
		update = function(parentSize)
			corner_node27.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node27,
		update = function(parentSize)
			node27.Position = UDim2.new(1 - 14 / parentSize.X, 0, 64 / parentSize.Y, 0)
		end,
	})

	local node28 = Runtime.managed(Instance.new("TextLabel"))
	node28.Name = "text_28"
	node28.Text = "Leaderboard"
	CollectionService:AddTag(node28, "LumlBase")
	CollectionService:AddTag(node28, "head")
	CollectionService:AddTag(node28, "outline")
	node28.LayoutOrder = 1
	node28.Parent = flow_node27
	table.insert(responsiveBindings, {
		parent = flow_node27,
		target = node28,
		update = function(parentSize)
			node28.Size = UDim2.new(188 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})

	local node29 = Runtime.managed(Instance.new("TextLabel"))
	node29.Name = "text_29"
	node29.Text = "1. BlockyBen   9,820"
	CollectionService:AddTag(node29, "LumlBase")
	CollectionService:AddTag(node29, "rank")
	CollectionService:AddTag(node29, "first")
	node29.LayoutOrder = 2
	local corner_node29 = Runtime.managed(Instance.new("UICorner"))
	corner_node29.CornerRadius = UDim.new(0, 0)
	corner_node29.Parent = node29
	node29.Parent = flow_node27
	table.insert(responsiveBindings, {
		parent = flow_node27,
		target = node29,
		update = function(parentSize)
			node29.Size = UDim2.new(188 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node29,
		target = corner_node29,
		update = function(parentSize)
			corner_node29.CornerRadius = UDim.new(0, 8)
		end,
	})

	local node30 = Runtime.managed(Instance.new("TextLabel"))
	node30.Name = "text_30"
	node30.Text = "2. NoobMaster   7,415"
	CollectionService:AddTag(node30, "LumlBase")
	CollectionService:AddTag(node30, "rank")
	node30.LayoutOrder = 3
	local corner_node30 = Runtime.managed(Instance.new("UICorner"))
	corner_node30.CornerRadius = UDim.new(0, 0)
	corner_node30.Parent = node30
	node30.Parent = flow_node27
	table.insert(responsiveBindings, {
		parent = flow_node27,
		target = node30,
		update = function(parentSize)
			node30.Size = UDim2.new(188 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node30,
		target = corner_node30,
		update = function(parentSize)
			corner_node30.CornerRadius = UDim.new(0, 8)
		end,
	})

	local node31 = Runtime.managed(Instance.new("TextLabel"))
	node31.Name = "myRank"
	node31.Text = "3. You   6,300"
	CollectionService:AddTag(node31, "LumlBase")
	CollectionService:AddTag(node31, "rank")
	node31.LayoutOrder = 4
	local corner_node31 = Runtime.managed(Instance.new("UICorner"))
	corner_node31.CornerRadius = UDim.new(0, 0)
	corner_node31.Parent = node31
	node31.Parent = flow_node27
	table.insert(responsiveBindings, {
		parent = flow_node27,
		target = node31,
		update = function(parentSize)
			node31.Size = UDim2.new(188 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node31,
		target = corner_node31,
		update = function(parentSize)
			corner_node31.CornerRadius = UDim.new(0, 8)
		end,
	})

	local node32 = Runtime.managed(Instance.new("Frame"))
	node32.Name = "frame_32"
	CollectionService:AddTag(node32, "LumlBase")
	CollectionService:AddTag(node32, "quest")
	CollectionService:AddTag(node32, "panel")
	local flow_node32 = Runtime.managed(Instance.new("Frame"))
	flow_node32.Name = "__MochiFlow_node32"
	flow_node32.BackgroundTransparency = 1
	flow_node32.BorderSizePixel = 0
	flow_node32.Position = UDim2.new(0, 0, 0, 0)
	flow_node32.Size = UDim2.new(1, 0, 1, 0)
	flow_node32.Parent = node32
	local layout_node32 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node32.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node32.FillDirection = Enum.FillDirection.Vertical
	layout_node32.Wraps = false
	layout_node32.Padding = UDim.new(0, 0)
	layout_node32.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node32.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node32.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node32.Parent = flow_node32
	local padding_node32 = Runtime.managed(Instance.new("UIPadding"))
	padding_node32.PaddingTop = UDim.new(0, 0)
	padding_node32.PaddingRight = UDim.new(0, 0)
	padding_node32.PaddingBottom = UDim.new(0, 0)
	padding_node32.PaddingLeft = UDim.new(0, 0)
	padding_node32.Parent = node32
	local corner_node32 = Runtime.managed(Instance.new("UICorner"))
	corner_node32.CornerRadius = UDim.new(0, 0)
	corner_node32.Parent = node32
	node32.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node32,
		update = function(parentSize)
			node32.Size = UDim2.new(208 / parentSize.X, 0, 150 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node32,
		target = layout_node32,
		update = function(parentSize)
			layout_node32.Padding = UDim.new(8 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node32,
		target = padding_node32,
		update = function(parentSize)
			padding_node32.PaddingTop = UDim.new(8 / parentSize.Y, 0)
			padding_node32.PaddingRight = UDim.new(8 / parentSize.X, 0)
			padding_node32.PaddingBottom = UDim.new(8 / parentSize.Y, 0)
			padding_node32.PaddingLeft = UDim.new(8 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node32,
		target = corner_node32,
		update = function(parentSize)
			corner_node32.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node32,
		update = function(parentSize)
			node32.Position = UDim2.new(1 - 14 / parentSize.X, 0, 206 / parentSize.Y, 0)
		end,
	})

	local node33 = Runtime.managed(Instance.new("TextLabel"))
	node33.Name = "text_33"
	node33.Text = "Daily quest"
	CollectionService:AddTag(node33, "LumlBase")
	CollectionService:AddTag(node33, "head")
	CollectionService:AddTag(node33, "outline")
	node33.LayoutOrder = 1
	node33.Parent = flow_node32
	table.insert(responsiveBindings, {
		parent = flow_node32,
		target = node33,
		update = function(parentSize)
			node33.Size = UDim2.new(188 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})

	local node34 = Runtime.managed(Instance.new("TextLabel"))
	node34.Name = "text_34"
	node34.Text = "Collect 10 gems"
	CollectionService:AddTag(node34, "LumlBase")
	CollectionService:AddTag(node34, "questText")
	node34.LayoutOrder = 2
	node34.Parent = flow_node32
	table.insert(responsiveBindings, {
		parent = flow_node32,
		target = node34,
		update = function(parentSize)
			node34.Size = UDim2.new(188 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})

	local node35 = Runtime.managed(Instance.new("Frame"))
	node35.Name = "frame_35"
	CollectionService:AddTag(node35, "LumlBase")
	CollectionService:AddTag(node35, "bar")
	CollectionService:AddTag(node35, "questBar")
	node35.LayoutOrder = 3
	local corner_node35 = Runtime.managed(Instance.new("UICorner"))
	corner_node35.CornerRadius = UDim.new(0, 0)
	corner_node35.Parent = node35
	node35.Parent = flow_node32
	table.insert(responsiveBindings, {
		parent = flow_node32,
		target = node35,
		update = function(parentSize)
			node35.Size = UDim2.new(180 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node35,
		target = corner_node35,
		update = function(parentSize)
			corner_node35.CornerRadius = UDim.new(0, 14)
		end,
	})

	local node36 = Runtime.managed(Instance.new("Frame"))
	node36.Name = "questFill"
	CollectionService:AddTag(node36, "LumlBase")
	CollectionService:AddTag(node36, "fill")
	CollectionService:AddTag(node36, "questFill")
	local corner_node36 = Runtime.managed(Instance.new("UICorner"))
	corner_node36.CornerRadius = UDim.new(0, 0)
	corner_node36.Parent = node36
	node36.Parent = node35
	table.insert(responsiveBindings, {
		parent = node36,
		target = corner_node36,
		update = function(parentSize)
			corner_node36.CornerRadius = UDim.new(0, 14)
		end,
	})

	local node37 = Runtime.managed(Instance.new("TextLabel"))
	node37.Name = "questText"
	node37.Text = "7 / 10"
	CollectionService:AddTag(node37, "LumlBase")
	CollectionService:AddTag(node37, "barText")
	CollectionService:AddTag(node37, "outline")
	node37.Parent = node35

	local node38 = Runtime.managed(Instance.new("Frame"))
	node38.Name = "gem"
	CollectionService:AddTag(node38, "LumlBase")
	CollectionService:AddTag(node38, "Btn-lip")
	CollectionService:AddTag(node38, "Btn-wide")
	node38.LayoutOrder = 4
	local corner_node38 = Runtime.managed(Instance.new("UICorner"))
	corner_node38.CornerRadius = UDim.new(0, 0)
	corner_node38.Parent = node38
	node38.Parent = flow_node32
	table.insert(responsiveBindings, {
		parent = flow_node32,
		target = node38,
		update = function(parentSize)
			node38.Size = UDim2.new(180 / parentSize.X, 0, 49 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node38,
		target = corner_node38,
		update = function(parentSize)
			corner_node38.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node39 = Runtime.managed(Instance.new("TextButton"))
	node39.Name = "gem_face"
	node39.Text = ""
	CollectionService:AddTag(node39, "LumlBase")
	CollectionService:AddTag(node39, "Btn-face")
	CollectionService:AddTag(node39, "Btn-wide")
	CollectionService:AddTag(node39, "Btn-gold")
	local corner_node39 = Runtime.managed(Instance.new("UICorner"))
	corner_node39.CornerRadius = UDim.new(0, 0)
	corner_node39.Parent = node39
	node39.Parent = node38
	table.insert(responsiveBindings, {
		parent = node38,
		target = node39,
		update = function(parentSize)
			node39.Size = UDim2.new(180 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node39,
		target = corner_node39,
		update = function(parentSize)
			corner_node39.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node40 = Runtime.managed(Instance.new("TextLabel"))
	node40.Name = "text_40"
	node40.Text = "Collect gem"
	CollectionService:AddTag(node40, "LumlBase")
	CollectionService:AddTag(node40, "Btn-cap")
	CollectionService:AddTag(node40, "Btn-outline")
	node40.Parent = node39

	local node41 = Runtime.managed(Instance.new("Frame"))
	node41.Name = "frame_41"
	CollectionService:AddTag(node41, "LumlBase")
	CollectionService:AddTag(node41, "hotbar")
	local flow_node41 = Runtime.managed(Instance.new("Frame"))
	flow_node41.Name = "__MochiFlow_node41"
	flow_node41.BackgroundTransparency = 1
	flow_node41.BorderSizePixel = 0
	flow_node41.Position = UDim2.new(0, 0, 0, 0)
	flow_node41.Size = UDim2.new(1, 0, 1, 0)
	flow_node41.Parent = node41
	local layout_node41 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node41.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node41.FillDirection = Enum.FillDirection.Horizontal
	layout_node41.Wraps = false
	layout_node41.Padding = UDim.new(0, 0)
	layout_node41.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node41.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node41.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node41.Parent = flow_node41
	node41.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node41,
		update = function(parentSize)
			node41.Size = UDim2.new(210 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node41,
		target = layout_node41,
		update = function(parentSize)
			layout_node41.Padding = UDim.new(12 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node41,
		update = function(parentSize)
			node41.Position = UDim2.new(0.5 + -105 / parentSize.X, 0, 1 - 14 / parentSize.Y, 0)
		end,
	})

	local node42 = Runtime.managed(Instance.new("TextButton"))
	node42.Name = "hot1"
	node42.Text = ""
	CollectionService:AddTag(node42, "LumlBase")
	CollectionService:AddTag(node42, "Slot-slot")
	node42.LayoutOrder = 1
	local corner_node42 = Runtime.managed(Instance.new("UICorner"))
	corner_node42.CornerRadius = UDim.new(0, 0)
	corner_node42.Parent = node42
	node42.Parent = flow_node41
	table.insert(responsiveBindings, {
		parent = flow_node41,
		target = node42,
		update = function(parentSize)
			node42.Size = UDim2.new(62 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node42,
		target = corner_node42,
		update = function(parentSize)
			corner_node42.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node43 = Runtime.managed(Instance.new("TextLabel"))
	node43.Name = "text_43"
	node43.Text = "🗡️"
	CollectionService:AddTag(node43, "LumlBase")
	CollectionService:AddTag(node43, "Slot-icon")
	node43.Parent = node42

	local node44 = Runtime.managed(Instance.new("TextLabel"))
	node44.Name = "text_44"
	node44.Text = "1"
	CollectionService:AddTag(node44, "LumlBase")
	CollectionService:AddTag(node44, "Slot-note")
	node44.Parent = node42
	table.insert(responsiveBindings, {
		parent = node42,
		target = node44,
		update = function(parentSize)
			node44.Size = UDim2.new(30 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node42,
		target = node44,
		update = function(parentSize)
			node44.Position = UDim2.new(1 - 4 / parentSize.X, 0, 1 - 2 / parentSize.Y, 0)
		end,
	})

	local node45 = Runtime.managed(Instance.new("TextButton"))
	node45.Name = "hot2"
	node45.Text = ""
	CollectionService:AddTag(node45, "LumlBase")
	CollectionService:AddTag(node45, "Slot-slot")
	node45.LayoutOrder = 2
	local corner_node45 = Runtime.managed(Instance.new("UICorner"))
	corner_node45.CornerRadius = UDim.new(0, 0)
	corner_node45.Parent = node45
	node45.Parent = flow_node41
	table.insert(responsiveBindings, {
		parent = flow_node41,
		target = node45,
		update = function(parentSize)
			node45.Size = UDim2.new(62 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node45,
		target = corner_node45,
		update = function(parentSize)
			corner_node45.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node46 = Runtime.managed(Instance.new("TextLabel"))
	node46.Name = "text_46"
	node46.Text = "🏹"
	CollectionService:AddTag(node46, "LumlBase")
	CollectionService:AddTag(node46, "Slot-icon")
	node46.Parent = node45

	local node47 = Runtime.managed(Instance.new("TextLabel"))
	node47.Name = "text_47"
	node47.Text = "2"
	CollectionService:AddTag(node47, "LumlBase")
	CollectionService:AddTag(node47, "Slot-note")
	node47.Parent = node45
	table.insert(responsiveBindings, {
		parent = node45,
		target = node47,
		update = function(parentSize)
			node47.Size = UDim2.new(30 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node45,
		target = node47,
		update = function(parentSize)
			node47.Position = UDim2.new(1 - 4 / parentSize.X, 0, 1 - 2 / parentSize.Y, 0)
		end,
	})

	local node48 = Runtime.managed(Instance.new("TextButton"))
	node48.Name = "hot3"
	node48.Text = ""
	CollectionService:AddTag(node48, "LumlBase")
	CollectionService:AddTag(node48, "Slot-slot")
	node48.LayoutOrder = 3
	local corner_node48 = Runtime.managed(Instance.new("UICorner"))
	corner_node48.CornerRadius = UDim.new(0, 0)
	corner_node48.Parent = node48
	node48.Parent = flow_node41
	table.insert(responsiveBindings, {
		parent = flow_node41,
		target = node48,
		update = function(parentSize)
			node48.Size = UDim2.new(62 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node48,
		target = corner_node48,
		update = function(parentSize)
			corner_node48.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node49 = Runtime.managed(Instance.new("TextLabel"))
	node49.Name = "text_49"
	node49.Text = "🧪"
	CollectionService:AddTag(node49, "LumlBase")
	CollectionService:AddTag(node49, "Slot-icon")
	node49.Parent = node48

	local node50 = Runtime.managed(Instance.new("TextLabel"))
	node50.Name = "text_50"
	node50.Text = "3"
	CollectionService:AddTag(node50, "LumlBase")
	CollectionService:AddTag(node50, "Slot-note")
	node50.Parent = node48
	table.insert(responsiveBindings, {
		parent = node48,
		target = node50,
		update = function(parentSize)
			node50.Size = UDim2.new(30 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node48,
		target = node50,
		update = function(parentSize)
			node50.Position = UDim2.new(1 - 4 / parentSize.X, 0, 1 - 2 / parentSize.Y, 0)
		end,
	})

	local node51 = Runtime.managed(Instance.new("TextLabel"))
	node51.Name = "toast"
	node51.Visible = false
	node51.Text = "Toast"
	CollectionService:AddTag(node51, "LumlBase")
	CollectionService:AddTag(node51, "toast")
	CollectionService:AddTag(node51, "outline")
	local corner_node51 = Runtime.managed(Instance.new("UICorner"))
	corner_node51.CornerRadius = UDim.new(0, 0)
	corner_node51.Parent = node51
	node51.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node51,
		update = function(parentSize)
			node51.Size = UDim2.new(300 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node51,
		target = corner_node51,
		update = function(parentSize)
			corner_node51.CornerRadius = UDim.new(0, 12)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node51,
		update = function(parentSize)
			node51.Position = UDim2.new(0.5 + -150 / parentSize.X, 0, 64 / parentSize.Y, 0)
		end,
	})

	local node52 = Runtime.managed(Instance.new("TextLabel"))
	node52.Name = "text_52"
	node52.Text = "Mochi Framework // v0.1.3 // Preiview Experience"
	CollectionService:AddTag(node52, "LumlBase")
	CollectionService:AddTag(node52, "versiontext")
	node52.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node52,
		update = function(parentSize)
			node52.Size = UDim2.new(300 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node52,
		update = function(parentSize)
			node52.Position = UDim2.new(10 / parentSize.X, 0, 1 - 0, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["hpFill"] = node4,
		["hpText"] = node5,
		["coins"] = node11,
		["openBag"] = node14,
		["openBag_face"] = node15,
		["openShop"] = node17,
		["openShop_face"] = node18,
		["openDaily"] = node21,
		["openDaily_face"] = node22,
		["openSettings"] = node24,
		["openSettings_face"] = node25,
		["myRank"] = node31,
		["questFill"] = node36,
		["questText"] = node37,
		["gem"] = node38,
		["gem_face"] = node39,
		["hot1"] = node42,
		["hot2"] = node45,
		["hot3"] = node48,
		["toast"] = node51,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return Hud