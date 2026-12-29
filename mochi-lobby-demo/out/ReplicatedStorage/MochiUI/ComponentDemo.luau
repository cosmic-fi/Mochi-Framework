local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local ComponentDemo = {}

function ComponentDemo.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "ComponentDemo"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "ComponentDemoStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "ComponentDemoStyleLink"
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
	Runtime.addStyleRule(styleSheet, ".badge", 40, {
		["BackgroundColor3"] = Color3.fromHex("ff5470"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".badge::UICorner", 40, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-card", 50, {
		["BackgroundColor3"] = Color3.fromHex("ffffff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-card::UICorner", 50, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-card::UIStroke", 50, {
		["Color"] = Color3.fromHex("ff9fcd"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-icon", 60, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-title", 70, {
		["BackgroundColor3"] = Color3.new(0, 0, 0),
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-buy", 80, {
		["BackgroundColor3"] = Color3.fromHex("35c795"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-buy::UICorner", 80, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-buy:Hover", 90, {
		["BackgroundColor3"] = Color3.fromHex("4fdcae"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, "#bow", 110, {
		["Position"] = UDim2.new(0.5, 0, 0.5, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_2", 110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_3", 110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#bow_buy", 110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#crown", 110, {
		["Position"] = UDim2.new(0.5, 0, 0.5, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_6", 110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_7", 110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_8", 110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#crown_buy", 110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#gift", 110, {
		["Position"] = UDim2.new(0.5, 0, 0.5, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_11", 110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_12", 110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#gift_buy", 110, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_2", 100, {
		["TextColor3"] = Color3.fromHex("222222"),
		["TextTransparency"] = 0,
		["TextSize"] = 48,
	})
	Runtime.addStyleRule(styleSheet, "#text_3", 100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#bow_buy", 100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_6", 100, {
		["TextColor3"] = Color3.fromHex("222222"),
		["TextTransparency"] = 0,
		["TextSize"] = 48,
	})
	Runtime.addStyleRule(styleSheet, "#text_7", 100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_8", 100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#crown_buy", 100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_11", 100, {
		["TextColor3"] = Color3.fromHex("222222"),
		["TextTransparency"] = 0,
		["TextSize"] = 48,
	})
	Runtime.addStyleRule(styleSheet, "#text_12", 100, {
		["TextColor3"] = Color3.fromHex("7a3b69"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#gift_buy", 100, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "bow"
	CollectionService:AddTag(node1, "LumlBase")
	CollectionService:AddTag(node1, "ShopCard-card")
	CollectionService:AddTag(node1, "first")
	local corner_node1 = Runtime.managed(Instance.new("UICorner"))
	corner_node1.CornerRadius = UDim.new(0, 0)
	corner_node1.Parent = node1
	node1.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node1,
		update = function(parentSize)
			node1.Size = UDim2.new(150 / parentSize.X, 0, 200 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = corner_node1,
		update = function(parentSize)
			corner_node1.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node1,
		update = function(parentSize)
			node1.Position = UDim2.new(0.5 + -245 / parentSize.X, 0, 0.5 + -100 / parentSize.Y, 0)
		end,
	})

	local node2 = Runtime.managed(Instance.new("TextLabel"))
	node2.Name = "text_2"
	node2.Text = "🎀"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "ShopCard-icon")
	node2.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node2,
		update = function(parentSize)
			node2.Size = UDim2.new(150 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node2,
		update = function(parentSize)
			node2.Position = UDim2.new(0, 0, 14 / parentSize.Y, 0)
		end,
	})

	local node3 = Runtime.managed(Instance.new("TextLabel"))
	node3.Name = "text_3"
	node3.Text = "Bow"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "ShopCard-title")
	node3.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node3,
		update = function(parentSize)
			node3.Size = UDim2.new(150 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node3,
		update = function(parentSize)
			node3.Position = UDim2.new(0, 0, 90 / parentSize.Y, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("TextButton"))
	node4.Name = "bow_buy"
	node4.Text = "250 coins"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "ShopCard-buy")
	local corner_node4 = Runtime.managed(Instance.new("UICorner"))
	corner_node4.CornerRadius = UDim.new(0, 0)
	corner_node4.Parent = node4
	node4.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node4,
		update = function(parentSize)
			node4.Size = UDim2.new(120 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node4,
		target = corner_node4,
		update = function(parentSize)
			corner_node4.CornerRadius = UDim.new(0, 20)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node4,
		update = function(parentSize)
			node4.Position = UDim2.new(15 / parentSize.X, 0, 148 / parentSize.Y, 0)
		end,
	})

	local node5 = Runtime.managed(Instance.new("Frame"))
	node5.Name = "crown"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "ShopCard-card")
	CollectionService:AddTag(node5, "second")
	local corner_node5 = Runtime.managed(Instance.new("UICorner"))
	corner_node5.CornerRadius = UDim.new(0, 0)
	corner_node5.Parent = node5
	node5.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node5,
		update = function(parentSize)
			node5.Size = UDim2.new(150 / parentSize.X, 0, 200 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node5,
		target = corner_node5,
		update = function(parentSize)
			corner_node5.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node5,
		update = function(parentSize)
			node5.Position = UDim2.new(0.5 + -75 / parentSize.X, 0, 0.5 + -100 / parentSize.Y, 0)
		end,
	})

	local node6 = Runtime.managed(Instance.new("TextLabel"))
	node6.Name = "text_6"
	node6.Text = "👑"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "ShopCard-icon")
	node6.Parent = node5
	table.insert(responsiveBindings, {
		parent = node5,
		target = node6,
		update = function(parentSize)
			node6.Size = UDim2.new(150 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node5,
		target = node6,
		update = function(parentSize)
			node6.Position = UDim2.new(0, 0, 14 / parentSize.Y, 0)
		end,
	})

	local node7 = Runtime.managed(Instance.new("TextLabel"))
	node7.Name = "text_7"
	node7.Text = "Crown"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "ShopCard-title")
	node7.Parent = node5
	table.insert(responsiveBindings, {
		parent = node5,
		target = node7,
		update = function(parentSize)
			node7.Size = UDim2.new(150 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node5,
		target = node7,
		update = function(parentSize)
			node7.Position = UDim2.new(0, 0, 90 / parentSize.Y, 0)
		end,
	})

	local node8 = Runtime.managed(Instance.new("TextLabel"))
	node8.Name = "text_8"
	node8.Text = "NEW"
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "badge")
	local corner_node8 = Runtime.managed(Instance.new("UICorner"))
	corner_node8.CornerRadius = UDim.new(0, 0)
	corner_node8.Parent = node8
	node8.Parent = node5
	table.insert(responsiveBindings, {
		parent = node5,
		target = node8,
		update = function(parentSize)
			node8.Size = UDim2.new(50 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node8,
		target = corner_node8,
		update = function(parentSize)
			corner_node8.CornerRadius = UDim.new(0, 11)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node5,
		target = node8,
		update = function(parentSize)
			node8.Position = UDim2.new(92 / parentSize.X, 0, 8 / parentSize.Y, 0)
		end,
	})

	local node9 = Runtime.managed(Instance.new("TextButton"))
	node9.Name = "crown_buy"
	node9.Text = "900 coins"
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "ShopCard-buy")
	local corner_node9 = Runtime.managed(Instance.new("UICorner"))
	corner_node9.CornerRadius = UDim.new(0, 0)
	corner_node9.Parent = node9
	node9.Parent = node5
	table.insert(responsiveBindings, {
		parent = node5,
		target = node9,
		update = function(parentSize)
			node9.Size = UDim2.new(120 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node9,
		target = corner_node9,
		update = function(parentSize)
			corner_node9.CornerRadius = UDim.new(0, 20)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node5,
		target = node9,
		update = function(parentSize)
			node9.Position = UDim2.new(15 / parentSize.X, 0, 148 / parentSize.Y, 0)
		end,
	})

	local node10 = Runtime.managed(Instance.new("Frame"))
	node10.Name = "gift"
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "ShopCard-card")
	CollectionService:AddTag(node10, "third")
	local corner_node10 = Runtime.managed(Instance.new("UICorner"))
	corner_node10.CornerRadius = UDim.new(0, 0)
	corner_node10.Parent = node10
	node10.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node10,
		update = function(parentSize)
			node10.Size = UDim2.new(150 / parentSize.X, 0, 200 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node10,
		target = corner_node10,
		update = function(parentSize)
			corner_node10.CornerRadius = UDim.new(0, 18)
		end,
	})
	table.insert(responsiveBindings, {
		parent = screen,
		target = node10,
		update = function(parentSize)
			node10.Position = UDim2.new(0.5 + 95 / parentSize.X, 0, 0.5 + -100 / parentSize.Y, 0)
		end,
	})

	local node11 = Runtime.managed(Instance.new("TextLabel"))
	node11.Name = "text_11"
	node11.Text = "🎁"
	CollectionService:AddTag(node11, "LumlBase")
	CollectionService:AddTag(node11, "ShopCard-icon")
	node11.Parent = node10
	table.insert(responsiveBindings, {
		parent = node10,
		target = node11,
		update = function(parentSize)
			node11.Size = UDim2.new(150 / parentSize.X, 0, 70 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node10,
		target = node11,
		update = function(parentSize)
			node11.Position = UDim2.new(0, 0, 14 / parentSize.Y, 0)
		end,
	})

	local node12 = Runtime.managed(Instance.new("TextLabel"))
	node12.Name = "text_12"
	node12.Text = "Gift"
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "ShopCard-title")
	node12.Parent = node10
	table.insert(responsiveBindings, {
		parent = node10,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(150 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node10,
		target = node12,
		update = function(parentSize)
			node12.Position = UDim2.new(0, 0, 90 / parentSize.Y, 0)
		end,
	})

	local node13 = Runtime.managed(Instance.new("TextButton"))
	node13.Name = "gift_buy"
	node13.Text = "0 coins"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "ShopCard-buy")
	local corner_node13 = Runtime.managed(Instance.new("UICorner"))
	corner_node13.CornerRadius = UDim.new(0, 0)
	corner_node13.Parent = node13
	node13.Parent = node10
	table.insert(responsiveBindings, {
		parent = node10,
		target = node13,
		update = function(parentSize)
			node13.Size = UDim2.new(120 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node13,
		target = corner_node13,
		update = function(parentSize)
			corner_node13.CornerRadius = UDim.new(0, 20)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node10,
		target = node13,
		update = function(parentSize)
			node13.Position = UDim2.new(15 / parentSize.X, 0, 148 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["bow"] = node1,
		["bow_buy"] = node4,
		["crown"] = node5,
		["crown_buy"] = node9,
		["gift"] = node10,
		["gift_buy"] = node13,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	Runtime.animate(screen, "badge", { { at = 0, values = { background = Color3.fromHex("ff5470") } }, { at = 1, values = { background = Color3.fromHex("ffb020") } } }, { duration = 0.5, style = Enum.EasingStyle.Linear, direction = Enum.EasingDirection.InOut, count = -1, alternate = true })
	Runtime.animate(screen, "ShopCard-icon", { { at = 0, values = { rotate = -8 } }, { at = 1, values = { rotate = 8 } } }, { duration = 0.7, style = Enum.EasingStyle.Sine, direction = Enum.EasingDirection.InOut, count = -1, alternate = true })
	Runtime.animate(screen, "ShopCard-buy", { { at = 0, values = { scale = 1 } }, { at = 1, values = { scale = 1.08 } } }, { duration = 0.6, style = Enum.EasingStyle.Sine, direction = Enum.EasingDirection.InOut, count = -1, alternate = true })
	return handle
end

return ComponentDemo