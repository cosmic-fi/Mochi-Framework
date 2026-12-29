local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local GameHud = {}

function GameHud.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "GameHud"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.ResetOnSpawn = false

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "GameHudStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "GameHudStyleLink"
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
	Runtime.addStyleRule(styleSheet, ".gold", 30, {
		["BackgroundColor3"] = Color3.fromHex("f5a800"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".red", 40, {
		["BackgroundColor3"] = Color3.fromHex("e83a4b"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".green", 50, {
		["BackgroundColor3"] = Color3.fromHex("22b83a"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".side", 60, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".pill", 70, {
		["BackgroundColor3"] = Color3.fromHex("2b3150"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".pill::UICorner", 70, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".bar", 80, {
		["BackgroundColor3"] = Color3.fromHex("2b3150"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".bar::UICorner", 80, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".fill", 90, {
		["BackgroundColor3"] = Color3.fromHex("e83a4b"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".fill::UICorner", 90, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".bartext", 100, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".overlay", 110, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".panel", 120, {
		["BackgroundColor3"] = Color3.fromHex("3b4470"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".panel::UICorner", 120, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".title", 130, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".close", 140, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".items", 150, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".card", 160, {
		["BackgroundColor3"] = Color3.fromHex("f4f7ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".card::UICorner", 160, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".name", 170, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".price", 180, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".buy", 190, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".gold:Hover", 200, {
		["BackgroundColor3"] = Color3.fromHex("ffc629"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".red:Hover", 210, {
		["BackgroundColor3"] = Color3.fromHex("ff5c6b"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".green:Hover", 220, {
		["BackgroundColor3"] = Color3.fromHex("3ddc54"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, "#coins", 230, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, "#coinPill", 250, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(1, 0),
	})
	Runtime.addStyleRule(styleSheet, "#openShop", 250, {
		["Position"] = UDim2.new(0, 0, 0.45, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#healthBar", 250, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 1),
	})
	Runtime.addStyleRule(styleSheet, "#healthFill", 250, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#healthText", 250, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#shop", 250, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_9", 250, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#closeShop", 250, {
		["Position"] = UDim2.new(1, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(1, 0),
	})
	Runtime.addStyleRule(styleSheet, "#items", 250, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node12_text_16_11", 250, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node12_text_17_11", 250, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#button_template_node12_button_18_11", 250, {
		["Position"] = UDim2.new(0, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 1),
	})
	Runtime.addStyleRule(styleSheet, "#coins", 240, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#openShop", 240, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#healthText", 240, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_9", 240, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 30,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#closeShop", 240, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node12_text_16_11", 240, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node12_text_17_11", 240, {
		["TextColor3"] = Color3.fromHex("b77900"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})
	Runtime.addStyleRule(styleSheet, "#button_template_node12_button_18_11", 240, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.BuilderSans),
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "coinPill"
	CollectionService:AddTag(node1, "LumlBase")
	CollectionService:AddTag(node1, "pill")
	local corner_node1 = Runtime.managed(Instance.new("UICorner"))
	corner_node1.CornerRadius = UDim.new(0, 0)
	corner_node1.Parent = node1
	node1.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node1,
		update = function(parentSize)
			node1.Size = UDim2.new(180 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = corner_node1,
		update = function(parentSize)
			corner_node1.CornerRadius = UDim.new(24 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node1,
		update = function(parentSize)
			node1.Position = UDim2.new(1 - 16 / parentSize.X, 0, 16 / parentSize.Y, 0)
		end,
	})

	local node2 = Runtime.managed(Instance.new("TextLabel"))
	node2.Name = "coins"
	node2.Text = "$ 12,450"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "label")
	node2.Parent = node1

	local node3 = Runtime.managed(Instance.new("TextButton"))
	node3.Name = "openShop"
	node3.Text = "SHOP"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "btn")
	CollectionService:AddTag(node3, "gold")
	CollectionService:AddTag(node3, "side")
	local corner_node3 = Runtime.managed(Instance.new("UICorner"))
	corner_node3.CornerRadius = UDim.new(0, 0)
	corner_node3.Parent = node3
	node3.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node3,
		update = function(parentSize)
			node3.Size = UDim2.new(96 / parentSize.X, 0, 72 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node3,
		target = corner_node3,
		update = function(parentSize)
			corner_node3.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node3,
		update = function(parentSize)
			node3.Position = UDim2.new(16 / parentSize.X, 0, 0.45, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("Frame"))
	node4.Name = "healthBar"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "bar")
	local corner_node4 = Runtime.managed(Instance.new("UICorner"))
	corner_node4.CornerRadius = UDim.new(0, 0)
	corner_node4.Parent = node4
	node4.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node4,
		update = function(parentSize)
			node4.Size = UDim2.new(280 / parentSize.X, 0, 36 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node4,
		target = corner_node4,
		update = function(parentSize)
			corner_node4.CornerRadius = UDim.new(18 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node4,
		update = function(parentSize)
			node4.Position = UDim2.new(16 / parentSize.X, 0, 1 - 16 / parentSize.Y, 0)
		end,
	})

	local node5 = Runtime.managed(Instance.new("Frame"))
	node5.Name = "healthFill"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "fill")
	local corner_node5 = Runtime.managed(Instance.new("UICorner"))
	corner_node5.CornerRadius = UDim.new(0, 0)
	corner_node5.Parent = node5
	node5.Parent = node4
	table.insert(responsiveBindings, {
		parent = node5,
		target = corner_node5,
		update = function(parentSize)
			corner_node5.CornerRadius = UDim.new(18 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node6 = Runtime.managed(Instance.new("TextLabel"))
	node6.Name = "healthText"
	node6.Text = "100 / 100"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "label")
	CollectionService:AddTag(node6, "bartext")
	node6.Parent = node4

	local node7 = Runtime.managed(Instance.new("Frame"))
	node7.Name = "shop"
	node7.Visible = false
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "overlay")
	local flow_node7 = Runtime.managed(Instance.new("Frame"))
	flow_node7.Name = "__MochiFlow_node7"
	flow_node7.BackgroundTransparency = 1
	flow_node7.BorderSizePixel = 0
	flow_node7.Position = UDim2.new(0, 0, 0, 0)
	flow_node7.Size = UDim2.new(1, 0, 1, 0)
	flow_node7.Parent = node7
	local layout_node7 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node7.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node7.FillDirection = Enum.FillDirection.Horizontal
	layout_node7.Wraps = false
	layout_node7.Padding = UDim.new(0, 0)
	layout_node7.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node7.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node7.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node7.Parent = flow_node7
	node7.Parent = screen

	local node8 = Runtime.managed(Instance.new("Frame"))
	node8.Name = "frame_8"
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "panel")
	node8.LayoutOrder = 1
	local corner_node8 = Runtime.managed(Instance.new("UICorner"))
	corner_node8.CornerRadius = UDim.new(0, 0)
	corner_node8.Parent = node8
	node8.Parent = flow_node7
	table.insert(responsiveBindings, {
		parent = flow_node7,
		target = node8,
		update = function(parentSize)
			node8.Size = UDim2.new(500 / parentSize.X, 0, 320 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node8,
		target = corner_node8,
		update = function(parentSize)
			corner_node8.CornerRadius = UDim.new(18 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node9 = Runtime.managed(Instance.new("TextLabel"))
	node9.Name = "text_9"
	node9.Text = "PET SHOP"
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "label")
	CollectionService:AddTag(node9, "title")
	node9.Parent = node8
	table.insert(responsiveBindings, {
		parent = node8,
		target = node9,
		update = function(parentSize)
			node9.Size = UDim2.new(220 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node8,
		target = node9,
		update = function(parentSize)
			node9.Position = UDim2.new(20 / parentSize.X, 0, 12 / parentSize.Y, 0)
		end,
	})

	local node10 = Runtime.managed(Instance.new("TextButton"))
	node10.Name = "closeShop"
	node10.Text = "X"
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "btn")
	CollectionService:AddTag(node10, "red")
	CollectionService:AddTag(node10, "close")
	local corner_node10 = Runtime.managed(Instance.new("UICorner"))
	corner_node10.CornerRadius = UDim.new(0, 0)
	corner_node10.Parent = node10
	node10.Parent = node8
	table.insert(responsiveBindings, {
		parent = node8,
		target = node10,
		update = function(parentSize)
			node10.Size = UDim2.new(44 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node10,
		target = corner_node10,
		update = function(parentSize)
			corner_node10.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node8,
		target = node10,
		update = function(parentSize)
			node10.Position = UDim2.new(1 - 12 / parentSize.X, 0, 12 / parentSize.Y, 0)
		end,
	})

	local node11 = Runtime.managed(Instance.new("Frame"))
	node11.Name = "items"
	CollectionService:AddTag(node11, "LumlBase")
	CollectionService:AddTag(node11, "items")
	local flow_node11 = Runtime.managed(Instance.new("Frame"))
	flow_node11.Name = "__MochiFlow_node11"
	flow_node11.BackgroundTransparency = 1
	flow_node11.BorderSizePixel = 0
	flow_node11.Position = UDim2.new(0, 0, 0, 0)
	flow_node11.Size = UDim2.new(1, 0, 1, 0)
	flow_node11.Parent = node11
	local layout_node11 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node11.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node11.FillDirection = Enum.FillDirection.Horizontal
	layout_node11.Wraps = false
	layout_node11.Padding = UDim.new(0, 0)
	layout_node11.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node11.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node11.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node11.Parent = flow_node11
	node11.Parent = node8
	table.insert(responsiveBindings, {
		parent = node8,
		target = node11,
		update = function(parentSize)
			node11.Size = UDim2.new(468 / parentSize.X, 0, 232 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node11,
		target = layout_node11,
		update = function(parentSize)
			layout_node11.Padding = UDim.new(12 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node8,
		target = node11,
		update = function(parentSize)
			node11.Position = UDim2.new(16 / parentSize.X, 0, 72 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["coinPill"] = node1,
		["coins"] = node2,
		["openShop"] = node3,
		["healthBar"] = node4,
		["healthFill"] = node5,
		["healthText"] = node6,
		["shop"] = node7,
		["closeShop"] = node10,
		["items"] = node11,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)
	handle.templates["Item"] = function(templateParent, data)
		local node12 = Runtime.managed(Instance.new("Frame"))
		node12.Name = "frame_node12"
		CollectionService:AddTag(node12, "LumlBase")
		CollectionService:AddTag(node12, "card")
		node12.LayoutOrder = 1
		local corner_node12 = Runtime.managed(Instance.new("UICorner"))
		corner_node12.CornerRadius = UDim.new(0, 0)
		corner_node12.Parent = node12
		node12.Parent = flow_node11
		table.insert(responsiveBindings, {
			parent = flow_node11,
			target = node12,
			update = function(parentSize)
				node12.Size = UDim2.new(148 / parentSize.X, 0, 232 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = node12,
			target = corner_node12,
			update = function(parentSize)
				corner_node12.CornerRadius = UDim.new(14 / math.min(parentSize.X, parentSize.Y), 0)
			end,
		})
		local template_node12_text_16_11 = Runtime.managed(Instance.new("TextLabel"))
		template_node12_text_16_11.Name = "text_template_node12_text_16_11"
		template_node12_text_16_11.Text = tostring(data["title"])
		CollectionService:AddTag(template_node12_text_16_11, "LumlBase")
		CollectionService:AddTag(template_node12_text_16_11, "label")
		CollectionService:AddTag(template_node12_text_16_11, "name")
		template_node12_text_16_11.Parent = node12
		table.insert(responsiveBindings, {
			parent = node12,
			target = template_node12_text_16_11,
			update = function(parentSize)
				template_node12_text_16_11.Size = UDim2.new(1, 0, 40 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = node12,
			target = template_node12_text_16_11,
			update = function(parentSize)
				template_node12_text_16_11.Position = UDim2.new(0, 0, 30 / parentSize.Y, 0)
			end,
		})
		local template_node12_text_17_11 = Runtime.managed(Instance.new("TextLabel"))
		template_node12_text_17_11.Name = "text_template_node12_text_17_11"
		template_node12_text_17_11.Text = tostring(data["price"])
		CollectionService:AddTag(template_node12_text_17_11, "LumlBase")
		CollectionService:AddTag(template_node12_text_17_11, "label")
		CollectionService:AddTag(template_node12_text_17_11, "price")
		template_node12_text_17_11.Parent = node12
		table.insert(responsiveBindings, {
			parent = node12,
			target = template_node12_text_17_11,
			update = function(parentSize)
				template_node12_text_17_11.Size = UDim2.new(1, 0, 32 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = node12,
			target = template_node12_text_17_11,
			update = function(parentSize)
				template_node12_text_17_11.Position = UDim2.new(0, 0, 100 / parentSize.Y, 0)
			end,
		})
		local template_node12_button_18_11 = Runtime.managed(Instance.new("TextButton"))
		template_node12_button_18_11.Name = "button_template_node12_button_18_11"
		template_node12_button_18_11.Text = "BUY"
		CollectionService:AddTag(template_node12_button_18_11, "LumlBase")
		CollectionService:AddTag(template_node12_button_18_11, "btn")
		CollectionService:AddTag(template_node12_button_18_11, "green")
		CollectionService:AddTag(template_node12_button_18_11, "buy")
		local corner_template_node12_button_18_11 = Runtime.managed(Instance.new("UICorner"))
		corner_template_node12_button_18_11.CornerRadius = UDim.new(0, 0)
		corner_template_node12_button_18_11.Parent = template_node12_button_18_11
		template_node12_button_18_11.Parent = node12
		table.insert(responsiveBindings, {
			parent = node12,
			target = template_node12_button_18_11,
			update = function(parentSize)
				template_node12_button_18_11.Size = UDim2.new(124 / parentSize.X, 0, 52 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = template_node12_button_18_11,
			target = corner_template_node12_button_18_11,
			update = function(parentSize)
				corner_template_node12_button_18_11.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = node12,
			target = template_node12_button_18_11,
			update = function(parentSize)
				template_node12_button_18_11.Position = UDim2.new(12 / parentSize.X, 0, 1 - 12 / parentSize.Y, 0)
			end,
		})
		if refreshResponsive then refreshResponsive() end
		return node12
	end

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return GameHud