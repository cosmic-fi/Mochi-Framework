local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Layout = {}

function Layout.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Layout"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "LayoutStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "LayoutStyleLink"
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
	Runtime.addStyleRule(styleSheet, "#text_10", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_11", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
	})
	Runtime.addStyleRule(styleSheet, "#text_20", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_68", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "layoutDemo"
	CollectionService:AddTag(node1, "LumlBase")
	CollectionService:AddTag(node1, "app")
	local flow_node1 = Runtime.managed(Instance.new("Frame"))
	flow_node1.Name = "__MochiFlow_node1"
	flow_node1.BackgroundTransparency = 1
	flow_node1.BorderSizePixel = 0
	flow_node1.Position = UDim2.new(0, 0, 0, 0)
	flow_node1.Size = UDim2.new(1, 0, 1, 0)
	flow_node1.Parent = node1
	local layout_node1 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node1.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node1.FillDirection = Enum.FillDirection.Vertical
	layout_node1.Wraps = false
	layout_node1.Padding = UDim.new(0, 0)
	layout_node1.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node1.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node1.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node1.Parent = flow_node1
	local padding_node1 = Runtime.managed(Instance.new("UIPadding"))
	padding_node1.PaddingTop = UDim.new(0, 0)
	padding_node1.PaddingRight = UDim.new(0, 0)
	padding_node1.PaddingBottom = UDim.new(0, 0)
	padding_node1.PaddingLeft = UDim.new(0, 0)
	padding_node1.Parent = node1
	node1.Parent = screen
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = layout_node1,
		update = function(parentSize)
			layout_node1.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = padding_node1,
		update = function(parentSize)
			padding_node1.PaddingTop = UDim.new(16 / parentSize.Y, 0)
			padding_node1.PaddingRight = UDim.new(16 / parentSize.X, 0)
			padding_node1.PaddingBottom = UDim.new(16 / parentSize.Y, 0)
			padding_node1.PaddingLeft = UDim.new(16 / parentSize.X, 0)
		end,
	})

	local node2 = Runtime.managed(Instance.new("Frame"))
	node2.Name = "frame_2"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "masthead")
	node2.LayoutOrder = 1
	node2.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node2,
		update = function(parentSize)
			node2.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node3 = Runtime.managed(Instance.new("Frame"))
	node3.Name = "frame_3"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "brand")
	local flow_node3 = Runtime.managed(Instance.new("Frame"))
	flow_node3.Name = "__MochiFlow_node3"
	flow_node3.BackgroundTransparency = 1
	flow_node3.BorderSizePixel = 0
	flow_node3.Position = UDim2.new(0, 0, 0, 0)
	flow_node3.Size = UDim2.new(1, 0, 1, 0)
	flow_node3.Parent = node3
	local layout_node3 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node3.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node3.FillDirection = Enum.FillDirection.Vertical
	layout_node3.Wraps = false
	layout_node3.Padding = UDim.new(0, 0)
	layout_node3.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node3.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node3.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node3.Parent = flow_node3
	node3.Parent = node2
	table.insert(responsiveBindings, {
		parent = node2,
		target = node3,
		update = function(parentSize)
			node3.Size = UDim2.new(0.7, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node3,
		target = layout_node3,
		update = function(parentSize)
			layout_node3.Padding = UDim.new(2 / parentSize.Y, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("TextLabel"))
	node4.Name = "text_4"
	node4.Text = "MOCHI"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "brand-name")
	node4.LayoutOrder = 1
	node4.Parent = flow_node3
	table.insert(responsiveBindings, {
		parent = flow_node3,
		target = node4,
		update = function(parentSize)
			node4.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node5 = Runtime.managed(Instance.new("TextLabel"))
	node5.Name = "text_5"
	node5.Text = "/"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "brand-separator")
	node5.LayoutOrder = 2
	node5.Parent = flow_node3
	table.insert(responsiveBindings, {
		parent = flow_node3,
		target = node5,
		update = function(parentSize)
			node5.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node6 = Runtime.managed(Instance.new("TextLabel"))
	node6.Name = "text_6"
	node6.Text = "LAYOUT"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "brand-section")
	node6.LayoutOrder = 3
	node6.Parent = flow_node3
	table.insert(responsiveBindings, {
		parent = flow_node3,
		target = node6,
		update = function(parentSize)
			node6.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node7 = Runtime.managed(Instance.new("TextButton"))
	node7.Name = "backToGallery"
	node7.Selectable = true
	node7.Text = "ATLAS"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "hide-gallery")
	node7.Parent = node2
	table.insert(responsiveBindings, {
		parent = node2,
		target = node7,
		update = function(parentSize)
			node7.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node8 = Runtime.managed(Instance.new("Frame"))
	node8.Name = "frame_8"
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "intro")
	node8.LayoutOrder = 2
	node8.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node8,
		update = function(parentSize)
			node8.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node9 = Runtime.managed(Instance.new("TextLabel"))
	node9.Name = "text_9"
	node9.Text = "UI PATTERN / LAYOUT"
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "eyebrow")
	node9.Parent = node8
	table.insert(responsiveBindings, {
		parent = node8,
		target = node9,
		update = function(parentSize)
			node9.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node10 = Runtime.managed(Instance.new("TextLabel"))
	node10.Name = "text_10"
	node10.TextWrapped = true
	node10.Text = "Let Roblox arrange it."
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "page-title")
	node10.Parent = node8
	table.insert(responsiveBindings, {
		parent = node8,
		target = node10,
		update = function(parentSize)
			node10.Size = UDim2.new(1, 0, 28 / parentSize.Y, 0)
		end,
	})

	local node11 = Runtime.managed(Instance.new("TextLabel"))
	node11.Name = "text_11"
	node11.TextWrapped = true
	node11.Text = "Native layout objects keep rows, grids, and flexible space editable in Studio. Use Next to compare a responsive composition."
	CollectionService:AddTag(node11, "LumlBase")
	CollectionService:AddTag(node11, "page-copy")
	node11.Parent = node8
	table.insert(responsiveBindings, {
		parent = node8,
		target = node11,
		update = function(parentSize)
			node11.Size = UDim2.new(1, 0, 34 / parentSize.Y, 0)
		end,
	})

	local node12 = Runtime.managed(Instance.new("Frame"))
	node12.Name = "frame_12"
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "page-controls")
	node12.LayoutOrder = 3
	node12.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node13 = Runtime.managed(Instance.new("TextButton"))
	node13.Name = "layoutPrevious"
	node13.Selectable = true
	node13.Text = "PREV"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "page-button")
	node13.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node13,
		update = function(parentSize)
			node13.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node14 = Runtime.managed(Instance.new("TextLabel"))
	node14.Name = "layoutPageCounter"
	node14.Text = "01 / 02"
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "page-counter")
	node14.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node14,
		update = function(parentSize)
			node14.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node15 = Runtime.managed(Instance.new("TextButton"))
	node15.Name = "layoutNext"
	node15.Selectable = true
	node15.Text = "NEXT"
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "page-button")
	CollectionService:AddTag(node15, "page-next")
	node15.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node15,
		update = function(parentSize)
			node15.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node16 = Runtime.managed(Instance.new("Frame"))
	node16.Name = "frame_16"
	CollectionService:AddTag(node16, "LumlBase")
	CollectionService:AddTag(node16, "stage")
	node16.LayoutOrder = 4
	node16.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node16,
		update = function(parentSize)
			node16.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node17 = Runtime.managed(Instance.new("UIPageLayout"))
	node17.Name = "pages"
	node17.FillDirection = Enum.FillDirection.Horizontal
	node17.SortOrder = Enum.SortOrder.LayoutOrder
	node17.Parent = node16

	local node18 = Runtime.managed(Instance.new("ScrollingFrame"))
	node18.Name = "layoutPageOne"
	node18.ScrollingEnabled = true
	node18.ScrollBarThickness = 4
	node18.AutomaticCanvasSize = Enum.AutomaticSize.None
	node18.ScrollingDirection = Enum.ScrollingDirection.Y
	node18.LayoutOrder = 1
	CollectionService:AddTag(node18, "LumlBase")
	CollectionService:AddTag(node18, "page")
	node18.Parent = node16
	table.insert(responsiveBindings, {
		parent = node16,
		target = node18,
		update = function(parentSize)
			node18.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node19 = Runtime.managed(Instance.new("TextLabel"))
	node19.Name = "text_19"
	node19.Text = "01 / NATIVE LAYOUTS"
	CollectionService:AddTag(node19, "LumlBase")
	CollectionService:AddTag(node19, "page-kicker")
	node19.Parent = node18
	table.insert(responsiveBindings, {
		parent = node18,
		target = node19,
		update = function(parentSize)
			node19.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node20 = Runtime.managed(Instance.new("TextLabel"))
	node20.Name = "text_20"
	node20.TextWrapped = true
	node20.Text = "Rows, grids, and tables."
	CollectionService:AddTag(node20, "LumlBase")
	CollectionService:AddTag(node20, "page-title")
	node20.Parent = node18
	table.insert(responsiveBindings, {
		parent = node18,
		target = node20,
		update = function(parentSize)
			node20.Size = UDim2.new(1, 0, 28 / parentSize.Y, 0)
		end,
	})

	local node21 = Runtime.managed(Instance.new("Frame"))
	node21.Name = "frame_21"
	CollectionService:AddTag(node21, "LumlBase")
	CollectionService:AddTag(node21, "example-block")
	CollectionService:AddTag(node21, "grid-example")
	node21.Parent = node18
	table.insert(responsiveBindings, {
		parent = node18,
		target = node21,
		update = function(parentSize)
			node21.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node22 = Runtime.managed(Instance.new("TextLabel"))
	node22.Name = "text_22"
	node22.Text = "GRID / UNIFORM CELLS"
	CollectionService:AddTag(node22, "LumlBase")
	CollectionService:AddTag(node22, "sample-label")
	node22.Parent = node21
	table.insert(responsiveBindings, {
		parent = node21,
		target = node22,
		update = function(parentSize)
			node22.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node23 = Runtime.managed(Instance.new("Frame"))
	node23.Name = "gridHost"
	CollectionService:AddTag(node23, "LumlBase")
	CollectionService:AddTag(node23, "grid-host")
	node23.Parent = node21
	table.insert(responsiveBindings, {
		parent = node21,
		target = node23,
		update = function(parentSize)
			node23.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node24 = Runtime.managed(Instance.new("UIGridLayout"))
	node24.Name = "gridSample"
	node24.FillDirection = Enum.FillDirection.Horizontal
	node24.HorizontalAlignment = Enum.HorizontalAlignment.Left
	node24.VerticalAlignment = Enum.VerticalAlignment.Top
	node24.SortOrder = Enum.SortOrder.LayoutOrder
	node24.Parent = node23

	local node25 = Runtime.managed(Instance.new("Frame"))
	node25.Name = "frame_25"
	node25.LayoutOrder = 1
	CollectionService:AddTag(node25, "LumlBase")
	CollectionService:AddTag(node25, "grid-cell")
	node25.Parent = node23
	table.insert(responsiveBindings, {
		parent = node23,
		target = node25,
		update = function(parentSize)
			node25.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node26 = Runtime.managed(Instance.new("TextLabel"))
	node26.Name = "text_26"
	node26.Text = "FRAME"
	CollectionService:AddTag(node26, "LumlBase")
	CollectionService:AddTag(node26, "grid-cell-label")
	node26.Parent = node25
	table.insert(responsiveBindings, {
		parent = node25,
		target = node26,
		update = function(parentSize)
			node26.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node27 = Runtime.managed(Instance.new("Frame"))
	node27.Name = "frame_27"
	node27.LayoutOrder = 2
	CollectionService:AddTag(node27, "LumlBase")
	CollectionService:AddTag(node27, "grid-cell")
	node27.Parent = node23
	table.insert(responsiveBindings, {
		parent = node23,
		target = node27,
		update = function(parentSize)
			node27.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node28 = Runtime.managed(Instance.new("TextLabel"))
	node28.Name = "text_28"
	node28.Text = "TEXT"
	CollectionService:AddTag(node28, "LumlBase")
	CollectionService:AddTag(node28, "grid-cell-label")
	node28.Parent = node27
	table.insert(responsiveBindings, {
		parent = node27,
		target = node28,
		update = function(parentSize)
			node28.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node29 = Runtime.managed(Instance.new("Frame"))
	node29.Name = "frame_29"
	node29.LayoutOrder = 3
	CollectionService:AddTag(node29, "LumlBase")
	CollectionService:AddTag(node29, "grid-cell")
	node29.Parent = node23
	table.insert(responsiveBindings, {
		parent = node23,
		target = node29,
		update = function(parentSize)
			node29.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node30 = Runtime.managed(Instance.new("TextLabel"))
	node30.Name = "text_30"
	node30.Text = "BUTTON"
	CollectionService:AddTag(node30, "LumlBase")
	CollectionService:AddTag(node30, "grid-cell-label")
	node30.Parent = node29
	table.insert(responsiveBindings, {
		parent = node29,
		target = node30,
		update = function(parentSize)
			node30.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node31 = Runtime.managed(Instance.new("Frame"))
	node31.Name = "frame_31"
	node31.LayoutOrder = 4
	CollectionService:AddTag(node31, "LumlBase")
	CollectionService:AddTag(node31, "grid-cell")
	node31.Parent = node23
	table.insert(responsiveBindings, {
		parent = node23,
		target = node31,
		update = function(parentSize)
			node31.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node32 = Runtime.managed(Instance.new("TextLabel"))
	node32.Name = "text_32"
	node32.Text = "INPUT"
	CollectionService:AddTag(node32, "LumlBase")
	CollectionService:AddTag(node32, "grid-cell-label")
	node32.Parent = node31
	table.insert(responsiveBindings, {
		parent = node31,
		target = node32,
		update = function(parentSize)
			node32.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node33 = Runtime.managed(Instance.new("Frame"))
	node33.Name = "frame_33"
	CollectionService:AddTag(node33, "LumlBase")
	CollectionService:AddTag(node33, "example-block")
	CollectionService:AddTag(node33, "table-example")
	node33.Parent = node18
	table.insert(responsiveBindings, {
		parent = node18,
		target = node33,
		update = function(parentSize)
			node33.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node34 = Runtime.managed(Instance.new("TextLabel"))
	node34.Name = "text_34"
	node34.Text = "TABLE / ALIGNED CELLS"
	CollectionService:AddTag(node34, "LumlBase")
	CollectionService:AddTag(node34, "sample-label")
	node34.Parent = node33
	table.insert(responsiveBindings, {
		parent = node33,
		target = node34,
		update = function(parentSize)
			node34.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node35 = Runtime.managed(Instance.new("Frame"))
	node35.Name = "frame_35"
	CollectionService:AddTag(node35, "LumlBase")
	CollectionService:AddTag(node35, "table-host")
	node35.Parent = node33
	table.insert(responsiveBindings, {
		parent = node33,
		target = node35,
		update = function(parentSize)
			node35.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node36 = Runtime.managed(Instance.new("UITableLayout"))
	node36.Name = "tableSample"
	node36.FillDirection = Enum.FillDirection.Horizontal
	node36.SortOrder = Enum.SortOrder.LayoutOrder
	node36.Parent = node35

	local node37 = Runtime.managed(Instance.new("Frame"))
	node37.Name = "frame_37"
	node37.LayoutOrder = 1
	CollectionService:AddTag(node37, "LumlBase")
	CollectionService:AddTag(node37, "table-cell")
	CollectionService:AddTag(node37, "table-heading")
	node37.Parent = node35
	table.insert(responsiveBindings, {
		parent = node35,
		target = node37,
		update = function(parentSize)
			node37.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node38 = Runtime.managed(Instance.new("TextLabel"))
	node38.Name = "text_38"
	node38.Text = "NODE"
	CollectionService:AddTag(node38, "LumlBase")
	CollectionService:AddTag(node38, "table-copy")
	CollectionService:AddTag(node38, "table-heading-copy")
	node38.Parent = node37
	table.insert(responsiveBindings, {
		parent = node37,
		target = node38,
		update = function(parentSize)
			node38.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node39 = Runtime.managed(Instance.new("Frame"))
	node39.Name = "frame_39"
	node39.LayoutOrder = 2
	CollectionService:AddTag(node39, "LumlBase")
	CollectionService:AddTag(node39, "table-cell")
	CollectionService:AddTag(node39, "table-heading")
	node39.Parent = node35
	table.insert(responsiveBindings, {
		parent = node35,
		target = node39,
		update = function(parentSize)
			node39.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node40 = Runtime.managed(Instance.new("TextLabel"))
	node40.Name = "text_40"
	node40.Text = "CLASS"
	CollectionService:AddTag(node40, "LumlBase")
	CollectionService:AddTag(node40, "table-copy")
	CollectionService:AddTag(node40, "table-heading-copy")
	node40.Parent = node39
	table.insert(responsiveBindings, {
		parent = node39,
		target = node40,
		update = function(parentSize)
			node40.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node41 = Runtime.managed(Instance.new("Frame"))
	node41.Name = "frame_41"
	node41.LayoutOrder = 3
	CollectionService:AddTag(node41, "LumlBase")
	CollectionService:AddTag(node41, "table-cell")
	CollectionService:AddTag(node41, "table-heading")
	node41.Parent = node35
	table.insert(responsiveBindings, {
		parent = node35,
		target = node41,
		update = function(parentSize)
			node41.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node42 = Runtime.managed(Instance.new("TextLabel"))
	node42.Name = "text_42"
	node42.Text = "ROLE"
	CollectionService:AddTag(node42, "LumlBase")
	CollectionService:AddTag(node42, "table-copy")
	CollectionService:AddTag(node42, "table-heading-copy")
	node42.Parent = node41
	table.insert(responsiveBindings, {
		parent = node41,
		target = node42,
		update = function(parentSize)
			node42.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node43 = Runtime.managed(Instance.new("Frame"))
	node43.Name = "frame_43"
	node43.LayoutOrder = 4
	CollectionService:AddTag(node43, "LumlBase")
	CollectionService:AddTag(node43, "table-cell")
	node43.Parent = node35
	table.insert(responsiveBindings, {
		parent = node35,
		target = node43,
		update = function(parentSize)
			node43.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node44 = Runtime.managed(Instance.new("TextLabel"))
	node44.Name = "text_44"
	node44.Text = "button"
	CollectionService:AddTag(node44, "LumlBase")
	CollectionService:AddTag(node44, "table-copy")
	node44.Parent = node43
	table.insert(responsiveBindings, {
		parent = node43,
		target = node44,
		update = function(parentSize)
			node44.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node45 = Runtime.managed(Instance.new("Frame"))
	node45.Name = "frame_45"
	node45.LayoutOrder = 5
	CollectionService:AddTag(node45, "LumlBase")
	CollectionService:AddTag(node45, "table-cell")
	node45.Parent = node35
	table.insert(responsiveBindings, {
		parent = node35,
		target = node45,
		update = function(parentSize)
			node45.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node46 = Runtime.managed(Instance.new("TextLabel"))
	node46.Name = "text_46"
	node46.Text = "TextButton"
	CollectionService:AddTag(node46, "LumlBase")
	CollectionService:AddTag(node46, "table-copy")
	node46.Parent = node45
	table.insert(responsiveBindings, {
		parent = node45,
		target = node46,
		update = function(parentSize)
			node46.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node47 = Runtime.managed(Instance.new("Frame"))
	node47.Name = "frame_47"
	node47.LayoutOrder = 6
	CollectionService:AddTag(node47, "LumlBase")
	CollectionService:AddTag(node47, "table-cell")
	node47.Parent = node35
	table.insert(responsiveBindings, {
		parent = node35,
		target = node47,
		update = function(parentSize)
			node47.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node48 = Runtime.managed(Instance.new("TextLabel"))
	node48.Name = "text_48"
	node48.Text = "action"
	CollectionService:AddTag(node48, "LumlBase")
	CollectionService:AddTag(node48, "table-copy")
	node48.Parent = node47
	table.insert(responsiveBindings, {
		parent = node47,
		target = node48,
		update = function(parentSize)
			node48.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node49 = Runtime.managed(Instance.new("Frame"))
	node49.Name = "frame_49"
	node49.LayoutOrder = 7
	CollectionService:AddTag(node49, "LumlBase")
	CollectionService:AddTag(node49, "table-cell")
	node49.Parent = node35
	table.insert(responsiveBindings, {
		parent = node35,
		target = node49,
		update = function(parentSize)
			node49.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node50 = Runtime.managed(Instance.new("TextLabel"))
	node50.Name = "text_50"
	node50.Text = "scroll"
	CollectionService:AddTag(node50, "LumlBase")
	CollectionService:AddTag(node50, "table-copy")
	node50.Parent = node49
	table.insert(responsiveBindings, {
		parent = node49,
		target = node50,
		update = function(parentSize)
			node50.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node51 = Runtime.managed(Instance.new("Frame"))
	node51.Name = "frame_51"
	node51.LayoutOrder = 8
	CollectionService:AddTag(node51, "LumlBase")
	CollectionService:AddTag(node51, "table-cell")
	node51.Parent = node35
	table.insert(responsiveBindings, {
		parent = node35,
		target = node51,
		update = function(parentSize)
			node51.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node52 = Runtime.managed(Instance.new("TextLabel"))
	node52.Name = "text_52"
	node52.Text = "ScrollingFrame"
	CollectionService:AddTag(node52, "LumlBase")
	CollectionService:AddTag(node52, "table-copy")
	node52.Parent = node51
	table.insert(responsiveBindings, {
		parent = node51,
		target = node52,
		update = function(parentSize)
			node52.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node53 = Runtime.managed(Instance.new("Frame"))
	node53.Name = "frame_53"
	node53.LayoutOrder = 9
	CollectionService:AddTag(node53, "LumlBase")
	CollectionService:AddTag(node53, "table-cell")
	node53.Parent = node35
	table.insert(responsiveBindings, {
		parent = node35,
		target = node53,
		update = function(parentSize)
			node53.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node54 = Runtime.managed(Instance.new("TextLabel"))
	node54.Name = "text_54"
	node54.Text = "content"
	CollectionService:AddTag(node54, "LumlBase")
	CollectionService:AddTag(node54, "table-copy")
	node54.Parent = node53
	table.insert(responsiveBindings, {
		parent = node53,
		target = node54,
		update = function(parentSize)
			node54.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node55 = Runtime.managed(Instance.new("Frame"))
	node55.Name = "frame_55"
	CollectionService:AddTag(node55, "LumlBase")
	CollectionService:AddTag(node55, "example-block")
	CollectionService:AddTag(node55, "flex-example")
	node55.Parent = node18
	table.insert(responsiveBindings, {
		parent = node18,
		target = node55,
		update = function(parentSize)
			node55.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node56 = Runtime.managed(Instance.new("TextLabel"))
	node56.Name = "text_56"
	node56.Text = "FLEX / ONE ITEM GROWS"
	CollectionService:AddTag(node56, "LumlBase")
	CollectionService:AddTag(node56, "sample-label")
	node56.Parent = node55
	table.insert(responsiveBindings, {
		parent = node55,
		target = node56,
		update = function(parentSize)
			node56.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node57 = Runtime.managed(Instance.new("Frame"))
	node57.Name = "frame_57"
	CollectionService:AddTag(node57, "LumlBase")
	CollectionService:AddTag(node57, "flex-row")
	node57.Parent = node55
	table.insert(responsiveBindings, {
		parent = node55,
		target = node57,
		update = function(parentSize)
			node57.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node58 = Runtime.managed(Instance.new("Frame"))
	node58.Name = "frame_58"
	CollectionService:AddTag(node58, "LumlBase")
	CollectionService:AddTag(node58, "flex-cell")
	CollectionService:AddTag(node58, "flex-fixed")
	node58.Parent = node57
	table.insert(responsiveBindings, {
		parent = node57,
		target = node58,
		update = function(parentSize)
			node58.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node59 = Runtime.managed(Instance.new("TextLabel"))
	node59.Name = "text_59"
	node59.Text = "FIXED"
	CollectionService:AddTag(node59, "LumlBase")
	CollectionService:AddTag(node59, "flex-label")
	node59.Parent = node58
	table.insert(responsiveBindings, {
		parent = node58,
		target = node59,
		update = function(parentSize)
			node59.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node60 = Runtime.managed(Instance.new("Frame"))
	node60.Name = "frame_60"
	CollectionService:AddTag(node60, "LumlBase")
	CollectionService:AddTag(node60, "flex-cell")
	CollectionService:AddTag(node60, "flex-fill")
	node60.Parent = node57
	table.insert(responsiveBindings, {
		parent = node57,
		target = node60,
		update = function(parentSize)
			node60.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node61 = Runtime.managed(Instance.new("UIFlexItem"))
	node61.Name = "flexItem"
	node61.Parent = node60

	local node62 = Runtime.managed(Instance.new("TextLabel"))
	node62.Name = "text_62"
	node62.Text = "FILL"
	CollectionService:AddTag(node62, "LumlBase")
	CollectionService:AddTag(node62, "flex-label")
	node62.Parent = node60
	table.insert(responsiveBindings, {
		parent = node60,
		target = node62,
		update = function(parentSize)
			node62.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node63 = Runtime.managed(Instance.new("Frame"))
	node63.Name = "frame_63"
	CollectionService:AddTag(node63, "LumlBase")
	CollectionService:AddTag(node63, "flex-cell")
	CollectionService:AddTag(node63, "flex-fixed")
	node63.Parent = node57
	table.insert(responsiveBindings, {
		parent = node57,
		target = node63,
		update = function(parentSize)
			node63.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node64 = Runtime.managed(Instance.new("TextLabel"))
	node64.Name = "text_64"
	node64.Text = "FIXED"
	CollectionService:AddTag(node64, "LumlBase")
	CollectionService:AddTag(node64, "flex-label")
	node64.Parent = node63
	table.insert(responsiveBindings, {
		parent = node63,
		target = node64,
		update = function(parentSize)
			node64.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node65 = Runtime.managed(Instance.new("TextLabel"))
	node65.Name = "text_65"
	node65.TextWrapped = true
	node65.Text = "The middle item absorbs the row's remaining width."
	CollectionService:AddTag(node65, "LumlBase")
	CollectionService:AddTag(node65, "sample-note")
	node65.Parent = node55
	table.insert(responsiveBindings, {
		parent = node55,
		target = node65,
		update = function(parentSize)
			node65.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node66 = Runtime.managed(Instance.new("ScrollingFrame"))
	node66.Name = "layoutPageTwo"
	node66.ScrollingEnabled = true
	node66.ScrollBarThickness = 4
	node66.AutomaticCanvasSize = Enum.AutomaticSize.None
	node66.ScrollingDirection = Enum.ScrollingDirection.Y
	node66.LayoutOrder = 2
	CollectionService:AddTag(node66, "LumlBase")
	CollectionService:AddTag(node66, "page")
	node66.Parent = node16
	table.insert(responsiveBindings, {
		parent = node16,
		target = node66,
		update = function(parentSize)
			node66.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node67 = Runtime.managed(Instance.new("TextLabel"))
	node67.Name = "text_67"
	node67.Text = "02 / RESPONSIVE LAYOUT"
	CollectionService:AddTag(node67, "LumlBase")
	CollectionService:AddTag(node67, "page-kicker")
	node67.Parent = node66
	table.insert(responsiveBindings, {
		parent = node66,
		target = node67,
		update = function(parentSize)
			node67.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node68 = Runtime.managed(Instance.new("TextLabel"))
	node68.Name = "text_68"
	node68.TextWrapped = true
	node68.Text = "Recompose on small screens."
	CollectionService:AddTag(node68, "LumlBase")
	CollectionService:AddTag(node68, "page-title")
	node68.Parent = node66
	table.insert(responsiveBindings, {
		parent = node66,
		target = node68,
		update = function(parentSize)
			node68.Size = UDim2.new(1, 0, 28 / parentSize.Y, 0)
		end,
	})

	local node69 = Runtime.managed(Instance.new("Frame"))
	node69.Name = "frame_69"
	CollectionService:AddTag(node69, "LumlBase")
	CollectionService:AddTag(node69, "responsive-example")
	node69.Parent = node66
	table.insert(responsiveBindings, {
		parent = node66,
		target = node69,
		update = function(parentSize)
			node69.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node70 = Runtime.managed(Instance.new("TextLabel"))
	node70.Name = "text_70"
	node70.Text = "NAVIGATION + CONTENT"
	CollectionService:AddTag(node70, "LumlBase")
	CollectionService:AddTag(node70, "sample-label")
	node70.Parent = node69
	table.insert(responsiveBindings, {
		parent = node69,
		target = node70,
		update = function(parentSize)
			node70.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node71 = Runtime.managed(Instance.new("TextLabel"))
	node71.Name = "text_71"
	node71.TextWrapped = true
	node71.Text = "Resize the viewport: navigation moves above content on compact screens."
	CollectionService:AddTag(node71, "LumlBase")
	CollectionService:AddTag(node71, "sample-note")
	node71.Parent = node69
	table.insert(responsiveBindings, {
		parent = node69,
		target = node71,
		update = function(parentSize)
			node71.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node72 = Runtime.managed(Instance.new("Frame"))
	node72.Name = "responsivePreview"
	CollectionService:AddTag(node72, "LumlBase")
	CollectionService:AddTag(node72, "responsive-preview")
	node72.Parent = node69
	table.insert(responsiveBindings, {
		parent = node69,
		target = node72,
		update = function(parentSize)
			node72.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node73 = Runtime.managed(Instance.new("Frame"))
	node73.Name = "responsiveRail"
	CollectionService:AddTag(node73, "LumlBase")
	CollectionService:AddTag(node73, "responsive-rail")
	node73.Parent = node72
	table.insert(responsiveBindings, {
		parent = node72,
		target = node73,
		update = function(parentSize)
			node73.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node74 = Runtime.managed(Instance.new("TextLabel"))
	node74.Name = "text_74"
	node74.Text = "NAVIGATION"
	CollectionService:AddTag(node74, "LumlBase")
	CollectionService:AddTag(node74, "responsive-label")
	node74.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node74,
		update = function(parentSize)
			node74.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node75 = Runtime.managed(Instance.new("TextLabel"))
	node75.Name = "text_75"
	node75.Text = "Overview"
	CollectionService:AddTag(node75, "LumlBase")
	CollectionService:AddTag(node75, "responsive-link")
	CollectionService:AddTag(node75, "responsive-link-active")
	node75.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node75,
		update = function(parentSize)
			node75.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node76 = Runtime.managed(Instance.new("TextLabel"))
	node76.Name = "text_76"
	node76.Text = "Patterns"
	CollectionService:AddTag(node76, "LumlBase")
	CollectionService:AddTag(node76, "responsive-link")
	node76.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node76,
		update = function(parentSize)
			node76.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node77 = Runtime.managed(Instance.new("TextLabel"))
	node77.Name = "text_77"
	node77.Text = "Settings"
	CollectionService:AddTag(node77, "LumlBase")
	CollectionService:AddTag(node77, "responsive-link")
	node77.Parent = node73
	table.insert(responsiveBindings, {
		parent = node73,
		target = node77,
		update = function(parentSize)
			node77.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node78 = Runtime.managed(Instance.new("Frame"))
	node78.Name = "responsiveContent"
	CollectionService:AddTag(node78, "LumlBase")
	CollectionService:AddTag(node78, "responsive-content")
	node78.Parent = node72
	table.insert(responsiveBindings, {
		parent = node72,
		target = node78,
		update = function(parentSize)
			node78.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node79 = Runtime.managed(Instance.new("TextLabel"))
	node79.Name = "text_79"
	node79.Text = "A layout with room to breathe"
	CollectionService:AddTag(node79, "LumlBase")
	CollectionService:AddTag(node79, "responsive-title")
	node79.Parent = node78
	table.insert(responsiveBindings, {
		parent = node78,
		target = node79,
		update = function(parentSize)
			node79.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node80 = Runtime.managed(Instance.new("TextLabel"))
	node80.Name = "text_80"
	node80.TextWrapped = true
	node80.Text = "Scale-based regions keep their proportions while pixel spacing tracks the available parent size."
	CollectionService:AddTag(node80, "LumlBase")
	CollectionService:AddTag(node80, "responsive-copy")
	node80.Parent = node78
	table.insert(responsiveBindings, {
		parent = node78,
		target = node80,
		update = function(parentSize)
			node80.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node81 = Runtime.managed(Instance.new("Frame"))
	node81.Name = "frame_81"
	CollectionService:AddTag(node81, "LumlBase")
	CollectionService:AddTag(node81, "responsive-metrics")
	node81.Parent = node78
	table.insert(responsiveBindings, {
		parent = node78,
		target = node81,
		update = function(parentSize)
			node81.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node82 = Runtime.managed(Instance.new("Frame"))
	node82.Name = "frame_82"
	CollectionService:AddTag(node82, "LumlBase")
	CollectionService:AddTag(node82, "responsive-metric")
	node82.Parent = node81
	table.insert(responsiveBindings, {
		parent = node81,
		target = node82,
		update = function(parentSize)
			node82.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node83 = Runtime.managed(Instance.new("TextLabel"))
	node83.Name = "text_83"
	node83.Text = "STRUCTURE"
	CollectionService:AddTag(node83, "LumlBase")
	CollectionService:AddTag(node83, "responsive-metric-label")
	node83.Parent = node82
	table.insert(responsiveBindings, {
		parent = node82,
		target = node83,
		update = function(parentSize)
			node83.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node84 = Runtime.managed(Instance.new("TextLabel"))
	node84.Name = "text_84"
	node84.Text = "Native UI"
	CollectionService:AddTag(node84, "LumlBase")
	CollectionService:AddTag(node84, "responsive-metric-value")
	node84.Parent = node82
	table.insert(responsiveBindings, {
		parent = node82,
		target = node84,
		update = function(parentSize)
			node84.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node85 = Runtime.managed(Instance.new("Frame"))
	node85.Name = "frame_85"
	CollectionService:AddTag(node85, "LumlBase")
	CollectionService:AddTag(node85, "responsive-metric")
	CollectionService:AddTag(node85, "responsive-metric-accent")
	node85.Parent = node81
	table.insert(responsiveBindings, {
		parent = node81,
		target = node85,
		update = function(parentSize)
			node85.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node86 = Runtime.managed(Instance.new("TextLabel"))
	node86.Name = "text_86"
	node86.Text = "LAYOUT"
	CollectionService:AddTag(node86, "LumlBase")
	CollectionService:AddTag(node86, "responsive-metric-label")
	node86.Parent = node85
	table.insert(responsiveBindings, {
		parent = node85,
		target = node86,
		update = function(parentSize)
			node86.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node87 = Runtime.managed(Instance.new("TextLabel"))
	node87.Name = "text_87"
	node87.Text = "Adapts"
	CollectionService:AddTag(node87, "LumlBase")
	CollectionService:AddTag(node87, "responsive-metric-value")
	node87.Parent = node85
	table.insert(responsiveBindings, {
		parent = node85,
		target = node87,
		update = function(parentSize)
			node87.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["layoutDemo"] = node1,
		["backToGallery"] = node7,
		["layoutPrevious"] = node13,
		["layoutPageCounter"] = node14,
		["layoutNext"] = node15,
		["pages"] = node17,
		["layoutPageOne"] = node18,
		["gridHost"] = node23,
		["gridSample"] = node24,
		["tableSample"] = node36,
		["flexItem"] = node61,
		["layoutPageTwo"] = node66,
		["responsivePreview"] = node72,
		["responsiveRail"] = node73,
		["responsiveContent"] = node78,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return Layout