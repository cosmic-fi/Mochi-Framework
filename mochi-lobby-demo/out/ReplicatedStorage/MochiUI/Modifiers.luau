local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Modifiers = {}

function Modifiers.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Modifiers"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "ModifiersStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "ModifiersStyleLink"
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

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "modifiersDemo"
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
	node6.Text = "MODIFIERS"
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
	node9.Text = "UI PATTERN / MODIFIERS"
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
	node10.Text = "Small helpers, native output."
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
	node11.Text = "Constraints, spacing, corners, strokes, gradients, and templates compile to editable Roblox instances."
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

	local node12 = Runtime.managed(Instance.new("ScrollingFrame"))
	node12.Name = "modifiersScroll"
	node12.ScrollingEnabled = true
	node12.ScrollBarThickness = 4
	node12.AutomaticCanvasSize = Enum.AutomaticSize.None
	node12.ScrollingDirection = Enum.ScrollingDirection.Y
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "page")
	CollectionService:AddTag(node12, "demo-scroll")
	node12.LayoutOrder = 3
	node12.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node13 = Runtime.managed(Instance.new("Frame"))
	node13.Name = "frame_13"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "modifier-row")
	node13.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node13,
		update = function(parentSize)
			node13.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node14 = Runtime.managed(Instance.new("TextLabel"))
	node14.Name = "text_14"
	node14.Text = "CORNER + STROKE"
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "sample-label")
	node14.Parent = node13
	table.insert(responsiveBindings, {
		parent = node13,
		target = node14,
		update = function(parentSize)
			node14.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node15 = Runtime.managed(Instance.new("Frame"))
	node15.Name = "shapeSample"
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "modifier-swatch")
	CollectionService:AddTag(node15, "shape-sample")
	node15.Parent = node13
	table.insert(responsiveBindings, {
		parent = node13,
		target = node15,
		update = function(parentSize)
			node15.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node16 = Runtime.managed(Instance.new("UICorner"))
	node16.Name = "cornerSample"
	node16.CornerRadius = UDim.new(0, 0)
	node16.Parent = node15
	table.insert(responsiveBindings, {
		parent = node15,
		target = node16,
		update = function(parentSize)
			node16.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node17 = Runtime.managed(Instance.new("UIStroke"))
	node17.Name = "strokeSample"
	node17.Thickness = 2
	node17.Color = Color3.new(0.717647, 0.898039, 0.541176)
	node17.Parent = node15

	local node18 = Runtime.managed(Instance.new("TextLabel"))
	node18.Name = "text_18"
	node18.Text = "UICorner + UIStroke"
	CollectionService:AddTag(node18, "LumlBase")
	CollectionService:AddTag(node18, "shape-copy")
	node18.Parent = node15
	table.insert(responsiveBindings, {
		parent = node15,
		target = node18,
		update = function(parentSize)
			node18.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node19 = Runtime.managed(Instance.new("Frame"))
	node19.Name = "frame_19"
	CollectionService:AddTag(node19, "LumlBase")
	CollectionService:AddTag(node19, "modifier-row")
	node19.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node19,
		update = function(parentSize)
			node19.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node20 = Runtime.managed(Instance.new("TextLabel"))
	node20.Name = "text_20"
	node20.Text = "GRADIENT / COLOR SEQUENCE"
	CollectionService:AddTag(node20, "LumlBase")
	CollectionService:AddTag(node20, "sample-label")
	node20.Parent = node19
	table.insert(responsiveBindings, {
		parent = node19,
		target = node20,
		update = function(parentSize)
			node20.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node21 = Runtime.managed(Instance.new("Frame"))
	node21.Name = "gradientHost"
	CollectionService:AddTag(node21, "LumlBase")
	CollectionService:AddTag(node21, "modifier-swatch")
	CollectionService:AddTag(node21, "gradient-host")
	node21.Parent = node19
	table.insert(responsiveBindings, {
		parent = node19,
		target = node21,
		update = function(parentSize)
			node21.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node22 = Runtime.managed(Instance.new("UIGradient"))
	node22.Name = "gradientSample"
	node22.Parent = node21

	local node23 = Runtime.managed(Instance.new("TextLabel"))
	node23.Name = "text_23"
	node23.Text = "UIGradient on a Frame"
	CollectionService:AddTag(node23, "LumlBase")
	CollectionService:AddTag(node23, "shape-copy")
	node23.Parent = node21
	table.insert(responsiveBindings, {
		parent = node21,
		target = node23,
		update = function(parentSize)
			node23.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node24 = Runtime.managed(Instance.new("Frame"))
	node24.Name = "frame_24"
	CollectionService:AddTag(node24, "LumlBase")
	CollectionService:AddTag(node24, "modifier-row")
	node24.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node24,
		update = function(parentSize)
			node24.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node25 = Runtime.managed(Instance.new("TextLabel"))
	node25.Name = "text_25"
	node25.Text = "PADDING / INNER SPACE"
	CollectionService:AddTag(node25, "LumlBase")
	CollectionService:AddTag(node25, "sample-label")
	node25.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node25,
		update = function(parentSize)
			node25.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node26 = Runtime.managed(Instance.new("Frame"))
	node26.Name = "paddingSample"
	CollectionService:AddTag(node26, "LumlBase")
	CollectionService:AddTag(node26, "modifier-swatch")
	CollectionService:AddTag(node26, "padding-sample")
	node26.Parent = node24
	table.insert(responsiveBindings, {
		parent = node24,
		target = node26,
		update = function(parentSize)
			node26.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node27 = Runtime.managed(Instance.new("UIPadding"))
	node27.Name = "paddingHelper"
	node27.PaddingTop = UDim.new(0, 0)
	node27.PaddingRight = UDim.new(0, 0)
	node27.PaddingBottom = UDim.new(0, 0)
	node27.PaddingLeft = UDim.new(0, 0)
	node27.Parent = node26
	table.insert(responsiveBindings, {
		parent = node26,
		target = node27,
		update = function(parentSize)
			node27.PaddingTop = UDim.new(10 / parentSize.Y, 0)
			node27.PaddingRight = UDim.new(14 / parentSize.X, 0)
			node27.PaddingBottom = UDim.new(10 / parentSize.Y, 0)
			node27.PaddingLeft = UDim.new(14 / parentSize.X, 0)
		end,
	})

	local node28 = Runtime.managed(Instance.new("TextLabel"))
	node28.Name = "text_28"
	node28.Text = "UIPadding preserves a consistent inset."
	CollectionService:AddTag(node28, "LumlBase")
	CollectionService:AddTag(node28, "padding-copy")
	node28.Parent = node26
	table.insert(responsiveBindings, {
		parent = node26,
		target = node28,
		update = function(parentSize)
			node28.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node29 = Runtime.managed(Instance.new("Frame"))
	node29.Name = "frame_29"
	CollectionService:AddTag(node29, "LumlBase")
	CollectionService:AddTag(node29, "modifier-row")
	node29.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node29,
		update = function(parentSize)
			node29.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node30 = Runtime.managed(Instance.new("TextLabel"))
	node30.Name = "text_30"
	node30.Text = "ASPECT RATIO + SIZE LIMIT"
	CollectionService:AddTag(node30, "LumlBase")
	CollectionService:AddTag(node30, "sample-label")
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
	CollectionService:AddTag(node31, "LumlBase")
	CollectionService:AddTag(node31, "constraint-row")
	node31.Parent = node29
	table.insert(responsiveBindings, {
		parent = node29,
		target = node31,
		update = function(parentSize)
			node31.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node32 = Runtime.managed(Instance.new("Frame"))
	node32.Name = "aspectSample"
	CollectionService:AddTag(node32, "LumlBase")
	CollectionService:AddTag(node32, "aspect-sample")
	node32.Parent = node31
	table.insert(responsiveBindings, {
		parent = node31,
		target = node32,
		update = function(parentSize)
			node32.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node33 = Runtime.managed(Instance.new("UIAspectRatioConstraint"))
	node33.Name = "aspectConstraint"
	node33.AspectRatio = 1.7
	node33.Parent = node32

	local node34 = Runtime.managed(Instance.new("Frame"))
	node34.Name = "sizeSample"
	CollectionService:AddTag(node34, "LumlBase")
	CollectionService:AddTag(node34, "modifier-swatch")
	CollectionService:AddTag(node34, "size-sample")
	node34.Parent = node31
	table.insert(responsiveBindings, {
		parent = node31,
		target = node34,
		update = function(parentSize)
			node34.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node35 = Runtime.managed(Instance.new("UISizeConstraint"))
	node35.Name = "sizeConstraint"
	node35.Parent = node34

	local node36 = Runtime.managed(Instance.new("TextLabel"))
	node36.Name = "text_36"
	node36.Text = "UISizeConstraint"
	CollectionService:AddTag(node36, "LumlBase")
	CollectionService:AddTag(node36, "shape-copy")
	node36.Parent = node34
	table.insert(responsiveBindings, {
		parent = node34,
		target = node36,
		update = function(parentSize)
			node36.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node37 = Runtime.managed(Instance.new("Frame"))
	node37.Name = "frame_37"
	CollectionService:AddTag(node37, "LumlBase")
	CollectionService:AddTag(node37, "modifier-row")
	CollectionService:AddTag(node37, "text-constraint-row")
	node37.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node37,
		update = function(parentSize)
			node37.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node38 = Runtime.managed(Instance.new("TextLabel"))
	node38.Name = "text_38"
	node38.Text = "TEXT SIZE CONSTRAINT"
	CollectionService:AddTag(node38, "LumlBase")
	CollectionService:AddTag(node38, "sample-label")
	node38.Parent = node37
	table.insert(responsiveBindings, {
		parent = node37,
		target = node38,
		update = function(parentSize)
			node38.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node39 = Runtime.managed(Instance.new("TextLabel"))
	node39.Name = "textConstraintSample"
	node39.TextScaled = true
	node39.Text = "Readable text with a bounded scale"
	CollectionService:AddTag(node39, "LumlBase")
	CollectionService:AddTag(node39, "scalable-copy")
	node39.Parent = node37
	table.insert(responsiveBindings, {
		parent = node37,
		target = node39,
		update = function(parentSize)
			node39.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node40 = Runtime.managed(Instance.new("UITextSizeConstraint"))
	node40.Name = "textSizeConstraint"
	node40.MinTextSize = 14
	node40.MaxTextSize = 22
	node40.Parent = node37

	local node41 = Runtime.managed(Instance.new("Frame"))
	node41.Name = "frame_41"
	CollectionService:AddTag(node41, "LumlBase")
	CollectionService:AddTag(node41, "modifier-row")
	node41.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node41,
		update = function(parentSize)
			node41.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node42 = Runtime.managed(Instance.new("TextLabel"))
	node42.Name = "text_42"
	node42.Text = "PROPERTY / DIRECT INSTANCE VALUE"
	CollectionService:AddTag(node42, "LumlBase")
	CollectionService:AddTag(node42, "sample-label")
	node42.Parent = node41
	table.insert(responsiveBindings, {
		parent = node41,
		target = node42,
		update = function(parentSize)
			node42.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node43 = Runtime.managed(Instance.new("Frame"))
	node43.Name = "propertySample"
	node43.BackgroundColor3 = Color3.new(0.188235, 0.196078, 0.219608)
	CollectionService:AddTag(node43, "LumlBase")
	CollectionService:AddTag(node43, "modifier-swatch")
	CollectionService:AddTag(node43, "property-sample")
	node43.Parent = node41
	table.insert(responsiveBindings, {
		parent = node41,
		target = node43,
		update = function(parentSize)
			node43.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node44 = Runtime.managed(Instance.new("TextLabel"))
	node44.Name = "text_44"
	node44.Text = "Set a native property in markup"
	CollectionService:AddTag(node44, "LumlBase")
	CollectionService:AddTag(node44, "shape-copy")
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
	CollectionService:AddTag(node45, "LumlBase")
	CollectionService:AddTag(node45, "modifier-row")
	CollectionService:AddTag(node45, "template-example")
	node45.Parent = node12
	table.insert(responsiveBindings, {
		parent = node12,
		target = node45,
		update = function(parentSize)
			node45.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node46 = Runtime.managed(Instance.new("TextLabel"))
	node46.Name = "text_46"
	node46.Text = "TEMPLATE / DATA INJECTION"
	CollectionService:AddTag(node46, "LumlBase")
	CollectionService:AddTag(node46, "sample-label")
	node46.Parent = node45
	table.insert(responsiveBindings, {
		parent = node45,
		target = node46,
		update = function(parentSize)
			node46.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node47 = Runtime.managed(Instance.new("Frame"))
	node47.Name = "templateHost"
	CollectionService:AddTag(node47, "LumlBase")
	CollectionService:AddTag(node47, "template-host")
	node47.Parent = node45
	table.insert(responsiveBindings, {
		parent = node45,
		target = node47,
		update = function(parentSize)
			node47.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node48 = Runtime.managed(Instance.new("TextLabel"))
	node48.Name = "text_48"
	node48.TextWrapped = true
	node48.Text = "Markup templates accept client-provided data tables."
	CollectionService:AddTag(node48, "LumlBase")
	CollectionService:AddTag(node48, "sample-note")
	node48.Parent = node45
	table.insert(responsiveBindings, {
		parent = node45,
		target = node48,
		update = function(parentSize)
			node48.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["modifiersDemo"] = node1,
		["backToGallery"] = node7,
		["modifiersScroll"] = node12,
		["shapeSample"] = node15,
		["cornerSample"] = node16,
		["strokeSample"] = node17,
		["gradientHost"] = node21,
		["gradientSample"] = node22,
		["paddingSample"] = node26,
		["paddingHelper"] = node27,
		["aspectSample"] = node32,
		["aspectConstraint"] = node33,
		["sizeSample"] = node34,
		["sizeConstraint"] = node35,
		["textConstraintSample"] = node39,
		["textSizeConstraint"] = node40,
		["propertySample"] = node43,
		["templateHost"] = node47,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)
	handle.templates["MarkupToken"] = function(templateParent, data)
		local node49 = Runtime.managed(Instance.new("TextLabel"))
		node49.Name = "text_node49"
		node49.Text = tostring(data["label"])
		CollectionService:AddTag(node49, "LumlBase")
		CollectionService:AddTag(node49, "markup-token")
		node49.Parent = templateParent
		table.insert(responsiveBindings, {
			parent = templateParent,
			target = node49,
			update = function(parentSize)
				node49.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
			end,
		})
		if refreshResponsive then refreshResponsive() end
		return node49
	end

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return Modifiers