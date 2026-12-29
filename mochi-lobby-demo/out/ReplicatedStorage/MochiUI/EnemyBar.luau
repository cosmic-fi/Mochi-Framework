local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local EnemyBar = {}

function EnemyBar.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "EnemyBar"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "EnemyBarStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "EnemyBarStyleLink"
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
	Runtime.addStyleRule(styleSheet, ".holder", 10, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".enemyName", 20, {
		["Size"] = UDim2.new(1, 0, 0.46, 0),
	})
	Runtime.addStyleRule(styleSheet, ".track", 30, {
		["BackgroundColor3"] = Color3.fromHex("2b3150"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.94, 0, 0.42, 0),
	})
	Runtime.addStyleRule(styleSheet, ".track::UIStroke", 30, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".track::UICorner", 30, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ghost", 40, {
		["BackgroundColor3"] = Color3.fromHex("ffffff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ghost::UICorner", 40, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".health", 50, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".health::UIGradient", 50, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.580392, 0.619608)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.580392, 0.619608)), ColorSequenceKeypoint.new(0.41, Color3.new(1, 0.301961, 0.368627)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.301961, 0.368627))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.4, 0), NumberSequenceKeypoint.new(0.41, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".health::UICorner", 50, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".amount", 60, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, "#enemyName", 80, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_4", 80, {
		["Position"] = UDim2.new(0.03, 0, 0.52, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#ghost", 80, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#fill", 80, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#amount", 80, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#enemyName", 70, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#amount", 70, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})

	local node1 = Runtime.managed(Instance.new("BillboardGui"))
	node1.Name = "bar"
	node1.Adornee = workspace:WaitForChild("Terrain")
	node1.Parent = workspace:WaitForChild("Terrain")
	local worldStyleLink_node1 = Runtime.managed(Instance.new("StyleLink"))
	worldStyleLink_node1.StyleSheet = styleSheet
	worldStyleLink_node1.Parent = node1

	local node2 = Runtime.managed(Instance.new("Frame"))
	node2.Name = "frame_2"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "holder")
	node2.Parent = node1

	local node3 = Runtime.managed(Instance.new("TextLabel"))
	node3.Name = "enemyName"
	node3.TextScaled = true
	node3.Text = "Enemy"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "enemyName")
	CollectionService:AddTag(node3, "outline")
	node3.Parent = node2

	local node4 = Runtime.managed(Instance.new("Frame"))
	node4.Name = "frame_4"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "track")
	local corner_node4 = Runtime.managed(Instance.new("UICorner"))
	corner_node4.CornerRadius = UDim.new(0, 0)
	corner_node4.Parent = node4
	node4.Parent = node2
	table.insert(responsiveBindings, {
		parent = node4,
		target = corner_node4,
		update = function(parentSize)
			corner_node4.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node5 = Runtime.managed(Instance.new("Frame"))
	node5.Name = "ghost"
	node5.ZIndex = 1
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "ghost")
	local corner_node5 = Runtime.managed(Instance.new("UICorner"))
	corner_node5.CornerRadius = UDim.new(0, 0)
	corner_node5.Parent = node5
	node5.Parent = node4
	table.insert(responsiveBindings, {
		parent = node5,
		target = corner_node5,
		update = function(parentSize)
			corner_node5.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node6 = Runtime.managed(Instance.new("Frame"))
	node6.Name = "fill"
	node6.ZIndex = 2
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "health")
	local corner_node6 = Runtime.managed(Instance.new("UICorner"))
	corner_node6.CornerRadius = UDim.new(0, 0)
	corner_node6.Parent = node6
	node6.Parent = node4
	table.insert(responsiveBindings, {
		parent = node6,
		target = corner_node6,
		update = function(parentSize)
			corner_node6.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node7 = Runtime.managed(Instance.new("TextLabel"))
	node7.Name = "amount"
	node7.TextScaled = true
	node7.ZIndex = 3
	node7.Text = "100 / 100"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "amount")
	CollectionService:AddTag(node7, "outline")
	node7.Parent = node4

	local handle = Runtime.createHandle(screen, {
		["bar"] = node1,
		["enemyName"] = node3,
		["ghost"] = node5,
		["fill"] = node6,
		["amount"] = node7,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return EnemyBar