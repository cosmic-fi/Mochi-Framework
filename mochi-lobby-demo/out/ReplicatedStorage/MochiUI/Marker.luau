local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Marker = {}

function Marker.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Marker"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "MarkerStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "MarkerStyleLink"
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
	Runtime.addStyleRule(styleSheet, "#frame_2", 330, {
		["Position"] = UDim2.new(0.02, 0, 0.02, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_7", 330, {
		["Position"] = UDim2.new(0.05, 0, 0.1, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_3", 320, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_4", 320, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_7", 320, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})

	local node1 = Runtime.managed(Instance.new("BillboardGui"))
	node1.Name = "sign"
	node1.Adornee = workspace:WaitForChild("AnchorPart")
	node1.Parent = workspace:WaitForChild("AnchorPart")
	local worldStyleLink_node1 = Runtime.managed(Instance.new("StyleLink"))
	worldStyleLink_node1.StyleSheet = styleSheet
	worldStyleLink_node1.Parent = node1

	local node2 = Runtime.managed(Instance.new("Frame"))
	node2.Name = "frame_2"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "bubble")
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
	layout_node2.Padding = UDim.new(0.02, 0)
	layout_node2.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node2.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node2.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node2.Parent = flow_node2
	local corner_node2 = Runtime.managed(Instance.new("UICorner"))
	corner_node2.CornerRadius = UDim.new(0, 0)
	corner_node2.Parent = node2
	node2.Parent = node1
	table.insert(responsiveBindings, {
		parent = node2,
		target = corner_node2,
		update = function(parentSize)
			corner_node2.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node3 = Runtime.managed(Instance.new("TextLabel"))
	node3.Name = "text_3"
	node3.TextScaled = true
	node3.Text = "🐲 Pet Shop"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "shopName")
	CollectionService:AddTag(node3, "outline")
	node3.LayoutOrder = 1
	node3.Parent = flow_node2

	local node4 = Runtime.managed(Instance.new("TextLabel"))
	node4.Name = "text_4"
	node4.TextScaled = true
	node4.Text = "New pets today!"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "shopInfo")
	node4.LayoutOrder = 2
	node4.Parent = flow_node2

	local node5 = Runtime.managed(Instance.new("Frame"))
	node5.Name = "frame_5"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "lip")
	CollectionService:AddTag(node5, "openLip")
	node5.LayoutOrder = 3
	local corner_node5 = Runtime.managed(Instance.new("UICorner"))
	corner_node5.CornerRadius = UDim.new(0, 0)
	corner_node5.Parent = node5
	node5.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = node5,
		target = corner_node5,
		update = function(parentSize)
			corner_node5.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node6 = Runtime.managed(Instance.new("TextButton"))
	node6.Name = "open"
	node6.Text = ""
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "face")
	CollectionService:AddTag(node6, "gold")
	local corner_node6 = Runtime.managed(Instance.new("UICorner"))
	corner_node6.CornerRadius = UDim.new(0, 0)
	corner_node6.Parent = node6
	node6.Parent = node5
	table.insert(responsiveBindings, {
		parent = node6,
		target = corner_node6,
		update = function(parentSize)
			corner_node6.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node7 = Runtime.managed(Instance.new("TextLabel"))
	node7.Name = "text_7"
	node7.TextScaled = true
	node7.Text = "Open"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "cap")
	CollectionService:AddTag(node7, "outline")
	node7.Parent = node6

	local handle = Runtime.createHandle(screen, {
		["sign"] = node1,
		["open"] = node6,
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

return Marker