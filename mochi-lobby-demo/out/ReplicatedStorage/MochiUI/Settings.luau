local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Settings = {}

function Settings.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Settings"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.DisplayOrder = 5
	screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "SettingsStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "SettingsStyleLink"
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
	Runtime.addStyleRule(styleSheet, "TextButton.slotOn", 340, {
		["BackgroundColor3"] = Color3.fromHex("ffc629"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, "TextButton.slotOn::UIStroke", 340, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 5,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip.Btn-small", 350, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face.Btn-small", 360, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip.Btn-wide", 370, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face.Btn-wide", 380, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip.Btn-square", 390, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face.Btn-square", 400, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_4", 410, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 26,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#close_face", 410, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_7", 410, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#code", 410, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_10", 410, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#music", 410, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_14", 410, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#sfx", 410, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#volume", 410, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#track", 410, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#damage_face", 410, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_23", 410, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#locked_face", 410, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_26", 410, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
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
	node4.Text = "Settings"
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

	local node8 = Runtime.managed(Instance.new("TextBox"))
	node8.Name = "code"
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "code")
	node8.LayoutOrder = 2
	local corner_node8 = Runtime.managed(Instance.new("UICorner"))
	corner_node8.CornerRadius = UDim.new(0, 0)
	corner_node8.Parent = node8
	node8.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node8,
		update = function(parentSize)
			node8.Size = UDim2.new(332 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node8,
		target = corner_node8,
		update = function(parentSize)
			corner_node8.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node9 = Runtime.managed(Instance.new("Frame"))
	node9.Name = "frame_9"
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "line")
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
	layout_node9.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node9.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node9.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node9.Parent = flow_node9
	node9.LayoutOrder = 3
	node9.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node9,
		update = function(parentSize)
			node9.Size = UDim2.new(332 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})

	local node10 = Runtime.managed(Instance.new("TextLabel"))
	node10.Name = "text_10"
	node10.Text = "Music"
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "label")
	node10.LayoutOrder = 1
	node10.Parent = flow_node9
	table.insert(responsiveBindings, {
		parent = flow_node9,
		target = node10,
		update = function(parentSize)
			node10.Size = UDim2.new(220 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})

	local node11 = Runtime.managed(Instance.new("TextButton"))
	node11.Name = "music"
	node11.Text = ""
	CollectionService:AddTag(node11, "LumlBase")
	CollectionService:AddTag(node11, "switch")
	CollectionService:AddTag(node11, "switchOn")
	node11.LayoutOrder = 2
	local corner_node11 = Runtime.managed(Instance.new("UICorner"))
	corner_node11.CornerRadius = UDim.new(0, 0)
	corner_node11.Parent = node11
	node11.Parent = flow_node9
	table.insert(responsiveBindings, {
		parent = flow_node9,
		target = node11,
		update = function(parentSize)
			node11.Size = UDim2.new(64 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node11,
		target = corner_node11,
		update = function(parentSize)
			corner_node11.CornerRadius = UDim.new(0, 17)
		end,
	})

	local node12 = Runtime.managed(Instance.new("Frame"))
	node12.Name = "musicKnob"
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "knob")
	local corner_node12 = Runtime.managed(Instance.new("UICorner"))
	corner_node12.CornerRadius = UDim.new(0, 0)
	corner_node12.Parent = node12
	node12.Parent = node11
	table.insert(responsiveBindings, {
		parent = node11,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(26 / parentSize.X, 0, 26 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = corner_node12,
		update = function(parentSize)
			corner_node12.CornerRadius = UDim.new(0, 13)
		end,
	})

	local node13 = Runtime.managed(Instance.new("Frame"))
	node13.Name = "frame_13"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "line")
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
	layout_node13.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node13.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node13.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node13.Parent = flow_node13
	node13.LayoutOrder = 4
	node13.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node13,
		update = function(parentSize)
			node13.Size = UDim2.new(332 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})

	local node14 = Runtime.managed(Instance.new("TextLabel"))
	node14.Name = "text_14"
	node14.Text = "Sound effects"
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "label")
	node14.LayoutOrder = 1
	node14.Parent = flow_node13
	table.insert(responsiveBindings, {
		parent = flow_node13,
		target = node14,
		update = function(parentSize)
			node14.Size = UDim2.new(220 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})

	local node15 = Runtime.managed(Instance.new("TextButton"))
	node15.Name = "sfx"
	node15.Text = ""
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "switch")
	node15.LayoutOrder = 2
	local corner_node15 = Runtime.managed(Instance.new("UICorner"))
	corner_node15.CornerRadius = UDim.new(0, 0)
	corner_node15.Parent = node15
	node15.Parent = flow_node13
	table.insert(responsiveBindings, {
		parent = flow_node13,
		target = node15,
		update = function(parentSize)
			node15.Size = UDim2.new(64 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node15,
		target = corner_node15,
		update = function(parentSize)
			corner_node15.CornerRadius = UDim.new(0, 17)
		end,
	})

	local node16 = Runtime.managed(Instance.new("Frame"))
	node16.Name = "sfxKnob"
	CollectionService:AddTag(node16, "LumlBase")
	CollectionService:AddTag(node16, "knob")
	local corner_node16 = Runtime.managed(Instance.new("UICorner"))
	corner_node16.CornerRadius = UDim.new(0, 0)
	corner_node16.Parent = node16
	node16.Parent = node15
	table.insert(responsiveBindings, {
		parent = node15,
		target = node16,
		update = function(parentSize)
			node16.Size = UDim2.new(26 / parentSize.X, 0, 26 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node16,
		target = corner_node16,
		update = function(parentSize)
			corner_node16.CornerRadius = UDim.new(0, 13)
		end,
	})

	local node17 = Runtime.managed(Instance.new("TextLabel"))
	node17.Name = "volume"
	node17.Text = "Volume 60%"
	CollectionService:AddTag(node17, "LumlBase")
	CollectionService:AddTag(node17, "text")
	node17.LayoutOrder = 5
	node17.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node17,
		update = function(parentSize)
			node17.Size = UDim2.new(320 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})

	local node18 = Runtime.managed(Instance.new("TextButton"))
	node18.Name = "track"
	node18.Text = ""
	CollectionService:AddTag(node18, "LumlBase")
	CollectionService:AddTag(node18, "track")
	node18.LayoutOrder = 6
	local corner_node18 = Runtime.managed(Instance.new("UICorner"))
	corner_node18.CornerRadius = UDim.new(0, 0)
	corner_node18.Parent = node18
	node18.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node18,
		update = function(parentSize)
			node18.Size = UDim2.new(332 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = corner_node18,
		update = function(parentSize)
			corner_node18.CornerRadius = UDim.new(0, 9)
		end,
	})

	local node19 = Runtime.managed(Instance.new("Frame"))
	node19.Name = "level"
	CollectionService:AddTag(node19, "LumlBase")
	CollectionService:AddTag(node19, "level")
	local corner_node19 = Runtime.managed(Instance.new("UICorner"))
	corner_node19.CornerRadius = UDim.new(0, 0)
	corner_node19.Parent = node19
	node19.Parent = node18
	table.insert(responsiveBindings, {
		parent = node19,
		target = corner_node19,
		update = function(parentSize)
			corner_node19.CornerRadius = UDim.new(0, 9)
		end,
	})

	local node20 = Runtime.managed(Instance.new("Frame"))
	node20.Name = "frame_20"
	CollectionService:AddTag(node20, "LumlBase")
	CollectionService:AddTag(node20, "row")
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
	layout_node20.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node20.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node20.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node20.Parent = flow_node20
	node20.LayoutOrder = 7
	node20.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node20,
		update = function(parentSize)
			node20.Size = UDim2.new(332 / parentSize.X, 0, 49 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node20,
		target = layout_node20,
		update = function(parentSize)
			layout_node20.Padding = UDim.new(14 / parentSize.X, 0)
		end,
	})

	local node21 = Runtime.managed(Instance.new("Frame"))
	node21.Name = "damage"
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
	node22.Name = "damage_face"
	node22.Text = ""
	CollectionService:AddTag(node22, "LumlBase")
	CollectionService:AddTag(node22, "Btn-face")
	CollectionService:AddTag(node22, "Btn-small")
	CollectionService:AddTag(node22, "Btn-red")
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
	node23.Text = "Test hit"
	CollectionService:AddTag(node23, "LumlBase")
	CollectionService:AddTag(node23, "Btn-cap")
	CollectionService:AddTag(node23, "Btn-outline")
	node23.Parent = node22

	local node24 = Runtime.managed(Instance.new("Frame"))
	node24.Name = "locked"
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
	node25.Name = "locked_face"
	node25.Text = ""
	CollectionService:AddTag(node25, "LumlBase")
	CollectionService:AddTag(node25, "Btn-face")
	CollectionService:AddTag(node25, "Btn-small")
	CollectionService:AddTag(node25, "Btn-gray")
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
	node26.Text = "Locked"
	CollectionService:AddTag(node26, "LumlBase")
	CollectionService:AddTag(node26, "Btn-cap")
	CollectionService:AddTag(node26, "Btn-outline")
	node26.Parent = node25

	local handle = Runtime.createHandle(screen, {
		["window"] = node2,
		["close"] = node5,
		["close_face"] = node6,
		["code"] = node8,
		["music"] = node11,
		["musicKnob"] = node12,
		["sfx"] = node15,
		["sfxKnob"] = node16,
		["volume"] = node17,
		["track"] = node18,
		["level"] = node19,
		["damage"] = node21,
		["damage_face"] = node22,
		["locked"] = node24,
		["locked_face"] = node25,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return Settings