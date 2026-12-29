local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Welcome = {}

function Welcome.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Welcome"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "WelcomeStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "WelcomeStyleLink"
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
	Runtime.addStyleRule(styleSheet, "#text_4", 320, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_5", 320, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 26,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_6", 320, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 26,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_7", 320, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})

	local node1 = Runtime.managed(Instance.new("SurfaceGui"))
	node1.Name = "board"
	node1.Parent = workspace:WaitForChild("Boards"):WaitForChild("WelcomeWall")
	local worldStyleLink_node1 = Runtime.managed(Instance.new("StyleLink"))
	worldStyleLink_node1.StyleSheet = styleSheet
	worldStyleLink_node1.Parent = node1

	local node2 = Runtime.managed(Instance.new("Frame"))
	node2.Name = "frame_2"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "back")
	CollectionService:AddTag(node2, "welcome")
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

	local node3 = Runtime.managed(Instance.new("ImageLabel"))
	node3.Name = "image_3"
	node3.Image = "rbxassetid://135944955461285"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "banner")
	node3.LayoutOrder = 1
	local corner_node3 = Runtime.managed(Instance.new("UICorner"))
	corner_node3.CornerRadius = UDim.new(0, 0)
	corner_node3.Parent = node3
	node3.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node3,
		update = function(parentSize)
			node3.Size = UDim2.new(120 / parentSize.X, 0, 120 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node3,
		target = corner_node3,
		update = function(parentSize)
			corner_node3.CornerRadius = UDim.new(0, 15)
		end,
	})

	local node4 = Runtime.managed(Instance.new("TextLabel"))
	node4.Name = "text_4"
	node4.TextScaled = true
	node4.Text = "Welcome to Mochi Framework!"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "welcomeTitle")
	CollectionService:AddTag(node4, "outline")
	node4.LayoutOrder = 2
	node4.Parent = flow_node2

	local node5 = Runtime.managed(Instance.new("TextLabel"))
	node5.Name = "text_5"
	node5.TextWrapped = true
	node5.TextScaled = false
	node5.Text = "Mochi is a file-driven UI framework for Roblox that brings a familiar HTML and CSS-inspired workflow to interface development. Create beautiful menus, dynamic HUDs, and complete game interfaces using an intuitive approach that feels natural to web developers while keeping everything simple and easy to work with."
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "intro")
	CollectionService:AddTag(node5, "welcomeIntro")
	node5.LayoutOrder = 3
	node5.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node5,
		update = function(parentSize)
			node5.Size = UDim2.new(0.9, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node6 = Runtime.managed(Instance.new("TextLabel"))
	node6.Name = "text_6"
	node6.TextWrapped = true
	node6.TextScaled = false
	node6.Text = "Designed with simplicity and responsiveness in mind, Mochi takes care of adapting your interfaces to different screen sizes. No need to wrestle with UIScale, manually convert size units, or spend time handling device-specific layouts. Just focus on building your UI, and let Mochi handle the rest."
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "intro")
	CollectionService:AddTag(node6, "welcomeIntro")
	node6.LayoutOrder = 4
	node6.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node6,
		update = function(parentSize)
			node6.Size = UDim2.new(0.9, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node7 = Runtime.managed(Instance.new("TextLabel"))
	node7.Name = "text_7"
	node7.TextScaled = true
	node7.Text = "by cosmic-fi  •  MIT license  •  v0.1.3"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "credit")
	node7.LayoutOrder = 5
	node7.Parent = flow_node2

	local handle = Runtime.createHandle(screen, {
		["board"] = node1,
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

return Welcome