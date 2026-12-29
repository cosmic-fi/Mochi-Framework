local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Bag = {}

function Bag.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Bag"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.DisplayOrder = 5
	screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "BagStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "BagStyleLink"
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
	Runtime.addStyleRule(styleSheet, ".slotRow", 150, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".tabs", 160, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".art", 170, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".art::UIGradient", 170, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.72549, 0.643137, 1))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".art::UIStroke", 170, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".art::UICorner", 170, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".row", 180, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".code", 190, {
		["BackgroundColor3"] = Color3.fromHex("ffffff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".code::UIStroke", 190, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".code::UICorner", 190, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".label", 200, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".switch", 210, {
		["BackgroundColor3"] = Color3.fromHex("9aa3b8"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".switch::UIStroke", 210, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".switch::UICorner", 210, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".switchOn", 220, {
		["BackgroundColor3"] = Color3.fromHex("3ddc54"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".knob", 230, {
		["BackgroundColor3"] = Color3.fromHex("ffffff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".knob::UIStroke", 230, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".knob::UICorner", 230, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".track", 240, {
		["BackgroundColor3"] = Color3.fromHex("dbe3f7"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".track::UIStroke", 240, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".track::UICorner", 240, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".level", 250, {
		["BackgroundColor3"] = Color3.fromHex("2f8cff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.6, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".level::UICorner", 250, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip", 260, {
		["BackgroundColor3"] = Color3.fromHex("161b2e"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip::UIStroke", 260, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip::UICorner", 260, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face::UIStroke", 270, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face::UICorner", 270, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-cap", 280, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-blue", 290, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-blue::UIGradient", 290, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.509804, 0.737255, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.509804, 0.737255, 1)), ColorSequenceKeypoint.new(0.46, Color3.new(0.184314, 0.54902, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.184314, 0.54902, 1))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-green", 300, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-green::UIGradient", 300, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.545098, 0.917647, 0.592157)), ColorSequenceKeypoint.new(0.45, Color3.new(0.545098, 0.917647, 0.592157)), ColorSequenceKeypoint.new(0.46, Color3.new(0.239216, 0.862745, 0.329412)), ColorSequenceKeypoint.new(1, Color3.new(0.239216, 0.862745, 0.329412))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-red", 310, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-red::UIGradient", 310, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.580392, 0.619608)), ColorSequenceKeypoint.new(0.45, Color3.new(1, 0.580392, 0.619608)), ColorSequenceKeypoint.new(0.46, Color3.new(1, 0.301961, 0.368627)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.301961, 0.368627))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-gold", 320, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-gold::UIGradient", 320, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.862745, 0.498039)), ColorSequenceKeypoint.new(0.45, Color3.new(1, 0.862745, 0.498039)), ColorSequenceKeypoint.new(0.46, Color3.new(1, 0.776471, 0.160784)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.776471, 0.160784))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-gray", 330, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-gray::UIGradient", 330, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.760784, 0.784314, 0.831373)), ColorSequenceKeypoint.new(0.45, Color3.new(0.760784, 0.784314, 0.831373)), ColorSequenceKeypoint.new(0.46, Color3.new(0.603922, 0.639216, 0.721569)), ColorSequenceKeypoint.new(1, Color3.new(0.603922, 0.639216, 0.721569))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Slot-slot", 340, {
		["BackgroundColor3"] = Color3.fromHex("dbe3f7"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Slot-slot::UIStroke", 340, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".Slot-slot::UICorner", 340, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Slot-icon", 350, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Slot-note", 360, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, "TextButton.slotOn", 370, {
		["BackgroundColor3"] = Color3.fromHex("ffc629"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, "TextButton.slotOn::UIStroke", 370, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 5,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip.Btn-small", 380, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face.Btn-small", 390, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip.Btn-wide", 400, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face.Btn-wide", 410, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip.Btn-square", 420, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face.Btn-square", 430, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_11", 450, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(1, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_14", 450, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(1, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_17", 450, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(1, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_20", 450, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(1, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_24", 450, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(1, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_27", 450, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(1, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_30", 450, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(1, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_33", 450, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(1, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_4", 440, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 26,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#close_face", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_7", 440, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#s1", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_10", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_11", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#s2", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_13", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_14", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#s3", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_16", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_17", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#s4", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_19", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_20", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#s5", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_23", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_24", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#s6", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_26", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_27", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#s7", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_29", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_30", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#s8", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_32", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_33", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#tabPets_face", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_37", 440, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#tabHats_face", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_40", 440, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#tabTrails_face", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_43", 440, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#pane", 440, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "frame_1"
	CollectionService:AddTag(node1, "LumlBase")
	CollectionService:AddTag(node1, "screen")
	CollectionService:AddTag(node1, "center")
	local flow_node1 = Runtime.managed(Instance.new("Frame"))
	flow_node1.Name = "__MochiFlow_node1"
	flow_node1.BackgroundTransparency = 1
	flow_node1.BorderSizePixel = 0
	flow_node1.Position = UDim2.new(0, 0, 0, 0)
	flow_node1.Size = UDim2.new(1, 0, 1, 0)
	flow_node1.Parent = node1
	local layout_node1 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node1.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node1.FillDirection = Enum.FillDirection.Horizontal
	layout_node1.Wraps = false
	layout_node1.Padding = UDim.new(0, 0)
	layout_node1.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node1.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node1.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node1.Parent = flow_node1
	node1.Parent = screen

	local node2 = Runtime.managed(Instance.new("Frame"))
	node2.Name = "window"
	node2.Visible = false
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "window")
	CollectionService:AddTag(node2, "panel")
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
	layout_node2.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node2.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node2.Parent = flow_node2
	node2.LayoutOrder = 1
	local padding_node2 = Runtime.managed(Instance.new("UIPadding"))
	padding_node2.PaddingTop = UDim.new(0, 0)
	padding_node2.PaddingRight = UDim.new(0, 0)
	padding_node2.PaddingBottom = UDim.new(0, 0)
	padding_node2.PaddingLeft = UDim.new(0, 0)
	padding_node2.Parent = node2
	local corner_node2 = Runtime.managed(Instance.new("UICorner"))
	corner_node2.CornerRadius = UDim.new(0, 0)
	corner_node2.Parent = node2
	node2.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node2,
		update = function(parentSize)
			node2.Size = UDim2.new(360 / parentSize.X, 0, 350 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = layout_node2,
		update = function(parentSize)
			layout_node2.Padding = UDim.new(12 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node2,
		target = padding_node2,
		update = function(parentSize)
			padding_node2.PaddingTop = UDim.new(14 / parentSize.Y, 0)
			padding_node2.PaddingRight = UDim.new(14 / parentSize.X, 0)
			padding_node2.PaddingBottom = UDim.new(14 / parentSize.Y, 0)
			padding_node2.PaddingLeft = UDim.new(14 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node2,
		target = corner_node2,
		update = function(parentSize)
			corner_node2.CornerRadius = UDim.new(0, 18)
		end,
	})

	local node3 = Runtime.managed(Instance.new("Frame"))
	node3.Name = "frame_3"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "titlebar")
	local flow_node3 = Runtime.managed(Instance.new("Frame"))
	flow_node3.Name = "__MochiFlow_node3"
	flow_node3.BackgroundTransparency = 1
	flow_node3.BorderSizePixel = 0
	flow_node3.Position = UDim2.new(0, 0, 0, 0)
	flow_node3.Size = UDim2.new(1, 0, 1, 0)
	flow_node3.Parent = node3
	local layout_node3 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node3.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node3.FillDirection = Enum.FillDirection.Horizontal
	layout_node3.Wraps = false
	layout_node3.Padding = UDim.new(0, 0)
	layout_node3.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node3.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node3.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node3.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node3.Parent = flow_node3
	node3.LayoutOrder = 1
	node3.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node3,
		update = function(parentSize)
			node3.Size = UDim2.new(332 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("TextLabel"))
	node4.Name = "text_4"
	node4.Text = "Inventory"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "title")
	CollectionService:AddTag(node4, "outline")
	node4.LayoutOrder = 1
	node4.Parent = flow_node3
	table.insert(responsiveBindings, {
		parent = flow_node3,
		target = node4,
		update = function(parentSize)
			node4.Size = UDim2.new(270 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})

	local node5 = Runtime.managed(Instance.new("Frame"))
	node5.Name = "close"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "Btn-lip")
	CollectionService:AddTag(node5, "Btn-square")
	node5.LayoutOrder = 2
	local corner_node5 = Runtime.managed(Instance.new("UICorner"))
	corner_node5.CornerRadius = UDim.new(0, 0)
	corner_node5.Parent = node5
	node5.Parent = flow_node3
	table.insert(responsiveBindings, {
		parent = flow_node3,
		target = node5,
		update = function(parentSize)
			node5.Size = UDim2.new(40 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node5,
		target = corner_node5,
		update = function(parentSize)
			corner_node5.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node6 = Runtime.managed(Instance.new("TextButton"))
	node6.Name = "close_face"
	node6.Text = ""
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "Btn-face")
	CollectionService:AddTag(node6, "Btn-square")
	CollectionService:AddTag(node6, "Btn-red")
	local corner_node6 = Runtime.managed(Instance.new("UICorner"))
	corner_node6.CornerRadius = UDim.new(0, 0)
	corner_node6.Parent = node6
	node6.Parent = node5
	table.insert(responsiveBindings, {
		parent = node5,
		target = node6,
		update = function(parentSize)
			node6.Size = UDim2.new(40 / parentSize.X, 0, 35 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node6,
		target = corner_node6,
		update = function(parentSize)
			corner_node6.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node7 = Runtime.managed(Instance.new("TextLabel"))
	node7.Name = "text_7"
	node7.Text = "X"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "Btn-cap")
	CollectionService:AddTag(node7, "Btn-outline")
	node7.Parent = node6

	local node8 = Runtime.managed(Instance.new("Frame"))
	node8.Name = "frame_8"
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "slotRow")
	local flow_node8 = Runtime.managed(Instance.new("Frame"))
	flow_node8.Name = "__MochiFlow_node8"
	flow_node8.BackgroundTransparency = 1
	flow_node8.BorderSizePixel = 0
	flow_node8.Position = UDim2.new(0, 0, 0, 0)
	flow_node8.Size = UDim2.new(1, 0, 1, 0)
	flow_node8.Parent = node8
	local layout_node8 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node8.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node8.FillDirection = Enum.FillDirection.Horizontal
	layout_node8.Wraps = false
	layout_node8.Padding = UDim.new(0, 0)
	layout_node8.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node8.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node8.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node8.Parent = flow_node8
	node8.LayoutOrder = 2
	node8.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node8,
		update = function(parentSize)
			node8.Size = UDim2.new(290 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node8,
		target = layout_node8,
		update = function(parentSize)
			layout_node8.Padding = UDim.new(14 / parentSize.X, 0)
		end,
	})

	local node9 = Runtime.managed(Instance.new("TextButton"))
	node9.Name = "s1"
	node9.Text = ""
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "Slot-slot")
	node9.LayoutOrder = 1
	local corner_node9 = Runtime.managed(Instance.new("UICorner"))
	corner_node9.CornerRadius = UDim.new(0, 0)
	corner_node9.Parent = node9
	node9.Parent = flow_node8
	table.insert(responsiveBindings, {
		parent = flow_node8,
		target = node9,
		update = function(parentSize)
			node9.Size = UDim2.new(62 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = corner_node9,
		update = function(parentSize)
			corner_node9.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node10 = Runtime.managed(Instance.new("TextLabel"))
	node10.Name = "text_10"
	node10.Text = "🗡️"
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "Slot-icon")
	node10.Parent = node9

	local node11 = Runtime.managed(Instance.new("TextLabel"))
	node11.Name = "text_11"
	node11.Text = ""
	CollectionService:AddTag(node11, "LumlBase")
	CollectionService:AddTag(node11, "Slot-note")
	node11.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node11,
		update = function(parentSize)
			node11.Size = UDim2.new(30 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = node11,
		update = function(parentSize)
			node11.Position = UDim2.new(1 - 4 / parentSize.X, 0, 1 - 2 / parentSize.Y, 0)
		end,
	})

	local node12 = Runtime.managed(Instance.new("TextButton"))
	node12.Name = "s2"
	node12.Text = ""
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "Slot-slot")
	node12.LayoutOrder = 2
	local corner_node12 = Runtime.managed(Instance.new("UICorner"))
	corner_node12.CornerRadius = UDim.new(0, 0)
	corner_node12.Parent = node12
	node12.Parent = flow_node8
	table.insert(responsiveBindings, {
		parent = flow_node8,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(62 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = corner_node12,
		update = function(parentSize)
			corner_node12.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node13 = Runtime.managed(Instance.new("TextLabel"))
	node13.Name = "text_13"
	node13.Text = "🛡️"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "Slot-icon")
	node13.Parent = node12

	local node14 = Runtime.managed(Instance.new("TextLabel"))
	node14.Name = "text_14"
	node14.Text = ""
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "Slot-note")
	node14.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node14,
		update = function(parentSize)
			node14.Size = UDim2.new(30 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = node14,
		update = function(parentSize)
			node14.Position = UDim2.new(1 - 4 / parentSize.X, 0, 1 - 2 / parentSize.Y, 0)
		end,
	})

	local node15 = Runtime.managed(Instance.new("TextButton"))
	node15.Name = "s3"
	node15.Text = ""
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "Slot-slot")
	node15.LayoutOrder = 3
	local corner_node15 = Runtime.managed(Instance.new("UICorner"))
	corner_node15.CornerRadius = UDim.new(0, 0)
	corner_node15.Parent = node15
	node15.Parent = flow_node8
	table.insert(responsiveBindings, {
		parent = flow_node8,
		target = node15,
		update = function(parentSize)
			node15.Size = UDim2.new(62 / parentSize.X, 0, 62 / parentSize.Y, 0)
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
	node16.Text = "🧪"
	CollectionService:AddTag(node16, "LumlBase")
	CollectionService:AddTag(node16, "Slot-icon")
	node16.Parent = node15

	local node17 = Runtime.managed(Instance.new("TextLabel"))
	node17.Name = "text_17"
	node17.Text = "x5"
	CollectionService:AddTag(node17, "LumlBase")
	CollectionService:AddTag(node17, "Slot-note")
	node17.Parent = node15
	table.insert(responsiveBindings, {
		parent = node15,
		target = node17,
		update = function(parentSize)
			node17.Size = UDim2.new(30 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node15,
		target = node17,
		update = function(parentSize)
			node17.Position = UDim2.new(1 - 4 / parentSize.X, 0, 1 - 2 / parentSize.Y, 0)
		end,
	})

	local node18 = Runtime.managed(Instance.new("TextButton"))
	node18.Name = "s4"
	node18.Text = ""
	CollectionService:AddTag(node18, "LumlBase")
	CollectionService:AddTag(node18, "Slot-slot")
	node18.LayoutOrder = 4
	local corner_node18 = Runtime.managed(Instance.new("UICorner"))
	corner_node18.CornerRadius = UDim.new(0, 0)
	corner_node18.Parent = node18
	node18.Parent = flow_node8
	table.insert(responsiveBindings, {
		parent = flow_node8,
		target = node18,
		update = function(parentSize)
			node18.Size = UDim2.new(62 / parentSize.X, 0, 62 / parentSize.Y, 0)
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
	node19.Text = "🔑"
	CollectionService:AddTag(node19, "LumlBase")
	CollectionService:AddTag(node19, "Slot-icon")
	node19.Parent = node18

	local node20 = Runtime.managed(Instance.new("TextLabel"))
	node20.Name = "text_20"
	node20.Text = ""
	CollectionService:AddTag(node20, "LumlBase")
	CollectionService:AddTag(node20, "Slot-note")
	node20.Parent = node18
	table.insert(responsiveBindings, {
		parent = node18,
		target = node20,
		update = function(parentSize)
			node20.Size = UDim2.new(30 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = node20,
		update = function(parentSize)
			node20.Position = UDim2.new(1 - 4 / parentSize.X, 0, 1 - 2 / parentSize.Y, 0)
		end,
	})

	local node21 = Runtime.managed(Instance.new("Frame"))
	node21.Name = "frame_21"
	CollectionService:AddTag(node21, "LumlBase")
	CollectionService:AddTag(node21, "slotRow")
	local flow_node21 = Runtime.managed(Instance.new("Frame"))
	flow_node21.Name = "__MochiFlow_node21"
	flow_node21.BackgroundTransparency = 1
	flow_node21.BorderSizePixel = 0
	flow_node21.Position = UDim2.new(0, 0, 0, 0)
	flow_node21.Size = UDim2.new(1, 0, 1, 0)
	flow_node21.Parent = node21
	local layout_node21 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node21.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node21.FillDirection = Enum.FillDirection.Horizontal
	layout_node21.Wraps = false
	layout_node21.Padding = UDim.new(0, 0)
	layout_node21.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node21.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node21.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node21.Parent = flow_node21
	node21.LayoutOrder = 3
	node21.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node21,
		update = function(parentSize)
			node21.Size = UDim2.new(290 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node21,
		target = layout_node21,
		update = function(parentSize)
			layout_node21.Padding = UDim.new(14 / parentSize.X, 0)
		end,
	})

	local node22 = Runtime.managed(Instance.new("TextButton"))
	node22.Name = "s5"
	node22.Text = ""
	CollectionService:AddTag(node22, "LumlBase")
	CollectionService:AddTag(node22, "Slot-slot")
	node22.LayoutOrder = 1
	local corner_node22 = Runtime.managed(Instance.new("UICorner"))
	corner_node22.CornerRadius = UDim.new(0, 0)
	corner_node22.Parent = node22
	node22.Parent = flow_node21
	table.insert(responsiveBindings, {
		parent = flow_node21,
		target = node22,
		update = function(parentSize)
			node22.Size = UDim2.new(62 / parentSize.X, 0, 62 / parentSize.Y, 0)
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
	node23.Text = "🍎"
	CollectionService:AddTag(node23, "LumlBase")
	CollectionService:AddTag(node23, "Slot-icon")
	node23.Parent = node22

	local node24 = Runtime.managed(Instance.new("TextLabel"))
	node24.Name = "text_24"
	node24.Text = "x12"
	CollectionService:AddTag(node24, "LumlBase")
	CollectionService:AddTag(node24, "Slot-note")
	node24.Parent = node22
	table.insert(responsiveBindings, {
		parent = node22,
		target = node24,
		update = function(parentSize)
			node24.Size = UDim2.new(30 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node22,
		target = node24,
		update = function(parentSize)
			node24.Position = UDim2.new(1 - 4 / parentSize.X, 0, 1 - 2 / parentSize.Y, 0)
		end,
	})

	local node25 = Runtime.managed(Instance.new("TextButton"))
	node25.Name = "s6"
	node25.Text = ""
	CollectionService:AddTag(node25, "LumlBase")
	CollectionService:AddTag(node25, "Slot-slot")
	node25.LayoutOrder = 2
	local corner_node25 = Runtime.managed(Instance.new("UICorner"))
	corner_node25.CornerRadius = UDim.new(0, 0)
	corner_node25.Parent = node25
	node25.Parent = flow_node21
	table.insert(responsiveBindings, {
		parent = flow_node21,
		target = node25,
		update = function(parentSize)
			node25.Size = UDim2.new(62 / parentSize.X, 0, 62 / parentSize.Y, 0)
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
	node26.Text = ""
	CollectionService:AddTag(node26, "LumlBase")
	CollectionService:AddTag(node26, "Slot-icon")
	node26.Parent = node25

	local node27 = Runtime.managed(Instance.new("TextLabel"))
	node27.Name = "text_27"
	node27.Text = ""
	CollectionService:AddTag(node27, "LumlBase")
	CollectionService:AddTag(node27, "Slot-note")
	node27.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node27,
		update = function(parentSize)
			node27.Size = UDim2.new(30 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = node27,
		update = function(parentSize)
			node27.Position = UDim2.new(1 - 4 / parentSize.X, 0, 1 - 2 / parentSize.Y, 0)
		end,
	})

	local node28 = Runtime.managed(Instance.new("TextButton"))
	node28.Name = "s7"
	node28.Text = ""
	CollectionService:AddTag(node28, "LumlBase")
	CollectionService:AddTag(node28, "Slot-slot")
	node28.LayoutOrder = 3
	local corner_node28 = Runtime.managed(Instance.new("UICorner"))
	corner_node28.CornerRadius = UDim.new(0, 0)
	corner_node28.Parent = node28
	node28.Parent = flow_node21
	table.insert(responsiveBindings, {
		parent = flow_node21,
		target = node28,
		update = function(parentSize)
			node28.Size = UDim2.new(62 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node28,
		target = corner_node28,
		update = function(parentSize)
			corner_node28.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node29 = Runtime.managed(Instance.new("TextLabel"))
	node29.Name = "text_29"
	node29.Text = ""
	CollectionService:AddTag(node29, "LumlBase")
	CollectionService:AddTag(node29, "Slot-icon")
	node29.Parent = node28

	local node30 = Runtime.managed(Instance.new("TextLabel"))
	node30.Name = "text_30"
	node30.Text = ""
	CollectionService:AddTag(node30, "LumlBase")
	CollectionService:AddTag(node30, "Slot-note")
	node30.Parent = node28
	table.insert(responsiveBindings, {
		parent = node28,
		target = node30,
		update = function(parentSize)
			node30.Size = UDim2.new(30 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node28,
		target = node30,
		update = function(parentSize)
			node30.Position = UDim2.new(1 - 4 / parentSize.X, 0, 1 - 2 / parentSize.Y, 0)
		end,
	})

	local node31 = Runtime.managed(Instance.new("TextButton"))
	node31.Name = "s8"
	node31.Text = ""
	CollectionService:AddTag(node31, "LumlBase")
	CollectionService:AddTag(node31, "Slot-slot")
	node31.LayoutOrder = 4
	local corner_node31 = Runtime.managed(Instance.new("UICorner"))
	corner_node31.CornerRadius = UDim.new(0, 0)
	corner_node31.Parent = node31
	node31.Parent = flow_node21
	table.insert(responsiveBindings, {
		parent = flow_node21,
		target = node31,
		update = function(parentSize)
			node31.Size = UDim2.new(62 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node31,
		target = corner_node31,
		update = function(parentSize)
			corner_node31.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node32 = Runtime.managed(Instance.new("TextLabel"))
	node32.Name = "text_32"
	node32.Text = ""
	CollectionService:AddTag(node32, "LumlBase")
	CollectionService:AddTag(node32, "Slot-icon")
	node32.Parent = node31

	local node33 = Runtime.managed(Instance.new("TextLabel"))
	node33.Name = "text_33"
	node33.Text = ""
	CollectionService:AddTag(node33, "LumlBase")
	CollectionService:AddTag(node33, "Slot-note")
	node33.Parent = node31
	table.insert(responsiveBindings, {
		parent = node31,
		target = node33,
		update = function(parentSize)
			node33.Size = UDim2.new(30 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node31,
		target = node33,
		update = function(parentSize)
			node33.Position = UDim2.new(1 - 4 / parentSize.X, 0, 1 - 2 / parentSize.Y, 0)
		end,
	})

	local node34 = Runtime.managed(Instance.new("Frame"))
	node34.Name = "frame_34"
	CollectionService:AddTag(node34, "LumlBase")
	CollectionService:AddTag(node34, "tabs")
	local flow_node34 = Runtime.managed(Instance.new("Frame"))
	flow_node34.Name = "__MochiFlow_node34"
	flow_node34.BackgroundTransparency = 1
	flow_node34.BorderSizePixel = 0
	flow_node34.Position = UDim2.new(0, 0, 0, 0)
	flow_node34.Size = UDim2.new(1, 0, 1, 0)
	flow_node34.Parent = node34
	local layout_node34 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node34.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node34.FillDirection = Enum.FillDirection.Horizontal
	layout_node34.Wraps = false
	layout_node34.Padding = UDim.new(0, 0)
	layout_node34.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node34.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node34.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node34.Parent = flow_node34
	node34.LayoutOrder = 4
	node34.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node34,
		update = function(parentSize)
			node34.Size = UDim2.new(312 / parentSize.X, 0, 45 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node34,
		target = layout_node34,
		update = function(parentSize)
			layout_node34.Padding = UDim.new(12 / parentSize.X, 0)
		end,
	})

	local node35 = Runtime.managed(Instance.new("Frame"))
	node35.Name = "tabPets"
	CollectionService:AddTag(node35, "LumlBase")
	CollectionService:AddTag(node35, "Btn-lip")
	CollectionService:AddTag(node35, "Btn-small")
	node35.LayoutOrder = 1
	local corner_node35 = Runtime.managed(Instance.new("UICorner"))
	corner_node35.CornerRadius = UDim.new(0, 0)
	corner_node35.Parent = node35
	node35.Parent = flow_node34
	table.insert(responsiveBindings, {
		parent = flow_node34,
		target = node35,
		update = function(parentSize)
			node35.Size = UDim2.new(96 / parentSize.X, 0, 45 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node35,
		target = corner_node35,
		update = function(parentSize)
			corner_node35.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node36 = Runtime.managed(Instance.new("TextButton"))
	node36.Name = "tabPets_face"
	node36.Text = ""
	CollectionService:AddTag(node36, "LumlBase")
	CollectionService:AddTag(node36, "Btn-face")
	CollectionService:AddTag(node36, "Btn-small")
	CollectionService:AddTag(node36, "Btn-blue")
	local corner_node36 = Runtime.managed(Instance.new("UICorner"))
	corner_node36.CornerRadius = UDim.new(0, 0)
	corner_node36.Parent = node36
	node36.Parent = node35
	table.insert(responsiveBindings, {
		parent = node35,
		target = node36,
		update = function(parentSize)
			node36.Size = UDim2.new(96 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node36,
		target = corner_node36,
		update = function(parentSize)
			corner_node36.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node37 = Runtime.managed(Instance.new("TextLabel"))
	node37.Name = "text_37"
	node37.Text = "Pets"
	CollectionService:AddTag(node37, "LumlBase")
	CollectionService:AddTag(node37, "Btn-cap")
	CollectionService:AddTag(node37, "Btn-outline")
	node37.Parent = node36

	local node38 = Runtime.managed(Instance.new("Frame"))
	node38.Name = "tabHats"
	CollectionService:AddTag(node38, "LumlBase")
	CollectionService:AddTag(node38, "Btn-lip")
	CollectionService:AddTag(node38, "Btn-small")
	node38.LayoutOrder = 2
	local corner_node38 = Runtime.managed(Instance.new("UICorner"))
	corner_node38.CornerRadius = UDim.new(0, 0)
	corner_node38.Parent = node38
	node38.Parent = flow_node34
	table.insert(responsiveBindings, {
		parent = flow_node34,
		target = node38,
		update = function(parentSize)
			node38.Size = UDim2.new(96 / parentSize.X, 0, 45 / parentSize.Y, 0)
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
	node39.Name = "tabHats_face"
	node39.Text = ""
	CollectionService:AddTag(node39, "LumlBase")
	CollectionService:AddTag(node39, "Btn-face")
	CollectionService:AddTag(node39, "Btn-small")
	CollectionService:AddTag(node39, "Btn-gray")
	local corner_node39 = Runtime.managed(Instance.new("UICorner"))
	corner_node39.CornerRadius = UDim.new(0, 0)
	corner_node39.Parent = node39
	node39.Parent = node38
	table.insert(responsiveBindings, {
		parent = node38,
		target = node39,
		update = function(parentSize)
			node39.Size = UDim2.new(96 / parentSize.X, 0, 40 / parentSize.Y, 0)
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
	node40.Text = "Hats"
	CollectionService:AddTag(node40, "LumlBase")
	CollectionService:AddTag(node40, "Btn-cap")
	CollectionService:AddTag(node40, "Btn-outline")
	node40.Parent = node39

	local node41 = Runtime.managed(Instance.new("Frame"))
	node41.Name = "tabTrails"
	CollectionService:AddTag(node41, "LumlBase")
	CollectionService:AddTag(node41, "Btn-lip")
	CollectionService:AddTag(node41, "Btn-small")
	node41.LayoutOrder = 3
	local corner_node41 = Runtime.managed(Instance.new("UICorner"))
	corner_node41.CornerRadius = UDim.new(0, 0)
	corner_node41.Parent = node41
	node41.Parent = flow_node34
	table.insert(responsiveBindings, {
		parent = flow_node34,
		target = node41,
		update = function(parentSize)
			node41.Size = UDim2.new(96 / parentSize.X, 0, 45 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node41,
		target = corner_node41,
		update = function(parentSize)
			corner_node41.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node42 = Runtime.managed(Instance.new("TextButton"))
	node42.Name = "tabTrails_face"
	node42.Text = ""
	CollectionService:AddTag(node42, "LumlBase")
	CollectionService:AddTag(node42, "Btn-face")
	CollectionService:AddTag(node42, "Btn-small")
	CollectionService:AddTag(node42, "Btn-gray")
	local corner_node42 = Runtime.managed(Instance.new("UICorner"))
	corner_node42.CornerRadius = UDim.new(0, 0)
	corner_node42.Parent = node42
	node42.Parent = node41
	table.insert(responsiveBindings, {
		parent = node41,
		target = node42,
		update = function(parentSize)
			node42.Size = UDim2.new(96 / parentSize.X, 0, 40 / parentSize.Y, 0)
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
	node43.Text = "Trails"
	CollectionService:AddTag(node43, "LumlBase")
	CollectionService:AddTag(node43, "Btn-cap")
	CollectionService:AddTag(node43, "Btn-outline")
	node43.Parent = node42

	local node44 = Runtime.managed(Instance.new("TextLabel"))
	node44.Name = "pane"
	node44.Text = "Your pets show up here."
	CollectionService:AddTag(node44, "LumlBase")
	CollectionService:AddTag(node44, "text")
	node44.LayoutOrder = 5
	node44.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node44,
		update = function(parentSize)
			node44.Size = UDim2.new(320 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["window"] = node2,
		["close"] = node5,
		["close_face"] = node6,
		["s1"] = node9,
		["s2"] = node12,
		["s3"] = node15,
		["s4"] = node18,
		["s5"] = node22,
		["s6"] = node25,
		["s7"] = node28,
		["s8"] = node31,
		["tabPets"] = node35,
		["tabPets_face"] = node36,
		["tabHats"] = node38,
		["tabHats_face"] = node39,
		["tabTrails"] = node41,
		["tabTrails_face"] = node42,
		["pane"] = node44,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return Bag