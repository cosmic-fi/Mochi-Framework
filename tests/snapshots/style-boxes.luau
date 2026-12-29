local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Boxes = {}

function Boxes.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Boxes"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "BoxesStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "BoxesStyleLink"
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
	Runtime.addStyleRule(styleSheet, ".card", 30, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".one", 40, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".two", 50, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".four", 60, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".template-card", 70, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".column > .template-card", 80, {
		["BackgroundColor3"] = Color3.fromHex("778899"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".column > #__MochiFlow_node5 > #__MochiMargin_node8 > .template-card", 80, {
		["BackgroundColor3"] = Color3.fromHex("778899"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".row > .row-card", 90, {
		["BackgroundColor3"] = Color3.fromHex("112233"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".row > #__MochiFlow_node1 > #__MochiMargin_node2 > .row-card", 90, {
		["BackgroundColor3"] = Color3.fromHex("112233"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".column > .column-card", 100, {
		["BackgroundColor3"] = Color3.fromHex("445566"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".column > #__MochiFlow_node5 > #__MochiMargin_node6 > .column-card", 100, {
		["BackgroundColor3"] = Color3.fromHex("445566"),
		["BackgroundTransparency"] = 0,
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "frame_1"
	CollectionService:AddTag(node1, "LumlBase")
	CollectionService:AddTag(node1, "row")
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

	local margin_node2 = Runtime.managed(Instance.new("Frame"))
	margin_node2.Name = "__MochiMargin_node2"
	margin_node2.BackgroundTransparency = 1
	margin_node2.BorderSizePixel = 0
	margin_node2.Size = UDim2.new(0, 0, 0, 0)
	margin_node2.Parent = flow_node1
	local node2 = Runtime.managed(Instance.new("Frame"))
	node2.Name = "rowCard"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "card")
	CollectionService:AddTag(node2, "row-card")
	margin_node2.LayoutOrder = 1
	local padding_node2 = Runtime.managed(Instance.new("UIPadding"))
	padding_node2.PaddingTop = UDim.new(0, 0)
	padding_node2.PaddingRight = UDim.new(0, 0)
	padding_node2.PaddingBottom = UDim.new(0, 0)
	padding_node2.PaddingLeft = UDim.new(0, 0)
	padding_node2.Parent = node2
	node2.Parent = margin_node2
	node2.Position = UDim2.new(0, 0, 0, 0)
	node2.Size = UDim2.new(1, 0, 1, 0)
	table.insert(responsiveBindings, {
		parent = margin_node2,
		target = node2,
		update = function(parentSize)
			node2.Position = UDim2.new(5 / parentSize.X, 0, 1 / parentSize.Y, 0)
			node2.Size = UDim2.new(1 - 7 / parentSize.X, 0, 1 - 4 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = margin_node2,
		update = function(parentSize)
			margin_node2.Size = UDim2.new(47 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node2,
		target = padding_node2,
		update = function(parentSize)
			padding_node2.PaddingTop = UDim.new(1 / parentSize.Y, 0)
			padding_node2.PaddingRight = UDim.new(2 / parentSize.X, 0)
			padding_node2.PaddingBottom = UDim.new(3 / parentSize.Y, 0)
			padding_node2.PaddingLeft = UDim.new(5 / parentSize.X, 0)
		end,
	})

	local margin_node3 = Runtime.managed(Instance.new("Frame"))
	margin_node3.Name = "__MochiMargin_node3"
	margin_node3.BackgroundTransparency = 1
	margin_node3.BorderSizePixel = 0
	margin_node3.Size = UDim2.new(0, 0, 0, 0)
	margin_node3.Parent = flow_node1
	local node3 = Runtime.managed(Instance.new("Frame"))
	node3.Name = "frame_3"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "one")
	margin_node3.LayoutOrder = 2
	local padding_node3 = Runtime.managed(Instance.new("UIPadding"))
	padding_node3.PaddingTop = UDim.new(0, 0)
	padding_node3.PaddingRight = UDim.new(0, 0)
	padding_node3.PaddingBottom = UDim.new(0, 0)
	padding_node3.PaddingLeft = UDim.new(0, 0)
	padding_node3.Parent = node3
	node3.Parent = margin_node3
	node3.Position = UDim2.new(0, 0, 0, 0)
	node3.Size = UDim2.new(1, 0, 1, 0)
	table.insert(responsiveBindings, {
		parent = margin_node3,
		target = node3,
		update = function(parentSize)
			node3.Position = UDim2.new(6 / parentSize.X, 0, 6 / parentSize.Y, 0)
			node3.Size = UDim2.new(1 - 12 / parentSize.X, 0, 1 - 12 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = margin_node3,
		update = function(parentSize)
			margin_node3.Size = UDim2.new(22 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node3,
		target = padding_node3,
		update = function(parentSize)
			padding_node3.PaddingTop = UDim.new(7 / parentSize.Y, 0)
			padding_node3.PaddingRight = UDim.new(7 / parentSize.X, 0)
			padding_node3.PaddingBottom = UDim.new(7 / parentSize.Y, 0)
			padding_node3.PaddingLeft = UDim.new(7 / parentSize.X, 0)
		end,
	})

	local margin_node4 = Runtime.managed(Instance.new("Frame"))
	margin_node4.Name = "__MochiMargin_node4"
	margin_node4.BackgroundTransparency = 1
	margin_node4.BorderSizePixel = 0
	margin_node4.Size = UDim2.new(0, 0, 0, 0)
	margin_node4.Parent = flow_node1
	local node4 = Runtime.managed(Instance.new("Frame"))
	node4.Name = "frame_4"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "two")
	margin_node4.LayoutOrder = 3
	local padding_node4 = Runtime.managed(Instance.new("UIPadding"))
	padding_node4.PaddingTop = UDim.new(0, 0)
	padding_node4.PaddingRight = UDim.new(0, 0)
	padding_node4.PaddingBottom = UDim.new(0, 0)
	padding_node4.PaddingLeft = UDim.new(0, 0)
	padding_node4.Parent = node4
	node4.Parent = margin_node4
	node4.Position = UDim2.new(0, 0, 0, 0)
	node4.Size = UDim2.new(1, 0, 1, 0)
	table.insert(responsiveBindings, {
		parent = margin_node4,
		target = node4,
		update = function(parentSize)
			node4.Position = UDim2.new(2 / parentSize.X, 0, 1 / parentSize.Y, 0)
			node4.Size = UDim2.new(1 - 4 / parentSize.X, 0, 1 - 2 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = margin_node4,
		update = function(parentSize)
			margin_node4.Size = UDim2.new(14 / parentSize.X, 0, 12 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node4,
		target = padding_node4,
		update = function(parentSize)
			padding_node4.PaddingTop = UDim.new(3 / parentSize.Y, 0)
			padding_node4.PaddingRight = UDim.new(4 / parentSize.X, 0)
			padding_node4.PaddingBottom = UDim.new(3 / parentSize.Y, 0)
			padding_node4.PaddingLeft = UDim.new(4 / parentSize.X, 0)
		end,
	})

	local node5 = Runtime.managed(Instance.new("Frame"))
	node5.Name = "frame_5"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "column")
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
	layout_node5.Padding = UDim.new(0, 0)
	layout_node5.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node5.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node5.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node5.Parent = flow_node5
	node5.Parent = screen
	table.insert(responsiveBindings, {
		parent = screen,
		target = node5,
		update = function(parentSize)
			node5.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local margin_node6 = Runtime.managed(Instance.new("Frame"))
	margin_node6.Name = "__MochiMargin_node6"
	margin_node6.BackgroundTransparency = 1
	margin_node6.BorderSizePixel = 0
	margin_node6.Size = UDim2.new(0, 0, 0, 0)
	margin_node6.Parent = flow_node5
	local node6 = Runtime.managed(Instance.new("Frame"))
	node6.Name = "columnCard"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "card")
	CollectionService:AddTag(node6, "column-card")
	margin_node6.LayoutOrder = 1
	local padding_node6 = Runtime.managed(Instance.new("UIPadding"))
	padding_node6.PaddingTop = UDim.new(0, 0)
	padding_node6.PaddingRight = UDim.new(0, 0)
	padding_node6.PaddingBottom = UDim.new(0, 0)
	padding_node6.PaddingLeft = UDim.new(0, 0)
	padding_node6.Parent = node6
	node6.Parent = margin_node6
	node6.Position = UDim2.new(0, 0, 0, 0)
	node6.Size = UDim2.new(1, 0, 1, 0)
	table.insert(responsiveBindings, {
		parent = margin_node6,
		target = node6,
		update = function(parentSize)
			node6.Position = UDim2.new(5 / parentSize.X, 0, 1 / parentSize.Y, 0)
			node6.Size = UDim2.new(1 - 7 / parentSize.X, 0, 1 - 4 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node5,
		target = margin_node6,
		update = function(parentSize)
			margin_node6.Size = UDim2.new(47 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node6,
		target = padding_node6,
		update = function(parentSize)
			padding_node6.PaddingTop = UDim.new(1 / parentSize.Y, 0)
			padding_node6.PaddingRight = UDim.new(2 / parentSize.X, 0)
			padding_node6.PaddingBottom = UDim.new(3 / parentSize.Y, 0)
			padding_node6.PaddingLeft = UDim.new(5 / parentSize.X, 0)
		end,
	})

	local margin_node7 = Runtime.managed(Instance.new("Frame"))
	margin_node7.Name = "__MochiMargin_node7"
	margin_node7.BackgroundTransparency = 1
	margin_node7.BorderSizePixel = 0
	margin_node7.Size = UDim2.new(0, 0, 0, 0)
	margin_node7.Parent = flow_node5
	local node7 = Runtime.managed(Instance.new("Frame"))
	node7.Name = "frame_7"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "four")
	margin_node7.LayoutOrder = 2
	local padding_node7 = Runtime.managed(Instance.new("UIPadding"))
	padding_node7.PaddingTop = UDim.new(0, 0)
	padding_node7.PaddingRight = UDim.new(0, 0)
	padding_node7.PaddingBottom = UDim.new(0, 0)
	padding_node7.PaddingLeft = UDim.new(0, 0)
	padding_node7.Parent = node7
	node7.Parent = margin_node7
	node7.Position = UDim2.new(0, 0, 0, 0)
	node7.Size = UDim2.new(1, 0, 1, 0)
	table.insert(responsiveBindings, {
		parent = margin_node7,
		target = node7,
		update = function(parentSize)
			node7.Position = UDim2.new(4 / parentSize.X, 0, 1 / parentSize.Y, 0)
			node7.Size = UDim2.new(1 - 6 / parentSize.X, 0, 1 - 4 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node5,
		target = margin_node7,
		update = function(parentSize)
			margin_node7.Size = UDim2.new(16 / parentSize.X, 0, 14 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node7,
		target = padding_node7,
		update = function(parentSize)
			padding_node7.PaddingTop = UDim.new(5 / parentSize.Y, 0)
			padding_node7.PaddingRight = UDim.new(6 / parentSize.X, 0)
			padding_node7.PaddingBottom = UDim.new(7 / parentSize.Y, 0)
			padding_node7.PaddingLeft = UDim.new(8 / parentSize.X, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["rowCard"] = node2,
		["columnCard"] = node6,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)
	handle.templates["Card"] = function(templateParent, data)
		templateParent = templateParent or flow_node5
		for _, child in if templateParent then templateParent:GetChildren() else {} do
			if string.sub(child.Name, 1, 12) == "__MochiFlow_" then templateParent = child break end
		end
		local margin_node8 = Runtime.managed(Instance.new("Frame"))
		margin_node8.Name = "__MochiMargin_node8"
		margin_node8.BackgroundTransparency = 1
		margin_node8.BorderSizePixel = 0
		margin_node8.Size = UDim2.new(0, 0, 0, 0)
		margin_node8.Parent = templateParent
		local node8 = Runtime.managed(Instance.new("Frame"))
		node8.Name = "frame_node8"
		CollectionService:AddTag(node8, "LumlBase")
		CollectionService:AddTag(node8, "template-card")
		margin_node8.LayoutOrder = 3
		local padding_node8 = Runtime.managed(Instance.new("UIPadding"))
		padding_node8.PaddingTop = UDim.new(0, 0)
		padding_node8.PaddingRight = UDim.new(0, 0)
		padding_node8.PaddingBottom = UDim.new(0, 0)
		padding_node8.PaddingLeft = UDim.new(0, 0)
		padding_node8.Parent = node8
		node8.Parent = margin_node8
		node8.Position = UDim2.new(0, 0, 0, 0)
		node8.Size = UDim2.new(1, 0, 1, 0)
		table.insert(responsiveBindings, {
			parent = margin_node8,
			target = node8,
			update = function(parentSize)
				node8.Position = UDim2.new(2 / parentSize.X, 0, 1 / parentSize.Y, 0)
				node8.Size = UDim2.new(1 - 4 / parentSize.X, 0, 1 - 2 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = margin_node8,
			target = margin_node8,
			update = function(parentSize)
				margin_node8.Size = UDim2.new(16 / parentSize.X, 0, 10 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = node8,
			target = padding_node8,
			update = function(parentSize)
				padding_node8.PaddingTop = UDim.new(3 / parentSize.Y, 0)
				padding_node8.PaddingRight = UDim.new(3 / parentSize.X, 0)
				padding_node8.PaddingBottom = UDim.new(3 / parentSize.Y, 0)
				padding_node8.PaddingLeft = UDim.new(3 / parentSize.X, 0)
			end,
		})
		if refreshResponsive then refreshResponsive() end
		return node8
	end

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return Boxes