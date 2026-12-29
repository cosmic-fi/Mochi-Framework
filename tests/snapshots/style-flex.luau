local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Flex = {}

function Flex.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Flex"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "FlexStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "FlexStyleLink"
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
	Runtime.addStyleRule(styleSheet, ".item", 30, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".hidden", 70, {
		["Visible"] = false,
	})
	Runtime.addStyleRule(styleSheet, ".stage > .item", 110, {
		["BackgroundColor3"] = Color3.fromHex("112233"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".stage > #__MochiFlow_node1 > .item", 110, {
		["BackgroundColor3"] = Color3.fromHex("112233"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".stage > #__MochiFlow_node1 > #__MochiMargin_node3 > .item", 110, {
		["BackgroundColor3"] = Color3.fromHex("112233"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, "#overlay", 130, {
		["Position"] = UDim2.new(1, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(1, 1),
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "stage"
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
	table.insert(responsiveBindings, {
		parent = screen,
		target = node1,
		update = function(parentSize)
			node1.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node2 = Runtime.managed(Instance.new("Frame"))
	node2.Name = "second"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "item")
	CollectionService:AddTag(node2, "second")
	local flexItem_node2 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node2.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node2.GrowRatio = 1
	flexItem_node2.ShrinkRatio = 2
	flexItem_node2.Parent = node2
	node2.LayoutOrder = 2
	node2.Size = UDim2.new(0, 0, 0, 0)
	node2.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node2,
		update = function(parentSize)
			node2.Size = UDim2.new(12 / parentSize.X, 0, 20 / parentSize.Y, 0)
		end,
	})

	local margin_node3 = Runtime.managed(Instance.new("Frame"))
	margin_node3.Name = "__MochiMargin_node3"
	margin_node3.BackgroundTransparency = 1
	margin_node3.BorderSizePixel = 0
	margin_node3.Size = UDim2.new(0.25, 0, 0, 0)
	margin_node3.Parent = flow_node1
	local node3 = Runtime.managed(Instance.new("Frame"))
	node3.Name = "first"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "item")
	CollectionService:AddTag(node3, "first")
	local sizeConstraint_margin_node3 = Runtime.managed(Instance.new("UISizeConstraint"))
	sizeConstraint_margin_node3.MinSize = Vector2.new(14, 10)
	sizeConstraint_margin_node3.MaxSize = Vector2.new(64, 26)
	sizeConstraint_margin_node3.Parent = margin_node3
	local flexItem_margin_node3 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_margin_node3.FlexMode = Enum.UIFlexMode.Custom
	flexItem_margin_node3.GrowRatio = 1
	flexItem_margin_node3.ShrinkRatio = 2
	flexItem_margin_node3.ItemLineAlignment = Enum.ItemLineAlignment.Center
	flexItem_margin_node3.Parent = margin_node3
	margin_node3.LayoutOrder = 1
	node3.Parent = margin_node3
	node3.Position = UDim2.new(0, 0, 0, 0)
	node3.Size = UDim2.new(1, 0, 1, 0)
	table.insert(responsiveBindings, {
		parent = margin_node3,
		target = node3,
		update = function(parentSize)
			node3.Position = UDim2.new(2 / parentSize.X, 0, 1 / parentSize.Y, 0)
			node3.Size = UDim2.new(1 - 4 / parentSize.X, 0, 1 - 2 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = margin_node3,
		update = function(parentSize)
			margin_node3.Size = UDim2.new(0.25 + 4 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("Frame"))
	node4.Name = "hidden"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "hidden")
	node4.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node4,
		update = function(parentSize)
			node4.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node5 = Runtime.managed(Instance.new("Frame"))
	node5.Name = "overlay"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "overlay")
	node5.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node5,
		update = function(parentSize)
			node5.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node6 = Runtime.managed(Instance.new("Frame"))
	node6.Name = "third"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "item")
	CollectionService:AddTag(node6, "third")
	local flexItem_node6 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node6.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node6.GrowRatio = 1
	flexItem_node6.ShrinkRatio = 2
	flexItem_node6.Parent = node6
	node6.LayoutOrder = 3
	node6.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node6,
		update = function(parentSize)
			node6.Size = UDim2.new(40 / parentSize.X, 0, 20 / parentSize.Y, 0)
		end,
	})

	local node7 = Runtime.managed(Instance.new("Frame"))
	node7.Name = "column"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "column")
	local flow_node7 = Runtime.managed(Instance.new("Frame"))
	flow_node7.Name = "__MochiFlow_node7"
	flow_node7.BackgroundTransparency = 1
	flow_node7.BorderSizePixel = 0
	flow_node7.Position = UDim2.new(0, 0, 0, 0)
	flow_node7.Size = UDim2.new(1, 0, 1, 0)
	flow_node7.Parent = node7
	local layout_node7 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node7.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node7.FillDirection = Enum.FillDirection.Vertical
	layout_node7.Wraps = false
	layout_node7.Padding = UDim.new(0, 0)
	layout_node7.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node7.HorizontalAlignment = Enum.HorizontalAlignment.Right
	layout_node7.ItemLineAlignment = Enum.ItemLineAlignment.End
	layout_node7.Parent = flow_node7
	node7.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node7,
		update = function(parentSize)
			node7.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node7,
		target = layout_node7,
		update = function(parentSize)
			layout_node7.Padding = UDim.new(8 / parentSize.Y, 0)
		end,
	})

	local node8 = Runtime.managed(Instance.new("Frame"))
	node8.Name = "columnItem"
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "column-item")
	local flexItem_node8 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node8.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node8.GrowRatio = 0
	flexItem_node8.ShrinkRatio = 0
	flexItem_node8.ItemLineAlignment = Enum.ItemLineAlignment.End
	flexItem_node8.Parent = node8
	node8.LayoutOrder = 1
	node8.Size = UDim2.new(0, 0, 0, 0)
	node8.Parent = flow_node7
	table.insert(responsiveBindings, {
		parent = flow_node7,
		target = node8,
		update = function(parentSize)
			node8.Size = UDim2.new(100 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})

	local node9 = Runtime.managed(Instance.new("Frame"))
	node9.Name = "between"
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "between")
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
	node9.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node9,
		update = function(parentSize)
			node9.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node10 = Runtime.managed(Instance.new("Frame"))
	node10.Name = "betweenItem"
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "between-item")
	node10.LayoutOrder = 1
	node10.Parent = flow_node9
	table.insert(responsiveBindings, {
		parent = flow_node9,
		target = node10,
		update = function(parentSize)
			node10.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["stage"] = node1,
		["second"] = node2,
		["first"] = node3,
		["hidden"] = node4,
		["overlay"] = node5,
		["third"] = node6,
		["column"] = node7,
		["columnItem"] = node8,
		["between"] = node9,
		["betweenItem"] = node10,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return Flex