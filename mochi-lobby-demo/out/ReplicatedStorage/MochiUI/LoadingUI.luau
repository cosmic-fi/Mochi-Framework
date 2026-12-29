local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local LoadingUI = {}

function LoadingUI.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "LoadingUI"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.DisplayOrder = 50
	screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "LoadingUIStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "LoadingUIStyleLink"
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
	Runtime.addStyleRule(styleSheet, ".backdrop", 150, {
		["BackgroundColor3"] = Color3.fromHex("A8D672"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".loadTitle", 160, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".loadIcon", 170, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".loadIcon::UIStroke", 170, {
		["Color"] = Color3.fromHex("2b3150"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".loadIcon::UICorner", 170, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".loadBar", 180, {
		["BackgroundColor3"] = Color3.fromHex("2b3150"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".loadBar::UIStroke", 180, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".loadBar::UICorner", 180, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".loadFill", 190, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".loadFill::UICorner", 190, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".loadFill::UIGradient", 190, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.545098, 0.917647, 0.592157)), ColorSequenceKeypoint.new(0.4, Color3.new(0.545098, 0.917647, 0.592157)), ColorSequenceKeypoint.new(0.41, Color3.new(0.239216, 0.862745, 0.329412)), ColorSequenceKeypoint.new(1, Color3.new(0.239216, 0.862745, 0.329412))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.4, 0), NumberSequenceKeypoint.new(0.41, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".tip", 200, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".versiontext", 210, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip", 220, {
		["BackgroundColor3"] = Color3.fromHex("161b2e"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip::UIStroke", 220, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip::UICorner", 220, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face::UIStroke", 230, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face::UICorner", 230, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-cap", 240, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-blue", 250, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-blue::UIGradient", 250, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.509804, 0.737255, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.509804, 0.737255, 1)), ColorSequenceKeypoint.new(0.46, Color3.new(0.184314, 0.54902, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.184314, 0.54902, 1))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-green", 260, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-green::UIGradient", 260, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.545098, 0.917647, 0.592157)), ColorSequenceKeypoint.new(0.45, Color3.new(0.545098, 0.917647, 0.592157)), ColorSequenceKeypoint.new(0.46, Color3.new(0.239216, 0.862745, 0.329412)), ColorSequenceKeypoint.new(1, Color3.new(0.239216, 0.862745, 0.329412))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-red", 270, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-red::UIGradient", 270, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.580392, 0.619608)), ColorSequenceKeypoint.new(0.45, Color3.new(1, 0.580392, 0.619608)), ColorSequenceKeypoint.new(0.46, Color3.new(1, 0.301961, 0.368627)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.301961, 0.368627))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-gold", 280, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-gold::UIGradient", 280, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.862745, 0.498039)), ColorSequenceKeypoint.new(0.45, Color3.new(1, 0.862745, 0.498039)), ColorSequenceKeypoint.new(0.46, Color3.new(1, 0.776471, 0.160784)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.776471, 0.160784))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-gray", 290, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-gray::UIGradient", 290, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.760784, 0.784314, 0.831373)), ColorSequenceKeypoint.new(0.45, Color3.new(0.760784, 0.784314, 0.831373)), ColorSequenceKeypoint.new(0.46, Color3.new(0.603922, 0.639216, 0.721569)), ColorSequenceKeypoint.new(1, Color3.new(0.603922, 0.639216, 0.721569))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip.Btn-small", 300, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face.Btn-small", 310, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip.Btn-wide", 320, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face.Btn-wide", 330, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-lip.Btn-square", 340, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".Btn-face.Btn-square", 350, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#percent", 370, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_12", 370, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_3", 360, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 52,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#percent", 360, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#tip", 360, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#skip_face", 360, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_11", 360, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 18,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_12", 360, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "frame_1"
	CollectionService:AddTag(node1, "LumlBase")
	CollectionService:AddTag(node1, "screen")
	node1.Parent = screen

	local node2 = Runtime.managed(Instance.new("Frame"))
	node2.Name = "backdrop"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "backdrop")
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
	layout_node2.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node2.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node2.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node2.Parent = flow_node2
	node2.Parent = node1
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = layout_node2,
		update = function(parentSize)
			layout_node2.Padding = UDim.new(16 / parentSize.Y, 0)
		end,
	})

	local node3 = Runtime.managed(Instance.new("TextLabel"))
	node3.Name = "text_3"
	node3.Text = "Mochi Framework"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "loadTitle")
	CollectionService:AddTag(node3, "outline")
	node3.LayoutOrder = 1
	node3.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node3,
		update = function(parentSize)
			node3.Size = UDim2.new(700 / parentSize.X, 0, 64 / parentSize.Y, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("ImageLabel"))
	node4.Name = "icon"
	node4.Image = "rbxassetid://135944955461285"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "loadIcon")
	node4.LayoutOrder = 2
	local corner_node4 = Runtime.managed(Instance.new("UICorner"))
	corner_node4.CornerRadius = UDim.new(0, 0)
	corner_node4.Parent = node4
	node4.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node4,
		update = function(parentSize)
			node4.Size = UDim2.new(110 / parentSize.X, 0, 110 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node4,
		target = corner_node4,
		update = function(parentSize)
			corner_node4.CornerRadius = UDim.new(0, 15)
		end,
	})

	local node5 = Runtime.managed(Instance.new("Frame"))
	node5.Name = "frame_5"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "loadBar")
	node5.LayoutOrder = 3
	local corner_node5 = Runtime.managed(Instance.new("UICorner"))
	corner_node5.CornerRadius = UDim.new(0, 0)
	corner_node5.Parent = node5
	node5.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node5,
		update = function(parentSize)
			node5.Size = UDim2.new(420 / parentSize.X, 0, 36 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node5,
		target = corner_node5,
		update = function(parentSize)
			corner_node5.CornerRadius = UDim.new(0, 18)
		end,
	})

	local node6 = Runtime.managed(Instance.new("Frame"))
	node6.Name = "loadFill"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "loadFill")
	local corner_node6 = Runtime.managed(Instance.new("UICorner"))
	corner_node6.CornerRadius = UDim.new(0, 0)
	corner_node6.Parent = node6
	node6.Parent = node5
	table.insert(responsiveBindings, {
		parent = node6,
		target = corner_node6,
		update = function(parentSize)
			corner_node6.CornerRadius = UDim.new(0, 18)
		end,
	})

	local node7 = Runtime.managed(Instance.new("TextLabel"))
	node7.Name = "percent"
	node7.Text = "0%"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "barText")
	CollectionService:AddTag(node7, "outline")
	node7.Parent = node5

	local node8 = Runtime.managed(Instance.new("TextLabel"))
	node8.Name = "tip"
	node8.Text = "Loading..."
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "tip")
	node8.LayoutOrder = 4
	node8.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node8,
		update = function(parentSize)
			node8.Size = UDim2.new(600 / parentSize.X, 0, 26 / parentSize.Y, 0)
		end,
	})

	local node9 = Runtime.managed(Instance.new("Frame"))
	node9.Name = "skip"
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "Btn-lip")
	CollectionService:AddTag(node9, "Btn-small")
	node9.LayoutOrder = 5
	local corner_node9 = Runtime.managed(Instance.new("UICorner"))
	corner_node9.CornerRadius = UDim.new(0, 0)
	corner_node9.Parent = node9
	node9.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node9,
		update = function(parentSize)
			node9.Size = UDim2.new(96 / parentSize.X, 0, 45 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = corner_node9,
		update = function(parentSize)
			corner_node9.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node10 = Runtime.managed(Instance.new("TextButton"))
	node10.Name = "skip_face"
	node10.Text = ""
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "Btn-face")
	CollectionService:AddTag(node10, "Btn-small")
	CollectionService:AddTag(node10, "Btn-blue")
	local corner_node10 = Runtime.managed(Instance.new("UICorner"))
	corner_node10.CornerRadius = UDim.new(0, 0)
	corner_node10.Parent = node10
	node10.Parent = node9
	table.insert(responsiveBindings, {
		parent = node9,
		target = node10,
		update = function(parentSize)
			node10.Size = UDim2.new(96 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node10,
		target = corner_node10,
		update = function(parentSize)
			corner_node10.CornerRadius = UDim.new(0, 12)
		end,
	})

	local node11 = Runtime.managed(Instance.new("TextLabel"))
	node11.Name = "text_11"
	node11.Text = "Skip"
	CollectionService:AddTag(node11, "LumlBase")
	CollectionService:AddTag(node11, "Btn-cap")
	CollectionService:AddTag(node11, "Btn-outline")
	node11.Parent = node10

	local node12 = Runtime.managed(Instance.new("TextLabel"))
	node12.Name = "text_12"
	node12.TextScaled = true
	node12.Text = "Mochi Framework // v0.1.3 // Preiview Experience"
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "versiontext")
	node12.Parent = node2
	table.insert(responsiveBindings, {
		parent = node2,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(400 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node2,
		target = node12,
		update = function(parentSize)
			node12.Position = UDim2.new(10 / parentSize.X, 0, 1 - 10 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["backdrop"] = node2,
		["icon"] = node4,
		["loadFill"] = node6,
		["percent"] = node7,
		["tip"] = node8,
		["skip"] = node9,
		["skip_face"] = node10,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	Runtime.backgroundImage(screen, "backdrop", { image = "rbxassetid://84570361702136", scaleType = Enum.ScaleType.Crop })
	return handle
end

return LoadingUI