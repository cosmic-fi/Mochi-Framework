local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Dialog = {}

function Dialog.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Dialog"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "DialogStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "DialogStyleLink"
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
	Runtime.addStyleRule(styleSheet, "#dialogPanel", 950, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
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
	Runtime.addStyleRule(styleSheet, "#text_17", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "dialogDemo"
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
	node6.Text = "DIALOG"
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
	node9.Text = "UI PATTERN / DIALOG"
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
	node10.Text = "A focused decision."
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
	node11.Text = "Open the dialog to inspect a local modal composition. Escape/back behavior and game logic are intentionally outside this visual sample."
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

	local node12 = Runtime.managed(Instance.new("TextButton"))
	node12.Name = "openDialog"
	node12.Selectable = true
	node12.Text = "OPEN DIALOG"
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "action-button")
	node12.LayoutOrder = 3
	node12.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node13 = Runtime.managed(Instance.new("TextLabel"))
	node13.Name = "dialogStatus"
	node13.Text = "DIALOG CLOSED"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "sample-note")
	node13.LayoutOrder = 4
	node13.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node13,
		update = function(parentSize)
			node13.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node14 = Runtime.managed(Instance.new("Frame"))
	node14.Name = "dialogPanel"
	node14.Visible = false
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "dialog-overlay")
	local flow_node14 = Runtime.managed(Instance.new("Frame"))
	flow_node14.Name = "__MochiFlow_node14"
	flow_node14.BackgroundTransparency = 1
	flow_node14.BorderSizePixel = 0
	flow_node14.Position = UDim2.new(0, 0, 0, 0)
	flow_node14.Size = UDim2.new(1, 0, 1, 0)
	flow_node14.Parent = node14
	local layout_node14 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node14.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node14.FillDirection = Enum.FillDirection.Horizontal
	layout_node14.Wraps = false
	layout_node14.Padding = UDim.new(0, 0)
	layout_node14.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node14.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node14.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node14.Parent = flow_node14
	node14.Parent = node1

	local node15 = Runtime.managed(Instance.new("Frame"))
	node15.Name = "frame_15"
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "dialog-surface")
	node15.LayoutOrder = 1
	node15.Parent = flow_node14
	table.insert(responsiveBindings, {
		parent = flow_node14,
		target = node15,
		update = function(parentSize)
			node15.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node16 = Runtime.managed(Instance.new("TextLabel"))
	node16.Name = "text_16"
	node16.Text = "CONFIRMATION"
	CollectionService:AddTag(node16, "LumlBase")
	CollectionService:AddTag(node16, "sample-label")
	node16.Parent = node15
	table.insert(responsiveBindings, {
		parent = node15,
		target = node16,
		update = function(parentSize)
			node16.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node17 = Runtime.managed(Instance.new("TextLabel"))
	node17.Name = "text_17"
	node17.TextWrapped = true
	node17.Text = "Keep exploring?"
	CollectionService:AddTag(node17, "LumlBase")
	CollectionService:AddTag(node17, "dialog-title")
	node17.Parent = node15
	table.insert(responsiveBindings, {
		parent = node15,
		target = node17,
		update = function(parentSize)
			node17.Size = UDim2.new(1, 0, 26 / parentSize.Y, 0)
		end,
	})

	local node18 = Runtime.managed(Instance.new("TextLabel"))
	node18.Name = "text_18"
	node18.TextWrapped = true
	node18.Text = "This example demonstrates a simple modal surface and two clear actions."
	CollectionService:AddTag(node18, "LumlBase")
	CollectionService:AddTag(node18, "sample-note")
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
	CollectionService:AddTag(node19, "dialog-actions")
	local flow_node19 = Runtime.managed(Instance.new("Frame"))
	flow_node19.Name = "__MochiFlow_node19"
	flow_node19.BackgroundTransparency = 1
	flow_node19.BorderSizePixel = 0
	flow_node19.Position = UDim2.new(0, 0, 0, 0)
	flow_node19.Size = UDim2.new(1, 0, 1, 0)
	flow_node19.Parent = node19
	local layout_node19 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node19.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node19.FillDirection = Enum.FillDirection.Horizontal
	layout_node19.Wraps = false
	layout_node19.Padding = UDim.new(0, 0)
	layout_node19.HorizontalAlignment = Enum.HorizontalAlignment.Right
	layout_node19.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node19.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node19.Parent = flow_node19
	node19.Parent = node15
	table.insert(responsiveBindings, {
		parent = node15,
		target = node19,
		update = function(parentSize)
			node19.Size = UDim2.new(1, 0, 38 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node19,
		target = layout_node19,
		update = function(parentSize)
			layout_node19.Padding = UDim.new(8 / parentSize.X, 0)
		end,
	})

	local node20 = Runtime.managed(Instance.new("TextButton"))
	node20.Name = "closeDialog"
	node20.Selectable = true
	node20.Text = "CANCEL"
	CollectionService:AddTag(node20, "LumlBase")
	CollectionService:AddTag(node20, "secondary-button")
	node20.LayoutOrder = 1
	node20.Parent = flow_node19
	table.insert(responsiveBindings, {
		parent = flow_node19,
		target = node20,
		update = function(parentSize)
			node20.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local node21 = Runtime.managed(Instance.new("TextButton"))
	node21.Name = "confirmDialog"
	node21.Selectable = true
	node21.Text = "GOT IT"
	CollectionService:AddTag(node21, "LumlBase")
	CollectionService:AddTag(node21, "action-button")
	node21.LayoutOrder = 2
	node21.Parent = flow_node19
	table.insert(responsiveBindings, {
		parent = flow_node19,
		target = node21,
		update = function(parentSize)
			node21.Size = UDim2.new(100 / parentSize.X, 0, 100 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["dialogDemo"] = node1,
		["backToGallery"] = node7,
		["openDialog"] = node12,
		["dialogStatus"] = node13,
		["dialogPanel"] = node14,
		["closeDialog"] = node20,
		["confirmDialog"] = node21,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return Dialog