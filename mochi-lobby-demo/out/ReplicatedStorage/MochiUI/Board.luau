local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Board = {}

function Board.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Board"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.Enabled = false

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "BoardStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "BoardStyleLink"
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
	Runtime.addStyleRule(styleSheet, ".app", 10, {
		["BackgroundColor3"] = Color3.fromHex("5cc8ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".topbar", 20, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".brand", 30, {
		["Size"] = UDim2.new(0.7, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".brand-kicker", 40, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".page-title", 50, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".local-badge", 60, {
		["BackgroundColor3"] = Color3.fromHex("ffc629"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".local-badge::UIStroke", 60, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".local-badge::UICorner", 60, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".local-badge-text", 70, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".page-copy", 80, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".component-scroll", 90, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".component-grid", 100, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".component-card", 110, {
		["BackgroundColor3"] = Color3.fromHex("f4f7ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".component-card::UIStroke", 110, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".component-card::UICorner", 110, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".card-title", 120, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".card-body", 130, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".sample-row", 140, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".sample-button", 150, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".sample-button::UIStroke", 150, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".sample-button::UICorner", 150, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".button-primary", 160, {
		["BackgroundColor3"] = Color3.fromHex("f47798"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".button-blue", 170, {
		["BackgroundColor3"] = Color3.fromHex("2f8cff"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".button-gold", 180, {
		["BackgroundColor3"] = Color3.fromHex("ffc629"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".button-red", 190, {
		["BackgroundColor3"] = Color3.fromHex("ff4d5e"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".button-locked", 200, {
		["BackgroundColor3"] = Color3.fromHex("9aa3b8"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".progress-bar", 220, {
		["BackgroundColor3"] = Color3.fromHex("2b3150"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".progress-bar::UIStroke", 220, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".progress-bar::UICorner", 220, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".progress-fill", 230, {
		["Size"] = UDim2.new(0, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".progress-fill::UICorner", 230, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".progress-health", 240, {
		["BackgroundColor3"] = Color3.fromHex("ff4d5e"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.75, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".progress-level", 250, {
		["BackgroundColor3"] = Color3.fromHex("2f8cff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.4, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".progress-quest", 260, {
		["BackgroundColor3"] = Color3.fromHex("f47798"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.7, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".progress-label", 270, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".hud-footer", 280, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".coin-pill", 290, {
		["BackgroundColor3"] = Color3.fromHex("2b3150"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".coin-pill::UIStroke", 290, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".coin-pill::UICorner", 290, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".coin-icon", 300, {
		["BackgroundColor3"] = Color3.fromHex("ffc629"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".coin-icon::UIStroke", 300, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".coin-icon::UICorner", 300, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".coin-icon-label", 310, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".coin-value", 320, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".compact-button", 330, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".compact-button::UIStroke", 330, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".compact-button::UICorner", 330, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".inventory-grid", 350, {
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".inventory-slot", 360, {
		["BackgroundColor3"] = Color3.fromHex("dbe3f7"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".inventory-slot::UIStroke", 360, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".inventory-slot::UICorner", 360, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".inventory-slot-selected", 370, {
		["BackgroundColor3"] = Color3.fromHex("ffc629"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".pet-art", 400, {
		["BackgroundColor3"] = Color3.fromHex("b9a4ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".pet-art::UIStroke", 400, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".pet-art::UICorner", 400, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".pet-art-kicker", 410, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".pet-art-title", 420, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".shop-description", 430, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".code-input", 450, {
		["BackgroundColor3"] = Color3.fromHex("ffffff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".code-input::UIStroke", 450, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".code-input::UICorner", 450, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".setting-row", 460, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".setting-label", 470, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".setting-toggle", 480, {
		["BackgroundColor3"] = Color3.fromHex("9aa3b8"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".setting-toggle::UIStroke", 480, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".setting-toggle::UICorner", 480, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".setting-toggle-on", 490, {
		["BackgroundColor3"] = Color3.fromHex("f47798"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".tab-button", 510, {
		["BackgroundColor3"] = Color3.fromHex("9aa3b8"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".tab-button::UIStroke", 510, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".tab-button::UICorner", 510, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".tab-selected", 520, {
		["BackgroundColor3"] = Color3.fromHex("f47798"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".tab-pane", 530, {
		["BackgroundColor3"] = Color3.fromHex("dbe3f7"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".tab-pane::UIStroke", 530, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".tab-pane::UICorner", 530, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".tab-pane-copy", 540, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".leaderboard-row", 560, {
		["BackgroundColor3"] = Color3.fromHex("dbe3f7"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".leaderboard-row::UIStroke", 560, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".leaderboard-row::UICorner", 560, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".leaderboard-first", 570, {
		["BackgroundColor3"] = Color3.fromHex("ffc629"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".leaderboard-you", 580, {
		["BackgroundColor3"] = Color3.fromHex("f9dce4"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".leaderboard-name", 590, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".leaderboard-score", 600, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".quest-heading", 610, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".quest-badge", 620, {
		["BackgroundColor3"] = Color3.fromHex("ff4d5e"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".quest-badge::UIStroke", 620, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".quest-badge::UICorner", 620, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".quest-badge-text", 630, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".quest-description", 650, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".slider-heading", 670, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".volume-value", 680, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".volume-controls", 690, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".volume-step", 700, {
		["BackgroundColor3"] = Color3.fromHex("ffc629"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".volume-step::UIStroke", 700, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".volume-step::UICorner", 700, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".volume-track", 710, {
		["BackgroundColor3"] = Color3.fromHex("dbe3f7"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".volume-track::UIStroke", 710, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".volume-track::UICorner", 710, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".volume-fill", 720, {
		["BackgroundColor3"] = Color3.fromHex("f47798"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.6, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".volume-fill::UICorner", 720, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".volume-handle", 730, {
		["BackgroundColor3"] = Color3.fromHex("f47798"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".volume-handle::UIStroke", 730, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".volume-handle::UICorner", 730, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".slider-hint", 740, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".hotbar-row", 760, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".hotbar-slot", 770, {
		["BackgroundColor3"] = Color3.fromHex("dbe3f7"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".hotbar-slot::UIStroke", 770, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".hotbar-slot::UICorner", 770, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".hotbar-selected", 780, {
		["BackgroundColor3"] = Color3.fromHex("ffc629"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".status", 790, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".toast", 800, {
		["BackgroundColor3"] = Color3.fromHex("2b3150"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".toast::UIStroke", 800, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, ".toast::UICorner", 800, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".toast-text", 810, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".dialog-overlay", 820, {
		["BackgroundColor3"] = Color3.fromHex("161b2e"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".dialog-panel", 830, {
		["BackgroundColor3"] = Color3.fromHex("f4f7ff"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.88, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".dialog-panel::UIStroke", 830, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 4,
	})
	Runtime.addStyleRule(styleSheet, ".dialog-panel::UICorner", 830, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".dialog-title", 840, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".dialog-copy", 850, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".dialog-actions", 860, {
		["Size"] = UDim2.new(1, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".quest-heading >> .card-title", 870, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".dialog-actions >> .compact-button", 880, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, "TextButton.sample-button:Hover", 890, {
		["BackgroundColor3"] = Color3.fromHex("ffffff"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, "TextButton.sample-button:Hover::UIStroke", 890, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, "TextButton.compact-button:Hover", 900, {
		["BackgroundColor3"] = Color3.fromHex("ffffff"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, "TextButton.compact-button:Hover::UIStroke", 900, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, "TextButton.tab-button:Hover", 910, {
		["BackgroundColor3"] = Color3.fromHex("ffffff"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, "TextButton.tab-button:Hover::UIStroke", 910, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, "TextButton.hotbar-slot:Hover", 920, {
		["BackgroundColor3"] = Color3.fromHex("ffffff"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, "TextButton.hotbar-slot:Hover::UIStroke", 920, {
		["Color"] = Color3.fromHex("161b2e"),
		["Transparency"] = 0,
		["Thickness"] = 3,
	})
	Runtime.addStyleRule(styleSheet, "TextButton.inventory-slot:Hover", 930, {
		["BackgroundColor3"] = Color3.fromHex("f47798"),
		["BackgroundTransparency"] = 0,
	})

	local node1 = Runtime.managed(Instance.new("SurfaceGui"))
	node1.Name = "worldSurface"
	node1.Parent = workspace:WaitForChild("MochiShowcase"):WaitForChild("SurfaceBoard")
	node1.AlwaysOnTop = true
	node1.MaxDistance = 180
	node1.PixelsPerStud = 48
	node1.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	local worldStyleLink_node1 = Runtime.managed(Instance.new("StyleLink"))
	worldStyleLink_node1.StyleSheet = styleSheet
	worldStyleLink_node1.Parent = node1

	local node2 = Runtime.managed(Instance.new("Frame"))
	node2.Name = "frame_2"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "world-content")
	CollectionService:AddTag(node2, "surface-content")
	node2.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node2,
		update = function(parentSize)
			node2.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node3 = Runtime.managed(Instance.new("TextLabel"))
	node3.Name = "text_3"
	node3.Text = "MOCHI UI ATLAS / SURFACE GUI"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "world-kicker")
	node3.Parent = node2
	table.insert(responsiveBindings, {
		parent = node2,
		target = node3,
		update = function(parentSize)
			node3.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("TextLabel"))
	node4.Name = "text_4"
	node4.Text = "A real UI, on a real surface."
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "surface-title")
	node4.Parent = node2
	table.insert(responsiveBindings, {
		parent = node2,
		target = node4,
		update = function(parentSize)
			node4.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node5 = Runtime.managed(Instance.new("TextLabel"))
	node5.Name = "text_5"
	node5.Text = "Generated from board.luml and attached to a managed Workspace part."
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "surface-copy")
	node5.Parent = node2
	table.insert(responsiveBindings, {
		parent = node2,
		target = node5,
		update = function(parentSize)
			node5.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["worldSurface"] = node1,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return Board