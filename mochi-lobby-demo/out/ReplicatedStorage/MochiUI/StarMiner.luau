local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local StarMiner = {}

function StarMiner.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "StarMiner"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "StarMinerStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "StarMinerStyleLink"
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
	Runtime.addStyleRule(styleSheet, ".label", 10, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
	})
	Runtime.addStyleRule(styleSheet, ".btn::UICorner", 20, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".blue", 30, {
		["BackgroundColor3"] = Color3.fromHex("2374d9"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".green", 40, {
		["BackgroundColor3"] = Color3.fromHex("1fae5f"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".red", 50, {
		["BackgroundColor3"] = Color3.fromHex("d93a6a"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".gold", 60, {
		["BackgroundColor3"] = Color3.fromHex("d99100"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".fill", 70, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".pill", 80, {
		["BackgroundColor3"] = Color3.fromHex("2a2660"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".pill::UICorner", 80, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".nav", 110, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".mine", 160, {
		["Size"] = UDim2.new(0.3, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".overlay", 170, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".panel", 180, {
		["BackgroundColor3"] = Color3.fromHex("2a2660"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".panel::UICorner", 180, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".title", 190, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".close", 200, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".list", 210, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".row", 220, {
		["BackgroundColor3"] = Color3.fromHex("3b3685"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".row::UICorner", 220, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".name", 230, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".info", 240, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".action", 250, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".toast", 260, {
		["Size"] = UDim2.new(0.4, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".blue:Hover", 270, {
		["BackgroundColor3"] = Color3.fromHex("3aa8ff"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".green:Hover", 280, {
		["BackgroundColor3"] = Color3.fromHex("38e58a"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".red:Hover", 290, {
		["BackgroundColor3"] = Color3.fromHex("ff5fa8"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".gold:Hover", 300, {
		["BackgroundColor3"] = Color3.fromHex("ffb81f"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, "#frame_1", 320, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_3", 320, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(1, 0),
	})
	Runtime.addStyleRule(styleSheet, "#navShop", 320, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#navShips", 320, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#navQuests", 320, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#navRanks", 320, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#mine", 320, {
		["Position"] = UDim2.new(0.35, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 1),
	})
	Runtime.addStyleRule(styleSheet, "#modal", 320, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#title", 320, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#close", 320, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(1, 0),
	})
	Runtime.addStyleRule(styleSheet, "#list", 320, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toast", 320, {
		["Position"] = UDim2.new(0.3, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node16_text_17_13", 320, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node16_text_18_13", 320, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#button_template_node16_button_19_13", 320, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(1, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_2", 310, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#money", 310, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#navShop", 310, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#navShips", 310, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#navQuests", 310, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#navRanks", 310, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#mine", 310, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 28,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#title", 310, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#close", 310, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#toast", 310, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node16_text_17_13", 310, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node16_text_18_13", 310, {
		["TextColor3"] = Color3.fromHex("9fe8ff"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#button_template_node16_button_19_13", 310, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "frame_1"
	CollectionService:AddTag(node1, "LumlBase")
	CollectionService:AddTag(node1, "pill")
	CollectionService:AddTag(node1, "player")
	local corner_node1 = Runtime.managed(Instance.new("UICorner"))
	corner_node1.CornerRadius = UDim.new(0, 0)
	corner_node1.Parent = node1
	node1.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node1,
		update = function(parentSize)
			node1.Size = UDim2.new(240 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = corner_node1,
		update = function(parentSize)
			corner_node1.CornerRadius = UDim.new(22 / math.min(parentSize.X, parentSize.Y), 0)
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
	node2.Text = "Cosmo  |  Pilot Lv 14"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "label")
	CollectionService:AddTag(node2, "fill")
	node2.Parent = node1

	local node3 = Runtime.managed(Instance.new("Frame"))
	node3.Name = "frame_3"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "pill")
	CollectionService:AddTag(node3, "money")
	local corner_node3 = Runtime.managed(Instance.new("UICorner"))
	corner_node3.CornerRadius = UDim.new(0, 0)
	corner_node3.Parent = node3
	node3.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node3,
		update = function(parentSize)
			node3.Size = UDim2.new(240 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node3,
		target = corner_node3,
		update = function(parentSize)
			corner_node3.CornerRadius = UDim.new(22 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node3,
		update = function(parentSize)
			node3.Position = UDim2.new(1 - 16 / parentSize.X, 0, 56 / parentSize.Y, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("TextLabel"))
	node4.Name = "money"
	node4.Text = "0"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "label")
	CollectionService:AddTag(node4, "fill")
	node4.Parent = node3

	local node5 = Runtime.managed(Instance.new("TextButton"))
	node5.Name = "navShop"
	node5.Text = "SHOP"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "btn")
	CollectionService:AddTag(node5, "blue")
	CollectionService:AddTag(node5, "nav")
	CollectionService:AddTag(node5, "n1")
	local corner_node5 = Runtime.managed(Instance.new("UICorner"))
	corner_node5.CornerRadius = UDim.new(0, 0)
	corner_node5.Parent = node5
	node5.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node5,
		update = function(parentSize)
			node5.Size = UDim2.new(120 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node5,
		target = corner_node5,
		update = function(parentSize)
			corner_node5.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node5,
		update = function(parentSize)
			node5.Position = UDim2.new(16 / parentSize.X, 0, 130 / parentSize.Y, 0)
		end,
	})

	local node6 = Runtime.managed(Instance.new("TextButton"))
	node6.Name = "navShips"
	node6.Text = "SHIPS"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "btn")
	CollectionService:AddTag(node6, "blue")
	CollectionService:AddTag(node6, "nav")
	CollectionService:AddTag(node6, "n2")
	local corner_node6 = Runtime.managed(Instance.new("UICorner"))
	corner_node6.CornerRadius = UDim.new(0, 0)
	corner_node6.Parent = node6
	node6.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node6,
		update = function(parentSize)
			node6.Size = UDim2.new(120 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node6,
		target = corner_node6,
		update = function(parentSize)
			corner_node6.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node6,
		update = function(parentSize)
			node6.Position = UDim2.new(16 / parentSize.X, 0, 194 / parentSize.Y, 0)
		end,
	})

	local node7 = Runtime.managed(Instance.new("TextButton"))
	node7.Name = "navQuests"
	node7.Text = "MISSIONS"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "btn")
	CollectionService:AddTag(node7, "blue")
	CollectionService:AddTag(node7, "nav")
	CollectionService:AddTag(node7, "n3")
	local corner_node7 = Runtime.managed(Instance.new("UICorner"))
	corner_node7.CornerRadius = UDim.new(0, 0)
	corner_node7.Parent = node7
	node7.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node7,
		update = function(parentSize)
			node7.Size = UDim2.new(120 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node7,
		target = corner_node7,
		update = function(parentSize)
			corner_node7.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node7,
		update = function(parentSize)
			node7.Position = UDim2.new(16 / parentSize.X, 0, 258 / parentSize.Y, 0)
		end,
	})

	local node8 = Runtime.managed(Instance.new("TextButton"))
	node8.Name = "navRanks"
	node8.Text = "RANKS"
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "btn")
	CollectionService:AddTag(node8, "blue")
	CollectionService:AddTag(node8, "nav")
	CollectionService:AddTag(node8, "n4")
	local corner_node8 = Runtime.managed(Instance.new("UICorner"))
	corner_node8.CornerRadius = UDim.new(0, 0)
	corner_node8.Parent = node8
	node8.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node8,
		update = function(parentSize)
			node8.Size = UDim2.new(120 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node8,
		target = corner_node8,
		update = function(parentSize)
			corner_node8.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node8,
		update = function(parentSize)
			node8.Position = UDim2.new(16 / parentSize.X, 0, 322 / parentSize.Y, 0)
		end,
	})

	local node9 = Runtime.managed(Instance.new("TextButton"))
	node9.Name = "mine"
	node9.Text = "MINE ASTEROID"
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "btn")
	CollectionService:AddTag(node9, "green")
	CollectionService:AddTag(node9, "mine")
	local corner_node9 = Runtime.managed(Instance.new("UICorner"))
	corner_node9.CornerRadius = UDim.new(0, 0)
	corner_node9.Parent = node9
	node9.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node9,
		update = function(parentSize)
			node9.Size = UDim2.new(0.3, 0, 64 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = corner_node9,
		update = function(parentSize)
			corner_node9.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node9,
		update = function(parentSize)
			node9.Position = UDim2.new(0.35, 0, 1 - 24 / parentSize.Y, 0)
		end,
	})

	local node10 = Runtime.managed(Instance.new("Frame"))
	node10.Name = "modal"
	node10.Visible = false
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "overlay")
	local flow_node10 = Runtime.managed(Instance.new("Frame"))
	flow_node10.Name = "__MochiFlow_node10"
	flow_node10.BackgroundTransparency = 1
	flow_node10.BorderSizePixel = 0
	flow_node10.Position = UDim2.new(0, 0, 0, 0)
	flow_node10.Size = UDim2.new(1, 0, 1, 0)
	flow_node10.Parent = node10
	local layout_node10 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node10.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node10.FillDirection = Enum.FillDirection.Horizontal
	layout_node10.Wraps = false
	layout_node10.Padding = UDim.new(0, 0)
	layout_node10.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node10.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node10.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node10.Parent = flow_node10
	node10.Parent = screen

	local node11 = Runtime.managed(Instance.new("Frame"))
	node11.Name = "frame_11"
	CollectionService:AddTag(node11, "LumlBase")
	CollectionService:AddTag(node11, "panel")
	node11.LayoutOrder = 1
	local corner_node11 = Runtime.managed(Instance.new("UICorner"))
	corner_node11.CornerRadius = UDim.new(0, 0)
	corner_node11.Parent = node11
	node11.Parent = flow_node10
	table.insert(responsiveBindings, {
		parent = flow_node10,
		target = node11,
		update = function(parentSize)
			node11.Size = UDim2.new(520 / parentSize.X, 0, 352 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node11,
		target = corner_node11,
		update = function(parentSize)
			corner_node11.CornerRadius = UDim.new(20 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node12 = Runtime.managed(Instance.new("TextLabel"))
	node12.Name = "title"
	node12.Text = "SHOP"
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "label")
	CollectionService:AddTag(node12, "title")
	node12.Parent = node11
	table.insert(responsiveBindings, {
		parent = node11,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(220 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node11,
		target = node12,
		update = function(parentSize)
			node12.Position = UDim2.new(20 / parentSize.X, 0, 14 / parentSize.Y, 0)
		end,
	})

	local node13 = Runtime.managed(Instance.new("TextButton"))
	node13.Name = "close"
	node13.Text = "X"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "btn")
	CollectionService:AddTag(node13, "red")
	CollectionService:AddTag(node13, "close")
	local corner_node13 = Runtime.managed(Instance.new("UICorner"))
	corner_node13.CornerRadius = UDim.new(0, 0)
	corner_node13.Parent = node13
	node13.Parent = node11
	table.insert(responsiveBindings, {
		parent = node11,
		target = node13,
		update = function(parentSize)
			node13.Size = UDim2.new(44 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node13,
		target = corner_node13,
		update = function(parentSize)
			corner_node13.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node11,
		target = node13,
		update = function(parentSize)
			node13.Position = UDim2.new(1 - 14 / parentSize.X, 0, 14 / parentSize.Y, 0)
		end,
	})

	local node14 = Runtime.managed(Instance.new("Frame"))
	node14.Name = "list"
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "list")
	local flow_node14 = Runtime.managed(Instance.new("Frame"))
	flow_node14.Name = "__MochiFlow_node14"
	flow_node14.BackgroundTransparency = 1
	flow_node14.BorderSizePixel = 0
	flow_node14.Position = UDim2.new(0, 0, 0, 0)
	flow_node14.Size = UDim2.new(1, 0, 1, 0)
	flow_node14.Parent = node14
	local layout_node14 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node14.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node14.FillDirection = Enum.FillDirection.Vertical
	layout_node14.Wraps = false
	layout_node14.Padding = UDim.new(0, 0)
	layout_node14.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node14.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node14.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node14.Parent = flow_node14
	node14.Parent = node11
	table.insert(responsiveBindings, {
		parent = node11,
		target = node14,
		update = function(parentSize)
			node14.Size = UDim2.new(488 / parentSize.X, 0, 262 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node14,
		target = layout_node14,
		update = function(parentSize)
			layout_node14.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node11,
		target = node14,
		update = function(parentSize)
			node14.Position = UDim2.new(16 / parentSize.X, 0, 74 / parentSize.Y, 0)
		end,
	})

	local node15 = Runtime.managed(Instance.new("TextLabel"))
	node15.Name = "toast"
	node15.Visible = false
	node15.Text = "Hi"
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "label")
	CollectionService:AddTag(node15, "toast")
	node15.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node15,
		update = function(parentSize)
			node15.Size = UDim2.new(0.4, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node15,
		update = function(parentSize)
			node15.Position = UDim2.new(0.3, 0, 1 - 100 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["money"] = node4,
		["navShop"] = node5,
		["navShips"] = node6,
		["navQuests"] = node7,
		["navRanks"] = node8,
		["mine"] = node9,
		["modal"] = node10,
		["title"] = node12,
		["close"] = node13,
		["list"] = node14,
		["toast"] = node15,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)
	handle.templates["Row"] = function(templateParent, data)
		local node16 = Runtime.managed(Instance.new("Frame"))
		node16.Name = "frame_node16"
		CollectionService:AddTag(node16, "LumlBase")
		CollectionService:AddTag(node16, "row")
		node16.LayoutOrder = 1
		local corner_node16 = Runtime.managed(Instance.new("UICorner"))
		corner_node16.CornerRadius = UDim.new(0, 0)
		corner_node16.Parent = node16
		node16.Parent = flow_node14
		table.insert(responsiveBindings, {
			parent = flow_node14,
			target = node16,
			update = function(parentSize)
				node16.Size = UDim2.new(488 / parentSize.X, 0, 58 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = node16,
			target = corner_node16,
			update = function(parentSize)
				corner_node16.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
			end,
		})
		local template_node16_text_17_13 = Runtime.managed(Instance.new("TextLabel"))
		template_node16_text_17_13.Name = "text_template_node16_text_17_13"
		template_node16_text_17_13.Text = tostring(data["name"])
		CollectionService:AddTag(template_node16_text_17_13, "LumlBase")
		CollectionService:AddTag(template_node16_text_17_13, "label")
		CollectionService:AddTag(template_node16_text_17_13, "name")
		template_node16_text_17_13.Parent = node16
		table.insert(responsiveBindings, {
			parent = node16,
			target = template_node16_text_17_13,
			update = function(parentSize)
				template_node16_text_17_13.Size = UDim2.new(190 / parentSize.X, 0, 58 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = node16,
			target = template_node16_text_17_13,
			update = function(parentSize)
				template_node16_text_17_13.Position = UDim2.new(12 / parentSize.X, 0, 0, 0)
			end,
		})
		local template_node16_text_18_13 = Runtime.managed(Instance.new("TextLabel"))
		template_node16_text_18_13.Name = "text_template_node16_text_18_13"
		template_node16_text_18_13.Text = tostring(data["info"])
		CollectionService:AddTag(template_node16_text_18_13, "LumlBase")
		CollectionService:AddTag(template_node16_text_18_13, "label")
		CollectionService:AddTag(template_node16_text_18_13, "info")
		template_node16_text_18_13.Parent = node16
		table.insert(responsiveBindings, {
			parent = node16,
			target = template_node16_text_18_13,
			update = function(parentSize)
				template_node16_text_18_13.Size = UDim2.new(140 / parentSize.X, 0, 58 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = node16,
			target = template_node16_text_18_13,
			update = function(parentSize)
				template_node16_text_18_13.Position = UDim2.new(205 / parentSize.X, 0, 0, 0)
			end,
		})
		local template_node16_button_19_13 = Runtime.managed(Instance.new("TextButton"))
		template_node16_button_19_13.Name = "button_template_node16_button_19_13"
		template_node16_button_19_13.Text = tostring(data["action"])
		CollectionService:AddTag(template_node16_button_19_13, "LumlBase")
		CollectionService:AddTag(template_node16_button_19_13, "btn")
		CollectionService:AddTag(template_node16_button_19_13, "gold")
		CollectionService:AddTag(template_node16_button_19_13, "action")
		local corner_template_node16_button_19_13 = Runtime.managed(Instance.new("UICorner"))
		corner_template_node16_button_19_13.CornerRadius = UDim.new(0, 0)
		corner_template_node16_button_19_13.Parent = template_node16_button_19_13
		template_node16_button_19_13.Parent = node16
		table.insert(responsiveBindings, {
			parent = node16,
			target = template_node16_button_19_13,
			update = function(parentSize)
				template_node16_button_19_13.Size = UDim2.new(128 / parentSize.X, 0, 42 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = template_node16_button_19_13,
			target = corner_template_node16_button_19_13,
			update = function(parentSize)
				corner_template_node16_button_19_13.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = node16,
			target = template_node16_button_19_13,
			update = function(parentSize)
				template_node16_button_19_13.Position = UDim2.new(1 - 8 / parentSize.X, 0, 8 / parentSize.Y, 0)
			end,
		})
		if refreshResponsive then refreshResponsive() end
		return node16
	end

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return StarMiner