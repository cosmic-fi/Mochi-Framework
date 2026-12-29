local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Position = {}

function Position.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Position"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "PositionStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "PositionStyleLink"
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
	Runtime.addStyleRule(styleSheet, "ScreenGui", 10, {
		["Enabled"] = false,
	})
	Runtime.addStyleRule(styleSheet, ".stage", 20, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".box", 70, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".box::UIStroke", 70, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".box::UICorner", 70, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#left", 100, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#right", 100, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(1, 1),
	})
	Runtime.addStyleRule(styleSheet, "#edge", 100, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(1, 1),
	})
	Runtime.addStyleRule(styleSheet, "#origin", 100, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "frame_1"
	CollectionService:AddTag(node1, "LumlBase")
	CollectionService:AddTag(node1, "stage")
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
	layout_node1.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node1.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node1.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node1.Parent = flow_node1
	node1.Parent = screen

	local node2 = Runtime.managed(Instance.new("Frame"))
	node2.Name = "left"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "left")
	node2.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node2,
		update = function(parentSize)
			node2.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node2,
		update = function(parentSize)
			node2.Position = UDim2.new(10 / parentSize.X, 0, 20 / parentSize.Y, 0)
		end,
	})

	local node3 = Runtime.managed(Instance.new("Frame"))
	node3.Name = "right"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "right")
	node3.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node3,
		update = function(parentSize)
			node3.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node3,
		update = function(parentSize)
			node3.Position = UDim2.new(1 - 10 / parentSize.X, 0, 1 - 20 / parentSize.Y, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("Frame"))
	node4.Name = "edge"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "edge")
	node4.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node4,
		update = function(parentSize)
			node4.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node4,
		update = function(parentSize)
			node4.Position = UDim2.new(1 - 5 / parentSize.X, 0, 1 - 6 / parentSize.Y, 0)
		end,
	})

	local node5 = Runtime.managed(Instance.new("Frame"))
	node5.Name = "origin"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "origin")
	node5.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node5,
		update = function(parentSize)
			node5.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node6 = Runtime.managed(Instance.new("Frame"))
	node6.Name = "box"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "box")
	node6.LayoutOrder = 1
	local padding_node6 = Runtime.managed(Instance.new("UIPadding"))
	padding_node6.PaddingTop = UDim.new(0, 0)
	padding_node6.PaddingRight = UDim.new(0, 0)
	padding_node6.PaddingBottom = UDim.new(0, 0)
	padding_node6.PaddingLeft = UDim.new(0, 0)
	padding_node6.Parent = node6
	local corner_node6 = Runtime.managed(Instance.new("UICorner"))
	corner_node6.CornerRadius = UDim.new(0, 0)
	corner_node6.Parent = node6
	node6.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node6,
		update = function(parentSize)
			node6.Size = UDim2.new(120 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node6,
		target = padding_node6,
		update = function(parentSize)
			padding_node6.PaddingTop = UDim.new(8 / parentSize.Y, 0)
			padding_node6.PaddingRight = UDim.new(8 / parentSize.X, 0)
			padding_node6.PaddingBottom = UDim.new(8 / parentSize.Y, 0)
			padding_node6.PaddingLeft = UDim.new(8 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node6,
		target = corner_node6,
		update = function(parentSize)
			corner_node6.CornerRadius = UDim.new(6 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["left"] = node2,
		["right"] = node3,
		["edge"] = node4,
		["origin"] = node5,
		["box"] = node6,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return Position