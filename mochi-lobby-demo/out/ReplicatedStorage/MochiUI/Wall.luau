local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Wall = {}

function Wall.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Wall"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "WallStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "WallStyleLink"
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
	Runtime.addStyleRule(styleSheet, ".back", 10, {
		["BackgroundColor3"] = Color3.fromHex("5cc8ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".back::UIStroke", 10, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 8,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".welcome", 20, {
		["BackgroundColor3"] = Color3.fromHex("cf8594"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".installation", 30, {
		["BackgroundColor3"] = Color3.fromHex("dfb554"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".about", 40, {
		["BackgroundColor3"] = Color3.fromHex("89b15d"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".header", 50, {
		["Size"] = UDim2.new(0.94, 0, 0.14, 0),
	})
	Runtime.addStyleRule(styleSheet, ".columns", 60, {
		["Size"] = UDim2.new(0.94, 0, 0.76, 0),
	})
	Runtime.addStyleRule(styleSheet, ".card", 70, {
		["BackgroundColor3"] = Color3.fromHex("f4f7ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.485, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".card::UIStroke", 70, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 6,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".card::UICorner", 70, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".head", 80, {
		["Size"] = UDim2.new(0.9, 0, 0.12, 0),
	})
	Runtime.addStyleRule(styleSheet, ".rank", 90, {
		["BackgroundColor3"] = Color3.fromHex("dbe3f7"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.9, 0, 0.15, 0),
	})
	Runtime.addStyleRule(styleSheet, ".rank::UIStroke", 90, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".rank::UICorner", 90, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".first", 100, {
		["BackgroundColor3"] = Color3.fromHex("ffc629"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".big", 110, {
		["Size"] = UDim2.new(0.9, 0, 0.3, 0),
	})
	Runtime.addStyleRule(styleSheet, ".info", 120, {
		["Size"] = UDim2.new(0.9, 0, 0.1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".timer", 130, {
		["Size"] = UDim2.new(0.9, 0, 0.14, 0),
	})
	Runtime.addStyleRule(styleSheet, ".bubble", 140, {
		["BackgroundColor3"] = Color3.fromHex("f4f7ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.96, 0, 0.94, 0),
	})
	Runtime.addStyleRule(styleSheet, ".bubble::UIStroke", 140, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".bubble::UICorner", 140, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".shopName", 150, {
		["Size"] = UDim2.new(0.9, 0, 0.3, 0),
	})
	Runtime.addStyleRule(styleSheet, ".shopInfo", 160, {
		["Size"] = UDim2.new(0.9, 0, 0.18, 0),
	})
	Runtime.addStyleRule(styleSheet, ".lip", 170, {
		["BackgroundColor3"] = Color3.fromHex("161b2e"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".lip::UICorner", 170, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".joinLip", 180, {
		["Size"] = UDim2.new(0.8, 0, 0.16, 0),
	})
	Runtime.addStyleRule(styleSheet, ".openLip", 190, {
		["Size"] = UDim2.new(0.62, 0, 0.32, 0),
	})
	Runtime.addStyleRule(styleSheet, ".face", 200, {
		["Size"] = UDim2.new(1, 0, 0.88, 0),
	})
	Runtime.addStyleRule(styleSheet, ".face::UIStroke", 200, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".face::UICorner", 200, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".cap", 210, {
		["Size"] = UDim2.new(0.9, 0, 0.8, 0),
	})
	Runtime.addStyleRule(styleSheet, ".green", 220, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".green::UIGradient", 220, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.545098, 0.917647, 0.592157)), ColorSequenceKeypoint.new(0.45, Color3.new(0.545098, 0.917647, 0.592157)), ColorSequenceKeypoint.new(0.46, Color3.new(0.239216, 0.862745, 0.329412)), ColorSequenceKeypoint.new(1, Color3.new(0.239216, 0.862745, 0.329412))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".gold", 230, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".gold::UIGradient", 230, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.862745, 0.498039)), ColorSequenceKeypoint.new(0.45, Color3.new(1, 0.862745, 0.498039)), ColorSequenceKeypoint.new(0.46, Color3.new(1, 0.776471, 0.160784)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.776471, 0.160784))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0), NumberSequenceKeypoint.new(0.46, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".welcomeTitle", 240, {
		["Size"] = UDim2.new(0.92, 0, 0.1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".intro", 250, {
		["Size"] = UDim2.new(0.92, 0, 0.09, 0),
	})
	Runtime.addStyleRule(styleSheet, ".welcomeIntro", 260, {
		["Size"] = UDim2.new(0.9, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".fact", 270, {
		["BackgroundColor3"] = Color3.fromHex("dbe3f7"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.88, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".fact::UIStroke", 270, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".fact::UICorner", 270, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".installScroll", 290, {
		["Size"] = UDim2.new(0.94, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".credit", 300, {
		["Size"] = UDim2.new(0.9, 0, 0.06, 0),
	})
	Runtime.addStyleRule(styleSheet, ".banner", 310, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".banner::UICorner", 310, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".banner::UIStroke", 310, {
		["Color"] = Color3.new(0, 0, 0),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, "#text_18", 330, {
		["Position"] = UDim2.new(0.05, 0, 0.1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_3", 320, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_6", 320, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_7", 320, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_8", 320, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_9", 320, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_10", 320, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_12", 320, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_14", 320, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#timer", 320, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_18", 320, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})

	local node1 = Runtime.managed(Instance.new("SurfaceGui"))
	node1.Name = "board"
	node1.Parent = workspace:WaitForChild("Boards"):WaitForChild("WallPart")
	local worldStyleLink_node1 = Runtime.managed(Instance.new("StyleLink"))
	worldStyleLink_node1.StyleSheet = styleSheet
	worldStyleLink_node1.Parent = node1

	local node2 = Runtime.managed(Instance.new("Frame"))
	node2.Name = "frame_2"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "back")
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
	layout_node2.Padding = UDim.new(0.03, 0)
	layout_node2.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node2.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node2.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node2.Parent = flow_node2
	node2.Parent = node1

	local node3 = Runtime.managed(Instance.new("TextLabel"))
	node3.Name = "text_3"
	node3.TextScaled = true
	node3.Text = "🏆 SKY ISLAND BOARD"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "header")
	CollectionService:AddTag(node3, "outline")
	node3.LayoutOrder = 1
	node3.Parent = flow_node2

	local node4 = Runtime.managed(Instance.new("Frame"))
	node4.Name = "frame_4"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "columns")
	local flow_node4 = Runtime.managed(Instance.new("Frame"))
	flow_node4.Name = "__MochiFlow_node4"
	flow_node4.BackgroundTransparency = 1
	flow_node4.BorderSizePixel = 0
	flow_node4.Position = UDim2.new(0, 0, 0, 0)
	flow_node4.Size = UDim2.new(1, 0, 1, 0)
	flow_node4.Parent = node4
	local layout_node4 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node4.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node4.FillDirection = Enum.FillDirection.Horizontal
	layout_node4.Wraps = false
	layout_node4.Padding = UDim.new(0, 0)
	layout_node4.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node4.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node4.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node4.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node4.Parent = flow_node4
	node4.LayoutOrder = 2
	node4.Parent = flow_node2

	local node5 = Runtime.managed(Instance.new("Frame"))
	node5.Name = "frame_5"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "card")
	local flow_node5 = Runtime.managed(Instance.new("Frame"))
	flow_node5.Name = "__MochiFlow_node5"
	flow_node5.BackgroundTransparency = 1
	flow_node5.BorderSizePixel = 0
	flow_node5.Position = UDim2.new(0, 0, 0, 0)
	flow_node5.Size = UDim2.new(1, 0, 1, 0)
	flow_node5.Parent = node5
	local layout_node5 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node5.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node5.FillDirection = Enum.FillDirection.Vertical
	layout_node5.Wraps = false
	layout_node5.Padding = UDim.new(0.03, 0)
	layout_node5.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node5.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node5.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node5.Parent = flow_node5
	node5.LayoutOrder = 1
	local corner_node5 = Runtime.managed(Instance.new("UICorner"))
	corner_node5.CornerRadius = UDim.new(0, 0)
	corner_node5.Parent = node5
	node5.Parent = flow_node4
	table.insert(responsiveBindings, {
		parent = node5,
		target = corner_node5,
		update = function(parentSize)
			corner_node5.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node6 = Runtime.managed(Instance.new("TextLabel"))
	node6.Name = "text_6"
	node6.TextScaled = true
	node6.Text = "Top players"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "head")
	CollectionService:AddTag(node6, "outline")
	node6.LayoutOrder = 1
	node6.Parent = flow_node5

	local node7 = Runtime.managed(Instance.new("TextLabel"))
	node7.Name = "text_7"
	node7.TextScaled = true
	node7.Text = "1. BlockyBen   9,820"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "rank")
	CollectionService:AddTag(node7, "first")
	node7.LayoutOrder = 2
	local corner_node7 = Runtime.managed(Instance.new("UICorner"))
	corner_node7.CornerRadius = UDim.new(0, 0)
	corner_node7.Parent = node7
	node7.Parent = flow_node5
	table.insert(responsiveBindings, {
		parent = node7,
		target = corner_node7,
		update = function(parentSize)
			corner_node7.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node8 = Runtime.managed(Instance.new("TextLabel"))
	node8.Name = "text_8"
	node8.TextScaled = true
	node8.Text = "2. NoobMaster   7,415"
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "rank")
	node8.LayoutOrder = 3
	local corner_node8 = Runtime.managed(Instance.new("UICorner"))
	corner_node8.CornerRadius = UDim.new(0, 0)
	corner_node8.Parent = node8
	node8.Parent = flow_node5
	table.insert(responsiveBindings, {
		parent = node8,
		target = corner_node8,
		update = function(parentSize)
			corner_node8.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node9 = Runtime.managed(Instance.new("TextLabel"))
	node9.Name = "text_9"
	node9.TextScaled = true
	node9.Text = "3. You   6,300"
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "rank")
	node9.LayoutOrder = 4
	local corner_node9 = Runtime.managed(Instance.new("UICorner"))
	corner_node9.CornerRadius = UDim.new(0, 0)
	corner_node9.Parent = node9
	node9.Parent = flow_node5
	table.insert(responsiveBindings, {
		parent = node9,
		target = corner_node9,
		update = function(parentSize)
			corner_node9.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node10 = Runtime.managed(Instance.new("TextLabel"))
	node10.Name = "text_10"
	node10.TextScaled = true
	node10.Text = "4. PixelPia   5,900"
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "rank")
	node10.LayoutOrder = 5
	local corner_node10 = Runtime.managed(Instance.new("UICorner"))
	corner_node10.CornerRadius = UDim.new(0, 0)
	corner_node10.Parent = node10
	node10.Parent = flow_node5
	table.insert(responsiveBindings, {
		parent = node10,
		target = corner_node10,
		update = function(parentSize)
			corner_node10.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node11 = Runtime.managed(Instance.new("Frame"))
	node11.Name = "frame_11"
	CollectionService:AddTag(node11, "LumlBase")
	CollectionService:AddTag(node11, "card")
	local flow_node11 = Runtime.managed(Instance.new("Frame"))
	flow_node11.Name = "__MochiFlow_node11"
	flow_node11.BackgroundTransparency = 1
	flow_node11.BorderSizePixel = 0
	flow_node11.Position = UDim2.new(0, 0, 0, 0)
	flow_node11.Size = UDim2.new(1, 0, 1, 0)
	flow_node11.Parent = node11
	local layout_node11 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node11.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node11.FillDirection = Enum.FillDirection.Vertical
	layout_node11.Wraps = false
	layout_node11.Padding = UDim.new(0.03, 0)
	layout_node11.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node11.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node11.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node11.Parent = flow_node11
	node11.LayoutOrder = 2
	local corner_node11 = Runtime.managed(Instance.new("UICorner"))
	corner_node11.CornerRadius = UDim.new(0, 0)
	corner_node11.Parent = node11
	node11.Parent = flow_node4
	table.insert(responsiveBindings, {
		parent = node11,
		target = corner_node11,
		update = function(parentSize)
			corner_node11.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node12 = Runtime.managed(Instance.new("TextLabel"))
	node12.Name = "text_12"
	node12.TextScaled = true
	node12.Text = "Next event"
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "head")
	CollectionService:AddTag(node12, "outline")
	node12.LayoutOrder = 1
	node12.Parent = flow_node11

	local node13 = Runtime.managed(Instance.new("TextLabel"))
	node13.Name = "text_13"
	node13.TextScaled = true
	node13.Text = "🐉"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "big")
	node13.LayoutOrder = 2
	node13.Parent = flow_node11

	local node14 = Runtime.managed(Instance.new("TextLabel"))
	node14.Name = "text_14"
	node14.TextScaled = true
	node14.Text = "Dragon Raid"
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "info")
	node14.LayoutOrder = 3
	node14.Parent = flow_node11

	local node15 = Runtime.managed(Instance.new("TextLabel"))
	node15.Name = "timer"
	node15.TextScaled = true
	node15.Text = "02:00"
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "timer")
	CollectionService:AddTag(node15, "outline")
	node15.LayoutOrder = 4
	node15.Parent = flow_node11

	local node16 = Runtime.managed(Instance.new("Frame"))
	node16.Name = "frame_16"
	CollectionService:AddTag(node16, "LumlBase")
	CollectionService:AddTag(node16, "lip")
	CollectionService:AddTag(node16, "joinLip")
	node16.LayoutOrder = 5
	local corner_node16 = Runtime.managed(Instance.new("UICorner"))
	corner_node16.CornerRadius = UDim.new(0, 0)
	corner_node16.Parent = node16
	node16.Parent = flow_node11
	table.insert(responsiveBindings, {
		parent = node16,
		target = corner_node16,
		update = function(parentSize)
			corner_node16.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node17 = Runtime.managed(Instance.new("TextButton"))
	node17.Name = "join"
	node17.Text = ""
	CollectionService:AddTag(node17, "LumlBase")
	CollectionService:AddTag(node17, "face")
	CollectionService:AddTag(node17, "green")
	local corner_node17 = Runtime.managed(Instance.new("UICorner"))
	corner_node17.CornerRadius = UDim.new(0, 0)
	corner_node17.Parent = node17
	node17.Parent = node16
	table.insert(responsiveBindings, {
		parent = node17,
		target = corner_node17,
		update = function(parentSize)
			corner_node17.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node18 = Runtime.managed(Instance.new("TextLabel"))
	node18.Name = "text_18"
	node18.TextScaled = true
	node18.Text = "Join raid"
	CollectionService:AddTag(node18, "LumlBase")
	CollectionService:AddTag(node18, "cap")
	CollectionService:AddTag(node18, "outline")
	node18.Parent = node17

	local handle = Runtime.createHandle(screen, {
		["board"] = node1,
		["timer"] = node15,
		["join"] = node17,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	Runtime.backgroundImage(screen, "welcome", { image = "rbxassetid://84570361702136", scaleType = Enum.ScaleType.Crop })
	Runtime.backgroundImage(screen, "installation", { image = "rbxassetid://84570361702136", scaleType = Enum.ScaleType.Crop })
	Runtime.backgroundImage(screen, "about", { image = "rbxassetid://84570361702136", scaleType = Enum.ScaleType.Crop })
	return handle
end

return Wall