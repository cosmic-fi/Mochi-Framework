local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Gallery = {}

function Gallery.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Gallery"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "GalleryStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "GalleryStyleLink"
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
	Runtime.addStyleRule(styleSheet, "#healthFill", 950, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#healthValue", 950, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#frame_29", 950, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_30", 950, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#questFill", 950, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#questValue", 950, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#volumeFill", 950, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#volumeHandle", 950, {
		["Position"] = UDim2.new(0.6, 0, 0.5, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toast", 950, {
		["Position"] = UDim2.new(0.5, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 1),
	})
	Runtime.addStyleRule(styleSheet, "#dialogOverlay", 950, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#text_4", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 10,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_5", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_7", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 10,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_8", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
	})
	Runtime.addStyleRule(styleSheet, "#text_13", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#playButton", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#inventoryButton", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#rewardButton", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#leaveButton", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#lockedButton", 940, {
		["TextColor3"] = Color3.fromHex("64708a"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_23", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#healthValue", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 10,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_30", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 10,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_34", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_35", 940, {
		["TextColor3"] = Color3.fromHex("f4f7ff"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#hitButton", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 10,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_38", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#slotSword", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#slotShield", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#slotPotion", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#slotKey", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#slotApple", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#slotEmptyOne", 940, {
		["TextColor3"] = Color3.fromHex("64708a"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#slotEmptyTwo", 940, {
		["TextColor3"] = Color3.fromHex("64708a"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#slotEmptyThree", 940, {
		["TextColor3"] = Color3.fromHex("64708a"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_51", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_54", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 10,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_55", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_56", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
	})
	Runtime.addStyleRule(styleSheet, "#shopBuyButton", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_59", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#sampleInput", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_63", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#musicToggle", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 10,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_66", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#soundToggle", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 10,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_69", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#petsTab", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#hatsTab", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#trailsTab", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#tabPane", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
	})
	Runtime.addStyleRule(styleSheet, "#text_78", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_81", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_82", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_84", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_85", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_87", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_88", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_91", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_93", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 10,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_95", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
	})
	Runtime.addStyleRule(styleSheet, "#questValue", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 10,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#collectGemButton", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_101", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_104", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#volumeValue", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#volumeDown", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#volumeUp", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_112", 940, {
		["TextColor3"] = Color3.fromHex("64708a"),
		["TextTransparency"] = 0,
		["TextSize"] = 10,
	})
	Runtime.addStyleRule(styleSheet, "#text_114", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#hotbarSword", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#hotbarBow", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#hotbarPotion", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#status", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 9,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#toastText", 940, {
		["TextColor3"] = Color3.fromHex("f4f7ff"),
		["TextTransparency"] = 0,
		["TextSize"] = 11,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_125", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 20,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#text_126", 940, {
		["TextColor3"] = Color3.fromHex("64708a"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
	})
	Runtime.addStyleRule(styleSheet, "#dialogCancel", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 10,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})
	Runtime.addStyleRule(styleSheet, "#dialogBuy", 940, {
		["TextColor3"] = Color3.fromHex("161b2e"),
		["TextTransparency"] = 0,
		["TextSize"] = 10,
		["FontFace"] = Font.fromEnum(Enum.Font.Gotham),
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "app"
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
	CollectionService:AddTag(node2, "topbar")
	local flow_node2 = Runtime.managed(Instance.new("Frame"))
	flow_node2.Name = "__MochiFlow_node2"
	flow_node2.BackgroundTransparency = 1
	flow_node2.BorderSizePixel = 0
	flow_node2.Position = UDim2.new(0, 0, 0, 0)
	flow_node2.Size = UDim2.new(1, 0, 1, 0)
	flow_node2.Parent = node2
	local layout_node2 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node2.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node2.FillDirection = Enum.FillDirection.Horizontal
	layout_node2.Wraps = false
	layout_node2.Padding = UDim.new(0, 0)
	layout_node2.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node2.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node2.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node2.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node2.Parent = flow_node2
	node2.LayoutOrder = 1
	node2.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node2,
		update = function(parentSize)
			node2.Size = UDim2.new(1, 0, 50 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = layout_node2,
		update = function(parentSize)
			layout_node2.Padding = UDim.new(12 / parentSize.X, 0)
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
	node3.LayoutOrder = 1
	node3.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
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
	node4.Text = "MOCHI / DESIGN PREVIEW"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "brand-kicker")
	node4.LayoutOrder = 1
	node4.Parent = flow_node3
	table.insert(responsiveBindings, {
		parent = flow_node3,
		target = node4,
		update = function(parentSize)
			node4.Size = UDim2.new(1, 0, 14 / parentSize.Y, 0)
		end,
	})

	local node5 = Runtime.managed(Instance.new("TextLabel"))
	node5.Name = "text_5"
	node5.Text = "UI COMPONENT SAMPLES"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "page-title")
	node5.LayoutOrder = 2
	node5.Parent = flow_node3
	table.insert(responsiveBindings, {
		parent = flow_node3,
		target = node5,
		update = function(parentSize)
			node5.Size = UDim2.new(1, 0, 28 / parentSize.Y, 0)
		end,
	})

	local node6 = Runtime.managed(Instance.new("Frame"))
	node6.Name = "frame_6"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "local-badge")
	local flow_node6 = Runtime.managed(Instance.new("Frame"))
	flow_node6.Name = "__MochiFlow_node6"
	flow_node6.BackgroundTransparency = 1
	flow_node6.BorderSizePixel = 0
	flow_node6.Position = UDim2.new(0, 0, 0, 0)
	flow_node6.Size = UDim2.new(1, 0, 1, 0)
	flow_node6.Parent = node6
	local layout_node6 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node6.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node6.FillDirection = Enum.FillDirection.Horizontal
	layout_node6.Wraps = false
	layout_node6.Padding = UDim.new(0, 0)
	layout_node6.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node6.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node6.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node6.Parent = flow_node6
	node6.LayoutOrder = 2
	local corner_node6 = Runtime.managed(Instance.new("UICorner"))
	corner_node6.CornerRadius = UDim.new(0, 0)
	corner_node6.Parent = node6
	node6.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node6,
		update = function(parentSize)
			node6.Size = UDim2.new(102 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node6,
		target = corner_node6,
		update = function(parentSize)
			corner_node6.CornerRadius = UDim.new(99 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node7 = Runtime.managed(Instance.new("TextLabel"))
	node7.Name = "text_7"
	node7.Text = "LOCAL ONLY"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "local-badge-text")
	node7.LayoutOrder = 1
	node7.Parent = flow_node6
	table.insert(responsiveBindings, {
		parent = flow_node6,
		target = node7,
		update = function(parentSize)
			node7.Size = UDim2.new(1, 0, 15 / parentSize.Y, 0)
		end,
	})

	local node8 = Runtime.managed(Instance.new("TextLabel"))
	node8.Name = "text_8"
	node8.TextWrapped = true
	node8.Text = "A playful component board inspired by the design preview. Try the controls; every action stays local."
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "page-copy")
	node8.LayoutOrder = 2
	node8.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node8,
		update = function(parentSize)
			node8.Size = UDim2.new(1, 0, 34 / parentSize.Y, 0)
		end,
	})

	local node9 = Runtime.managed(Instance.new("ScrollingFrame"))
	node9.Name = "componentScroll"
	node9.ScrollingEnabled = true
	node9.ScrollBarThickness = 6
	node9.AutomaticCanvasSize = Enum.AutomaticSize.None
	node9.ScrollingDirection = Enum.ScrollingDirection.Y
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "component-scroll")
	local flexItem_node9 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node9.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node9.GrowRatio = 1
	flexItem_node9.ShrinkRatio = 1
	flexItem_node9.Parent = node9
	node9.LayoutOrder = 3
	node9.Parent = flow_node1

	local node10 = Runtime.managed(Instance.new("Frame"))
	node10.Name = "componentGrid"
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "component-grid")
	node10.Parent = node9

	local node11 = Runtime.managed(Instance.new("UIGridLayout"))
	node11.Name = "componentLayout"
	node11.FillDirection = Enum.FillDirection.Horizontal
	node11.HorizontalAlignment = Enum.HorizontalAlignment.Center
	node11.VerticalAlignment = Enum.VerticalAlignment.Top
	node11.SortOrder = Enum.SortOrder.LayoutOrder
	node11.Parent = node10

	local node12 = Runtime.managed(Instance.new("Frame"))
	node12.Name = "buttonsCard"
	node12.LayoutOrder = 1
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "component-card")
	local flow_node12 = Runtime.managed(Instance.new("Frame"))
	flow_node12.Name = "__MochiFlow_node12"
	flow_node12.BackgroundTransparency = 1
	flow_node12.BorderSizePixel = 0
	flow_node12.Position = UDim2.new(0, 0, 0, 0)
	flow_node12.Size = UDim2.new(1, 0, 1, 0)
	flow_node12.Parent = node12
	local layout_node12 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node12.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node12.FillDirection = Enum.FillDirection.Vertical
	layout_node12.Wraps = false
	layout_node12.Padding = UDim.new(0, 0)
	layout_node12.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node12.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node12.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node12.Parent = flow_node12
	local padding_node12 = Runtime.managed(Instance.new("UIPadding"))
	padding_node12.PaddingTop = UDim.new(0, 0)
	padding_node12.PaddingRight = UDim.new(0, 0)
	padding_node12.PaddingBottom = UDim.new(0, 0)
	padding_node12.PaddingLeft = UDim.new(0, 0)
	padding_node12.Parent = node12
	local corner_node12 = Runtime.managed(Instance.new("UICorner"))
	corner_node12.CornerRadius = UDim.new(0, 0)
	corner_node12.Parent = node12
	node12.Parent = node10
	table.insert(responsiveBindings, {
		parent = node10,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(1, 0, 270 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node12,
		target = layout_node12,
		update = function(parentSize)
			layout_node12.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = padding_node12,
		update = function(parentSize)
			padding_node12.PaddingTop = UDim.new(14 / parentSize.Y, 0)
			padding_node12.PaddingRight = UDim.new(14 / parentSize.X, 0)
			padding_node12.PaddingBottom = UDim.new(14 / parentSize.Y, 0)
			padding_node12.PaddingLeft = UDim.new(14 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node12,
		target = corner_node12,
		update = function(parentSize)
			corner_node12.CornerRadius = UDim.new(16 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node13 = Runtime.managed(Instance.new("TextLabel"))
	node13.Name = "text_13"
	node13.Text = "Buttons"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "card-title")
	node13.LayoutOrder = 1
	node13.Parent = flow_node12
	table.insert(responsiveBindings, {
		parent = flow_node12,
		target = node13,
		update = function(parentSize)
			node13.Size = UDim2.new(1, 0, 23 / parentSize.Y, 0)
		end,
	})

	local node14 = Runtime.managed(Instance.new("Frame"))
	node14.Name = "frame_14"
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "card-body")
	CollectionService:AddTag(node14, "button-body")
	local flow_node14 = Runtime.managed(Instance.new("Frame"))
	flow_node14.Name = "__MochiFlow_node14"
	flow_node14.BackgroundTransparency = 1
	flow_node14.BorderSizePixel = 0
	flow_node14.Position = UDim2.new(0, 0, 0, 0)
	flow_node14.Size = UDim2.new(1, 0, 1, 0)
	flow_node14.Parent = node14
	local layout_node14 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node14.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node14.FillDirection = Enum.FillDirection.Vertical
	layout_node14.Wraps = false
	layout_node14.Padding = UDim.new(0, 0)
	layout_node14.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node14.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node14.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node14.Parent = flow_node14
	local flexItem_node14 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node14.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node14.GrowRatio = 1
	flexItem_node14.ShrinkRatio = 1
	flexItem_node14.Parent = node14
	node14.LayoutOrder = 2
	node14.Parent = flow_node12
	table.insert(responsiveBindings, {
		parent = flow_node14,
		target = layout_node14,
		update = function(parentSize)
			layout_node14.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})

	local node15 = Runtime.managed(Instance.new("Frame"))
	node15.Name = "frame_15"
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "sample-row")
	local flow_node15 = Runtime.managed(Instance.new("Frame"))
	flow_node15.Name = "__MochiFlow_node15"
	flow_node15.BackgroundTransparency = 1
	flow_node15.BorderSizePixel = 0
	flow_node15.Position = UDim2.new(0, 0, 0, 0)
	flow_node15.Size = UDim2.new(1, 0, 1, 0)
	flow_node15.Parent = node15
	local layout_node15 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node15.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node15.FillDirection = Enum.FillDirection.Horizontal
	layout_node15.Wraps = false
	layout_node15.Padding = UDim.new(0, 0)
	layout_node15.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node15.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node15.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node15.Parent = flow_node15
	node15.LayoutOrder = 1
	node15.Parent = flow_node14
	table.insert(responsiveBindings, {
		parent = flow_node14,
		target = node15,
		update = function(parentSize)
			node15.Size = UDim2.new(1, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node15,
		target = layout_node15,
		update = function(parentSize)
			layout_node15.Padding = UDim.new(8 / parentSize.X, 0)
		end,
	})

	local node16 = Runtime.managed(Instance.new("TextButton"))
	node16.Name = "playButton"
	node16.Selectable = true
	node16.Text = "PLAY"
	CollectionService:AddTag(node16, "LumlBase")
	CollectionService:AddTag(node16, "sample-button")
	CollectionService:AddTag(node16, "button-primary")
	local flexItem_node16 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node16.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node16.GrowRatio = 1
	flexItem_node16.ShrinkRatio = 1
	flexItem_node16.Parent = node16
	node16.LayoutOrder = 1
	local corner_node16 = Runtime.managed(Instance.new("UICorner"))
	corner_node16.CornerRadius = UDim.new(0, 0)
	corner_node16.Parent = node16
	node16.Parent = flow_node15
	table.insert(responsiveBindings, {
		parent = flow_node15,
		target = node16,
		update = function(parentSize)
			node16.Size = UDim2.new(0, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node16,
		target = corner_node16,
		update = function(parentSize)
			corner_node16.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node17 = Runtime.managed(Instance.new("TextButton"))
	node17.Name = "inventoryButton"
	node17.Selectable = true
	node17.Text = "INVENTORY"
	CollectionService:AddTag(node17, "LumlBase")
	CollectionService:AddTag(node17, "sample-button")
	CollectionService:AddTag(node17, "button-blue")
	local flexItem_node17 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node17.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node17.GrowRatio = 1
	flexItem_node17.ShrinkRatio = 1
	flexItem_node17.Parent = node17
	node17.LayoutOrder = 2
	local corner_node17 = Runtime.managed(Instance.new("UICorner"))
	corner_node17.CornerRadius = UDim.new(0, 0)
	corner_node17.Parent = node17
	node17.Parent = flow_node15
	table.insert(responsiveBindings, {
		parent = flow_node15,
		target = node17,
		update = function(parentSize)
			node17.Size = UDim2.new(0, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node17,
		target = corner_node17,
		update = function(parentSize)
			corner_node17.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node18 = Runtime.managed(Instance.new("Frame"))
	node18.Name = "frame_18"
	CollectionService:AddTag(node18, "LumlBase")
	CollectionService:AddTag(node18, "sample-row")
	local flow_node18 = Runtime.managed(Instance.new("Frame"))
	flow_node18.Name = "__MochiFlow_node18"
	flow_node18.BackgroundTransparency = 1
	flow_node18.BorderSizePixel = 0
	flow_node18.Position = UDim2.new(0, 0, 0, 0)
	flow_node18.Size = UDim2.new(1, 0, 1, 0)
	flow_node18.Parent = node18
	local layout_node18 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node18.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node18.FillDirection = Enum.FillDirection.Horizontal
	layout_node18.Wraps = false
	layout_node18.Padding = UDim.new(0, 0)
	layout_node18.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node18.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node18.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node18.Parent = flow_node18
	node18.LayoutOrder = 2
	node18.Parent = flow_node14
	table.insert(responsiveBindings, {
		parent = flow_node14,
		target = node18,
		update = function(parentSize)
			node18.Size = UDim2.new(1, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node18,
		target = layout_node18,
		update = function(parentSize)
			layout_node18.Padding = UDim.new(8 / parentSize.X, 0)
		end,
	})

	local node19 = Runtime.managed(Instance.new("TextButton"))
	node19.Name = "rewardButton"
	node19.Selectable = true
	node19.Text = "DAILY REWARD"
	CollectionService:AddTag(node19, "LumlBase")
	CollectionService:AddTag(node19, "sample-button")
	CollectionService:AddTag(node19, "button-gold")
	local flexItem_node19 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node19.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node19.GrowRatio = 1
	flexItem_node19.ShrinkRatio = 1
	flexItem_node19.Parent = node19
	node19.LayoutOrder = 1
	local corner_node19 = Runtime.managed(Instance.new("UICorner"))
	corner_node19.CornerRadius = UDim.new(0, 0)
	corner_node19.Parent = node19
	node19.Parent = flow_node18
	table.insert(responsiveBindings, {
		parent = flow_node18,
		target = node19,
		update = function(parentSize)
			node19.Size = UDim2.new(0, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node19,
		target = corner_node19,
		update = function(parentSize)
			corner_node19.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node20 = Runtime.managed(Instance.new("TextButton"))
	node20.Name = "leaveButton"
	node20.Selectable = true
	node20.Text = "LEAVE"
	CollectionService:AddTag(node20, "LumlBase")
	CollectionService:AddTag(node20, "sample-button")
	CollectionService:AddTag(node20, "button-red")
	local flexItem_node20 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node20.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node20.GrowRatio = 1
	flexItem_node20.ShrinkRatio = 1
	flexItem_node20.Parent = node20
	node20.LayoutOrder = 2
	local corner_node20 = Runtime.managed(Instance.new("UICorner"))
	corner_node20.CornerRadius = UDim.new(0, 0)
	corner_node20.Parent = node20
	node20.Parent = flow_node18
	table.insert(responsiveBindings, {
		parent = flow_node18,
		target = node20,
		update = function(parentSize)
			node20.Size = UDim2.new(0, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node20,
		target = corner_node20,
		update = function(parentSize)
			corner_node20.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node21 = Runtime.managed(Instance.new("TextButton"))
	node21.Name = "lockedButton"
	node21.Selectable = false
	node21.Text = "LOCKED"
	CollectionService:AddTag(node21, "LumlBase")
	CollectionService:AddTag(node21, "sample-button")
	CollectionService:AddTag(node21, "button-locked")
	local flexItem_node21 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node21.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node21.GrowRatio = 1
	flexItem_node21.ShrinkRatio = 1
	flexItem_node21.Parent = node21
	node21.LayoutOrder = 3
	local corner_node21 = Runtime.managed(Instance.new("UICorner"))
	corner_node21.CornerRadius = UDim.new(0, 0)
	corner_node21.Parent = node21
	node21.Parent = flow_node18
	table.insert(responsiveBindings, {
		parent = flow_node18,
		target = node21,
		update = function(parentSize)
			node21.Size = UDim2.new(0, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node21,
		target = corner_node21,
		update = function(parentSize)
			corner_node21.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node22 = Runtime.managed(Instance.new("Frame"))
	node22.Name = "hudCard"
	node22.LayoutOrder = 2
	CollectionService:AddTag(node22, "LumlBase")
	CollectionService:AddTag(node22, "component-card")
	local flow_node22 = Runtime.managed(Instance.new("Frame"))
	flow_node22.Name = "__MochiFlow_node22"
	flow_node22.BackgroundTransparency = 1
	flow_node22.BorderSizePixel = 0
	flow_node22.Position = UDim2.new(0, 0, 0, 0)
	flow_node22.Size = UDim2.new(1, 0, 1, 0)
	flow_node22.Parent = node22
	local layout_node22 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node22.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node22.FillDirection = Enum.FillDirection.Vertical
	layout_node22.Wraps = false
	layout_node22.Padding = UDim.new(0, 0)
	layout_node22.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node22.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node22.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node22.Parent = flow_node22
	local padding_node22 = Runtime.managed(Instance.new("UIPadding"))
	padding_node22.PaddingTop = UDim.new(0, 0)
	padding_node22.PaddingRight = UDim.new(0, 0)
	padding_node22.PaddingBottom = UDim.new(0, 0)
	padding_node22.PaddingLeft = UDim.new(0, 0)
	padding_node22.Parent = node22
	local corner_node22 = Runtime.managed(Instance.new("UICorner"))
	corner_node22.CornerRadius = UDim.new(0, 0)
	corner_node22.Parent = node22
	node22.Parent = node10
	table.insert(responsiveBindings, {
		parent = node10,
		target = node22,
		update = function(parentSize)
			node22.Size = UDim2.new(1, 0, 270 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node22,
		target = layout_node22,
		update = function(parentSize)
			layout_node22.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node22,
		target = padding_node22,
		update = function(parentSize)
			padding_node22.PaddingTop = UDim.new(14 / parentSize.Y, 0)
			padding_node22.PaddingRight = UDim.new(14 / parentSize.X, 0)
			padding_node22.PaddingBottom = UDim.new(14 / parentSize.Y, 0)
			padding_node22.PaddingLeft = UDim.new(14 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node22,
		target = corner_node22,
		update = function(parentSize)
			corner_node22.CornerRadius = UDim.new(16 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node23 = Runtime.managed(Instance.new("TextLabel"))
	node23.Name = "text_23"
	node23.Text = "HUD bars and currency"
	CollectionService:AddTag(node23, "LumlBase")
	CollectionService:AddTag(node23, "card-title")
	node23.LayoutOrder = 1
	node23.Parent = flow_node22
	table.insert(responsiveBindings, {
		parent = flow_node22,
		target = node23,
		update = function(parentSize)
			node23.Size = UDim2.new(1, 0, 23 / parentSize.Y, 0)
		end,
	})

	local node24 = Runtime.managed(Instance.new("Frame"))
	node24.Name = "frame_24"
	CollectionService:AddTag(node24, "LumlBase")
	CollectionService:AddTag(node24, "card-body")
	CollectionService:AddTag(node24, "hud-body")
	local flow_node24 = Runtime.managed(Instance.new("Frame"))
	flow_node24.Name = "__MochiFlow_node24"
	flow_node24.BackgroundTransparency = 1
	flow_node24.BorderSizePixel = 0
	flow_node24.Position = UDim2.new(0, 0, 0, 0)
	flow_node24.Size = UDim2.new(1, 0, 1, 0)
	flow_node24.Parent = node24
	local layout_node24 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node24.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node24.FillDirection = Enum.FillDirection.Vertical
	layout_node24.Wraps = false
	layout_node24.Padding = UDim.new(0, 0)
	layout_node24.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node24.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node24.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node24.Parent = flow_node24
	local flexItem_node24 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node24.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node24.GrowRatio = 1
	flexItem_node24.ShrinkRatio = 1
	flexItem_node24.Parent = node24
	node24.LayoutOrder = 2
	node24.Parent = flow_node22
	table.insert(responsiveBindings, {
		parent = flow_node24,
		target = layout_node24,
		update = function(parentSize)
			layout_node24.Padding = UDim.new(9 / parentSize.Y, 0)
		end,
	})

	local node25 = Runtime.managed(Instance.new("Frame"))
	node25.Name = "frame_25"
	CollectionService:AddTag(node25, "LumlBase")
	CollectionService:AddTag(node25, "progress-bar")
	node25.LayoutOrder = 1
	local corner_node25 = Runtime.managed(Instance.new("UICorner"))
	corner_node25.CornerRadius = UDim.new(0, 0)
	corner_node25.Parent = node25
	node25.Parent = flow_node24
	table.insert(responsiveBindings, {
		parent = flow_node24,
		target = node25,
		update = function(parentSize)
			node25.Size = UDim2.new(1, 0, 30 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node25,
		target = corner_node25,
		update = function(parentSize)
			corner_node25.CornerRadius = UDim.new(99 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node26 = Runtime.managed(Instance.new("Frame"))
	node26.Name = "healthFill"
	CollectionService:AddTag(node26, "LumlBase")
	CollectionService:AddTag(node26, "progress-fill")
	CollectionService:AddTag(node26, "progress-health")
	local corner_node26 = Runtime.managed(Instance.new("UICorner"))
	corner_node26.CornerRadius = UDim.new(0, 0)
	corner_node26.Parent = node26
	node26.Parent = node25
	table.insert(responsiveBindings, {
		parent = node26,
		target = corner_node26,
		update = function(parentSize)
			corner_node26.CornerRadius = UDim.new(99 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node27 = Runtime.managed(Instance.new("TextLabel"))
	node27.Name = "healthValue"
	node27.Text = "75 / 100"
	CollectionService:AddTag(node27, "LumlBase")
	CollectionService:AddTag(node27, "progress-label")
	node27.Parent = node25

	local node28 = Runtime.managed(Instance.new("Frame"))
	node28.Name = "frame_28"
	CollectionService:AddTag(node28, "LumlBase")
	CollectionService:AddTag(node28, "progress-bar")
	node28.LayoutOrder = 2
	local corner_node28 = Runtime.managed(Instance.new("UICorner"))
	corner_node28.CornerRadius = UDim.new(0, 0)
	corner_node28.Parent = node28
	node28.Parent = flow_node24
	table.insert(responsiveBindings, {
		parent = flow_node24,
		target = node28,
		update = function(parentSize)
			node28.Size = UDim2.new(1, 0, 30 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node28,
		target = corner_node28,
		update = function(parentSize)
			corner_node28.CornerRadius = UDim.new(99 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node29 = Runtime.managed(Instance.new("Frame"))
	node29.Name = "frame_29"
	CollectionService:AddTag(node29, "LumlBase")
	CollectionService:AddTag(node29, "progress-fill")
	CollectionService:AddTag(node29, "progress-level")
	local corner_node29 = Runtime.managed(Instance.new("UICorner"))
	corner_node29.CornerRadius = UDim.new(0, 0)
	corner_node29.Parent = node29
	node29.Parent = node28
	table.insert(responsiveBindings, {
		parent = node29,
		target = corner_node29,
		update = function(parentSize)
			corner_node29.CornerRadius = UDim.new(99 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node30 = Runtime.managed(Instance.new("TextLabel"))
	node30.Name = "text_30"
	node30.Text = "LEVEL 7"
	CollectionService:AddTag(node30, "LumlBase")
	CollectionService:AddTag(node30, "progress-label")
	node30.Parent = node28

	local node31 = Runtime.managed(Instance.new("Frame"))
	node31.Name = "frame_31"
	CollectionService:AddTag(node31, "LumlBase")
	CollectionService:AddTag(node31, "hud-footer")
	local flow_node31 = Runtime.managed(Instance.new("Frame"))
	flow_node31.Name = "__MochiFlow_node31"
	flow_node31.BackgroundTransparency = 1
	flow_node31.BorderSizePixel = 0
	flow_node31.Position = UDim2.new(0, 0, 0, 0)
	flow_node31.Size = UDim2.new(1, 0, 1, 0)
	flow_node31.Parent = node31
	local layout_node31 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node31.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node31.FillDirection = Enum.FillDirection.Horizontal
	layout_node31.Wraps = false
	layout_node31.Padding = UDim.new(0, 0)
	layout_node31.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node31.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node31.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node31.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node31.Parent = flow_node31
	node31.LayoutOrder = 3
	node31.Parent = flow_node24
	table.insert(responsiveBindings, {
		parent = flow_node24,
		target = node31,
		update = function(parentSize)
			node31.Size = UDim2.new(1, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node31,
		target = layout_node31,
		update = function(parentSize)
			layout_node31.Padding = UDim.new(8 / parentSize.X, 0)
		end,
	})

	local node32 = Runtime.managed(Instance.new("Frame"))
	node32.Name = "frame_32"
	CollectionService:AddTag(node32, "LumlBase")
	CollectionService:AddTag(node32, "coin-pill")
	local flow_node32 = Runtime.managed(Instance.new("Frame"))
	flow_node32.Name = "__MochiFlow_node32"
	flow_node32.BackgroundTransparency = 1
	flow_node32.BorderSizePixel = 0
	flow_node32.Position = UDim2.new(0, 0, 0, 0)
	flow_node32.Size = UDim2.new(1, 0, 1, 0)
	flow_node32.Parent = node32
	local layout_node32 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node32.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node32.FillDirection = Enum.FillDirection.Horizontal
	layout_node32.Wraps = false
	layout_node32.Padding = UDim.new(0, 0)
	layout_node32.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node32.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node32.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node32.Parent = flow_node32
	node32.LayoutOrder = 1
	local padding_node32 = Runtime.managed(Instance.new("UIPadding"))
	padding_node32.PaddingTop = UDim.new(0, 0)
	padding_node32.PaddingRight = UDim.new(0, 0)
	padding_node32.PaddingBottom = UDim.new(0, 0)
	padding_node32.PaddingLeft = UDim.new(0, 0)
	padding_node32.Parent = node32
	local corner_node32 = Runtime.managed(Instance.new("UICorner"))
	corner_node32.CornerRadius = UDim.new(0, 0)
	corner_node32.Parent = node32
	node32.Parent = flow_node31
	table.insert(responsiveBindings, {
		parent = flow_node31,
		target = node32,
		update = function(parentSize)
			node32.Size = UDim2.new(130 / parentSize.X, 0, 36 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node32,
		target = layout_node32,
		update = function(parentSize)
			layout_node32.Padding = UDim.new(7 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node32,
		target = padding_node32,
		update = function(parentSize)
			padding_node32.PaddingTop = UDim.new(3 / parentSize.Y, 0)
			padding_node32.PaddingRight = UDim.new(10 / parentSize.X, 0)
			padding_node32.PaddingBottom = UDim.new(3 / parentSize.Y, 0)
			padding_node32.PaddingLeft = UDim.new(4 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node32,
		target = corner_node32,
		update = function(parentSize)
			corner_node32.CornerRadius = UDim.new(99 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node33 = Runtime.managed(Instance.new("Frame"))
	node33.Name = "frame_33"
	CollectionService:AddTag(node33, "LumlBase")
	CollectionService:AddTag(node33, "coin-icon")
	local flow_node33 = Runtime.managed(Instance.new("Frame"))
	flow_node33.Name = "__MochiFlow_node33"
	flow_node33.BackgroundTransparency = 1
	flow_node33.BorderSizePixel = 0
	flow_node33.Position = UDim2.new(0, 0, 0, 0)
	flow_node33.Size = UDim2.new(1, 0, 1, 0)
	flow_node33.Parent = node33
	local layout_node33 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node33.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node33.FillDirection = Enum.FillDirection.Horizontal
	layout_node33.Wraps = false
	layout_node33.Padding = UDim.new(0, 0)
	layout_node33.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node33.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node33.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node33.Parent = flow_node33
	node33.LayoutOrder = 1
	local corner_node33 = Runtime.managed(Instance.new("UICorner"))
	corner_node33.CornerRadius = UDim.new(0, 0)
	corner_node33.Parent = node33
	node33.Parent = flow_node32
	table.insert(responsiveBindings, {
		parent = flow_node32,
		target = node33,
		update = function(parentSize)
			node33.Size = UDim2.new(24 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node33,
		target = corner_node33,
		update = function(parentSize)
			corner_node33.CornerRadius = UDim.new(99 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node34 = Runtime.managed(Instance.new("TextLabel"))
	node34.Name = "text_34"
	node34.Text = "C"
	CollectionService:AddTag(node34, "LumlBase")
	CollectionService:AddTag(node34, "coin-icon-label")
	node34.LayoutOrder = 1
	node34.Parent = flow_node33
	table.insert(responsiveBindings, {
		parent = flow_node33,
		target = node34,
		update = function(parentSize)
			node34.Size = UDim2.new(1, 0, 16 / parentSize.Y, 0)
		end,
	})

	local node35 = Runtime.managed(Instance.new("TextLabel"))
	node35.Name = "text_35"
	node35.Text = "12,450"
	CollectionService:AddTag(node35, "LumlBase")
	CollectionService:AddTag(node35, "coin-value")
	node35.LayoutOrder = 2
	node35.Parent = flow_node32
	table.insert(responsiveBindings, {
		parent = flow_node32,
		target = node35,
		update = function(parentSize)
			node35.Size = UDim2.new(74 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})

	local node36 = Runtime.managed(Instance.new("TextButton"))
	node36.Name = "hitButton"
	node36.Selectable = true
	node36.Text = "TAKE DAMAGE"
	CollectionService:AddTag(node36, "LumlBase")
	CollectionService:AddTag(node36, "compact-button")
	CollectionService:AddTag(node36, "button-red")
	node36.LayoutOrder = 2
	local corner_node36 = Runtime.managed(Instance.new("UICorner"))
	corner_node36.CornerRadius = UDim.new(0, 0)
	corner_node36.Parent = node36
	node36.Parent = flow_node31
	table.insert(responsiveBindings, {
		parent = flow_node31,
		target = node36,
		update = function(parentSize)
			node36.Size = UDim2.new(132 / parentSize.X, 0, 36 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node36,
		target = corner_node36,
		update = function(parentSize)
			corner_node36.CornerRadius = UDim.new(11 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node37 = Runtime.managed(Instance.new("Frame"))
	node37.Name = "inventoryCard"
	node37.LayoutOrder = 3
	CollectionService:AddTag(node37, "LumlBase")
	CollectionService:AddTag(node37, "component-card")
	local flow_node37 = Runtime.managed(Instance.new("Frame"))
	flow_node37.Name = "__MochiFlow_node37"
	flow_node37.BackgroundTransparency = 1
	flow_node37.BorderSizePixel = 0
	flow_node37.Position = UDim2.new(0, 0, 0, 0)
	flow_node37.Size = UDim2.new(1, 0, 1, 0)
	flow_node37.Parent = node37
	local layout_node37 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node37.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node37.FillDirection = Enum.FillDirection.Vertical
	layout_node37.Wraps = false
	layout_node37.Padding = UDim.new(0, 0)
	layout_node37.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node37.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node37.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node37.Parent = flow_node37
	local padding_node37 = Runtime.managed(Instance.new("UIPadding"))
	padding_node37.PaddingTop = UDim.new(0, 0)
	padding_node37.PaddingRight = UDim.new(0, 0)
	padding_node37.PaddingBottom = UDim.new(0, 0)
	padding_node37.PaddingLeft = UDim.new(0, 0)
	padding_node37.Parent = node37
	local corner_node37 = Runtime.managed(Instance.new("UICorner"))
	corner_node37.CornerRadius = UDim.new(0, 0)
	corner_node37.Parent = node37
	node37.Parent = node10
	table.insert(responsiveBindings, {
		parent = node10,
		target = node37,
		update = function(parentSize)
			node37.Size = UDim2.new(1, 0, 270 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node37,
		target = layout_node37,
		update = function(parentSize)
			layout_node37.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node37,
		target = padding_node37,
		update = function(parentSize)
			padding_node37.PaddingTop = UDim.new(14 / parentSize.Y, 0)
			padding_node37.PaddingRight = UDim.new(14 / parentSize.X, 0)
			padding_node37.PaddingBottom = UDim.new(14 / parentSize.Y, 0)
			padding_node37.PaddingLeft = UDim.new(14 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node37,
		target = corner_node37,
		update = function(parentSize)
			corner_node37.CornerRadius = UDim.new(16 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node38 = Runtime.managed(Instance.new("TextLabel"))
	node38.Name = "text_38"
	node38.Text = "Inventory slots"
	CollectionService:AddTag(node38, "LumlBase")
	CollectionService:AddTag(node38, "card-title")
	node38.LayoutOrder = 1
	node38.Parent = flow_node37
	table.insert(responsiveBindings, {
		parent = flow_node37,
		target = node38,
		update = function(parentSize)
			node38.Size = UDim2.new(1, 0, 23 / parentSize.Y, 0)
		end,
	})

	local node39 = Runtime.managed(Instance.new("Frame"))
	node39.Name = "frame_39"
	CollectionService:AddTag(node39, "LumlBase")
	CollectionService:AddTag(node39, "card-body")
	CollectionService:AddTag(node39, "inventory-body")
	local flow_node39 = Runtime.managed(Instance.new("Frame"))
	flow_node39.Name = "__MochiFlow_node39"
	flow_node39.BackgroundTransparency = 1
	flow_node39.BorderSizePixel = 0
	flow_node39.Position = UDim2.new(0, 0, 0, 0)
	flow_node39.Size = UDim2.new(1, 0, 1, 0)
	flow_node39.Parent = node39
	local layout_node39 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node39.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node39.FillDirection = Enum.FillDirection.Vertical
	layout_node39.Wraps = false
	layout_node39.Padding = UDim.new(0, 0)
	layout_node39.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node39.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node39.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node39.Parent = flow_node39
	local flexItem_node39 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node39.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node39.GrowRatio = 1
	flexItem_node39.ShrinkRatio = 1
	flexItem_node39.Parent = node39
	node39.LayoutOrder = 2
	node39.Parent = flow_node37

	local node40 = Runtime.managed(Instance.new("Frame"))
	node40.Name = "inventoryGrid"
	CollectionService:AddTag(node40, "LumlBase")
	CollectionService:AddTag(node40, "inventory-grid")
	node40.LayoutOrder = 1
	node40.Parent = flow_node39

	local node41 = Runtime.managed(Instance.new("UIGridLayout"))
	node41.Name = "inventoryLayout"
	node41.FillDirection = Enum.FillDirection.Horizontal
	node41.HorizontalAlignment = Enum.HorizontalAlignment.Left
	node41.VerticalAlignment = Enum.VerticalAlignment.Top
	node41.SortOrder = Enum.SortOrder.LayoutOrder
	node41.Parent = node40

	local node42 = Runtime.managed(Instance.new("TextButton"))
	node42.Name = "slotSword"
	node42.Selectable = true
	node42.Text = "S"
	CollectionService:AddTag(node42, "LumlBase")
	CollectionService:AddTag(node42, "inventory-slot")
	CollectionService:AddTag(node42, "inventory-slot-selected")
	local corner_node42 = Runtime.managed(Instance.new("UICorner"))
	corner_node42.CornerRadius = UDim.new(0, 0)
	corner_node42.Parent = node42
	node42.Parent = node40
	table.insert(responsiveBindings, {
		parent = node40,
		target = node42,
		update = function(parentSize)
			node42.Size = UDim2.new(64 / parentSize.X, 0, 60 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node42,
		target = corner_node42,
		update = function(parentSize)
			corner_node42.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node43 = Runtime.managed(Instance.new("TextButton"))
	node43.Name = "slotShield"
	node43.Selectable = true
	node43.Text = "H"
	CollectionService:AddTag(node43, "LumlBase")
	CollectionService:AddTag(node43, "inventory-slot")
	local corner_node43 = Runtime.managed(Instance.new("UICorner"))
	corner_node43.CornerRadius = UDim.new(0, 0)
	corner_node43.Parent = node43
	node43.Parent = node40
	table.insert(responsiveBindings, {
		parent = node40,
		target = node43,
		update = function(parentSize)
			node43.Size = UDim2.new(64 / parentSize.X, 0, 60 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node43,
		target = corner_node43,
		update = function(parentSize)
			corner_node43.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node44 = Runtime.managed(Instance.new("TextButton"))
	node44.Name = "slotPotion"
	node44.Selectable = true
	node44.Text = "P x5"
	CollectionService:AddTag(node44, "LumlBase")
	CollectionService:AddTag(node44, "inventory-slot")
	local corner_node44 = Runtime.managed(Instance.new("UICorner"))
	corner_node44.CornerRadius = UDim.new(0, 0)
	corner_node44.Parent = node44
	node44.Parent = node40
	table.insert(responsiveBindings, {
		parent = node40,
		target = node44,
		update = function(parentSize)
			node44.Size = UDim2.new(64 / parentSize.X, 0, 60 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node44,
		target = corner_node44,
		update = function(parentSize)
			corner_node44.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node45 = Runtime.managed(Instance.new("TextButton"))
	node45.Name = "slotKey"
	node45.Selectable = true
	node45.Text = "K"
	CollectionService:AddTag(node45, "LumlBase")
	CollectionService:AddTag(node45, "inventory-slot")
	local corner_node45 = Runtime.managed(Instance.new("UICorner"))
	corner_node45.CornerRadius = UDim.new(0, 0)
	corner_node45.Parent = node45
	node45.Parent = node40
	table.insert(responsiveBindings, {
		parent = node40,
		target = node45,
		update = function(parentSize)
			node45.Size = UDim2.new(64 / parentSize.X, 0, 60 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node45,
		target = corner_node45,
		update = function(parentSize)
			corner_node45.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node46 = Runtime.managed(Instance.new("TextButton"))
	node46.Name = "slotApple"
	node46.Selectable = true
	node46.Text = "A x12"
	CollectionService:AddTag(node46, "LumlBase")
	CollectionService:AddTag(node46, "inventory-slot")
	local corner_node46 = Runtime.managed(Instance.new("UICorner"))
	corner_node46.CornerRadius = UDim.new(0, 0)
	corner_node46.Parent = node46
	node46.Parent = node40
	table.insert(responsiveBindings, {
		parent = node40,
		target = node46,
		update = function(parentSize)
			node46.Size = UDim2.new(64 / parentSize.X, 0, 60 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node46,
		target = corner_node46,
		update = function(parentSize)
			corner_node46.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node47 = Runtime.managed(Instance.new("TextButton"))
	node47.Name = "slotEmptyOne"
	node47.Selectable = true
	node47.Text = "EMPTY"
	CollectionService:AddTag(node47, "LumlBase")
	CollectionService:AddTag(node47, "inventory-slot")
	CollectionService:AddTag(node47, "inventory-slot-empty")
	local corner_node47 = Runtime.managed(Instance.new("UICorner"))
	corner_node47.CornerRadius = UDim.new(0, 0)
	corner_node47.Parent = node47
	node47.Parent = node40
	table.insert(responsiveBindings, {
		parent = node40,
		target = node47,
		update = function(parentSize)
			node47.Size = UDim2.new(64 / parentSize.X, 0, 60 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node47,
		target = corner_node47,
		update = function(parentSize)
			corner_node47.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node48 = Runtime.managed(Instance.new("TextButton"))
	node48.Name = "slotEmptyTwo"
	node48.Selectable = true
	node48.Text = "EMPTY"
	CollectionService:AddTag(node48, "LumlBase")
	CollectionService:AddTag(node48, "inventory-slot")
	CollectionService:AddTag(node48, "inventory-slot-empty")
	local corner_node48 = Runtime.managed(Instance.new("UICorner"))
	corner_node48.CornerRadius = UDim.new(0, 0)
	corner_node48.Parent = node48
	node48.Parent = node40
	table.insert(responsiveBindings, {
		parent = node40,
		target = node48,
		update = function(parentSize)
			node48.Size = UDim2.new(64 / parentSize.X, 0, 60 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node48,
		target = corner_node48,
		update = function(parentSize)
			corner_node48.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node49 = Runtime.managed(Instance.new("TextButton"))
	node49.Name = "slotEmptyThree"
	node49.Selectable = true
	node49.Text = "EMPTY"
	CollectionService:AddTag(node49, "LumlBase")
	CollectionService:AddTag(node49, "inventory-slot")
	CollectionService:AddTag(node49, "inventory-slot-empty")
	local corner_node49 = Runtime.managed(Instance.new("UICorner"))
	corner_node49.CornerRadius = UDim.new(0, 0)
	corner_node49.Parent = node49
	node49.Parent = node40
	table.insert(responsiveBindings, {
		parent = node40,
		target = node49,
		update = function(parentSize)
			node49.Size = UDim2.new(64 / parentSize.X, 0, 60 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node49,
		target = corner_node49,
		update = function(parentSize)
			corner_node49.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node50 = Runtime.managed(Instance.new("Frame"))
	node50.Name = "shopCard"
	node50.LayoutOrder = 4
	CollectionService:AddTag(node50, "LumlBase")
	CollectionService:AddTag(node50, "component-card")
	local flow_node50 = Runtime.managed(Instance.new("Frame"))
	flow_node50.Name = "__MochiFlow_node50"
	flow_node50.BackgroundTransparency = 1
	flow_node50.BorderSizePixel = 0
	flow_node50.Position = UDim2.new(0, 0, 0, 0)
	flow_node50.Size = UDim2.new(1, 0, 1, 0)
	flow_node50.Parent = node50
	local layout_node50 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node50.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node50.FillDirection = Enum.FillDirection.Vertical
	layout_node50.Wraps = false
	layout_node50.Padding = UDim.new(0, 0)
	layout_node50.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node50.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node50.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node50.Parent = flow_node50
	local padding_node50 = Runtime.managed(Instance.new("UIPadding"))
	padding_node50.PaddingTop = UDim.new(0, 0)
	padding_node50.PaddingRight = UDim.new(0, 0)
	padding_node50.PaddingBottom = UDim.new(0, 0)
	padding_node50.PaddingLeft = UDim.new(0, 0)
	padding_node50.Parent = node50
	local corner_node50 = Runtime.managed(Instance.new("UICorner"))
	corner_node50.CornerRadius = UDim.new(0, 0)
	corner_node50.Parent = node50
	node50.Parent = node10
	table.insert(responsiveBindings, {
		parent = node10,
		target = node50,
		update = function(parentSize)
			node50.Size = UDim2.new(1, 0, 270 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node50,
		target = layout_node50,
		update = function(parentSize)
			layout_node50.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node50,
		target = padding_node50,
		update = function(parentSize)
			padding_node50.PaddingTop = UDim.new(14 / parentSize.Y, 0)
			padding_node50.PaddingRight = UDim.new(14 / parentSize.X, 0)
			padding_node50.PaddingBottom = UDim.new(14 / parentSize.Y, 0)
			padding_node50.PaddingLeft = UDim.new(14 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node50,
		target = corner_node50,
		update = function(parentSize)
			corner_node50.CornerRadius = UDim.new(16 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node51 = Runtime.managed(Instance.new("TextLabel"))
	node51.Name = "text_51"
	node51.Text = "Shop card"
	CollectionService:AddTag(node51, "LumlBase")
	CollectionService:AddTag(node51, "card-title")
	node51.LayoutOrder = 1
	node51.Parent = flow_node50
	table.insert(responsiveBindings, {
		parent = flow_node50,
		target = node51,
		update = function(parentSize)
			node51.Size = UDim2.new(1, 0, 23 / parentSize.Y, 0)
		end,
	})

	local node52 = Runtime.managed(Instance.new("Frame"))
	node52.Name = "frame_52"
	CollectionService:AddTag(node52, "LumlBase")
	CollectionService:AddTag(node52, "card-body")
	CollectionService:AddTag(node52, "shop-body")
	local flow_node52 = Runtime.managed(Instance.new("Frame"))
	flow_node52.Name = "__MochiFlow_node52"
	flow_node52.BackgroundTransparency = 1
	flow_node52.BorderSizePixel = 0
	flow_node52.Position = UDim2.new(0, 0, 0, 0)
	flow_node52.Size = UDim2.new(1, 0, 1, 0)
	flow_node52.Parent = node52
	local layout_node52 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node52.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node52.FillDirection = Enum.FillDirection.Vertical
	layout_node52.Wraps = false
	layout_node52.Padding = UDim.new(0, 0)
	layout_node52.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node52.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node52.VerticalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node52.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node52.Parent = flow_node52
	local flexItem_node52 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node52.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node52.GrowRatio = 1
	flexItem_node52.ShrinkRatio = 1
	flexItem_node52.Parent = node52
	node52.LayoutOrder = 2
	node52.Parent = flow_node50
	table.insert(responsiveBindings, {
		parent = flow_node52,
		target = layout_node52,
		update = function(parentSize)
			layout_node52.Padding = UDim.new(7 / parentSize.Y, 0)
		end,
	})

	local node53 = Runtime.managed(Instance.new("Frame"))
	node53.Name = "frame_53"
	CollectionService:AddTag(node53, "LumlBase")
	CollectionService:AddTag(node53, "pet-art")
	local flow_node53 = Runtime.managed(Instance.new("Frame"))
	flow_node53.Name = "__MochiFlow_node53"
	flow_node53.BackgroundTransparency = 1
	flow_node53.BorderSizePixel = 0
	flow_node53.Position = UDim2.new(0, 0, 0, 0)
	flow_node53.Size = UDim2.new(1, 0, 1, 0)
	flow_node53.Parent = node53
	local layout_node53 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node53.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node53.FillDirection = Enum.FillDirection.Vertical
	layout_node53.Wraps = false
	layout_node53.Padding = UDim.new(0, 0)
	layout_node53.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node53.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node53.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node53.Parent = flow_node53
	node53.LayoutOrder = 1
	local corner_node53 = Runtime.managed(Instance.new("UICorner"))
	corner_node53.CornerRadius = UDim.new(0, 0)
	corner_node53.Parent = node53
	node53.Parent = flow_node52
	table.insert(responsiveBindings, {
		parent = flow_node52,
		target = node53,
		update = function(parentSize)
			node53.Size = UDim2.new(1, 0, 92 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node53,
		target = layout_node53,
		update = function(parentSize)
			layout_node53.Padding = UDim.new(4 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node53,
		target = corner_node53,
		update = function(parentSize)
			corner_node53.CornerRadius = UDim.new(14 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node54 = Runtime.managed(Instance.new("TextLabel"))
	node54.Name = "text_54"
	node54.Text = "RARE PET"
	CollectionService:AddTag(node54, "LumlBase")
	CollectionService:AddTag(node54, "pet-art-kicker")
	node54.LayoutOrder = 1
	node54.Parent = flow_node53
	table.insert(responsiveBindings, {
		parent = flow_node53,
		target = node54,
		update = function(parentSize)
			node54.Size = UDim2.new(1, 0, 15 / parentSize.Y, 0)
		end,
	})

	local node55 = Runtime.managed(Instance.new("TextLabel"))
	node55.Name = "text_55"
	node55.Text = "BABY DRAGON"
	CollectionService:AddTag(node55, "LumlBase")
	CollectionService:AddTag(node55, "pet-art-title")
	node55.LayoutOrder = 2
	node55.Parent = flow_node53
	table.insert(responsiveBindings, {
		parent = flow_node53,
		target = node55,
		update = function(parentSize)
			node55.Size = UDim2.new(1, 0, 22 / parentSize.Y, 0)
		end,
	})

	local node56 = Runtime.managed(Instance.new("TextLabel"))
	node56.Name = "text_56"
	node56.Text = "A tiny, brave companion."
	CollectionService:AddTag(node56, "LumlBase")
	CollectionService:AddTag(node56, "shop-description")
	node56.LayoutOrder = 2
	node56.Parent = flow_node52
	table.insert(responsiveBindings, {
		parent = flow_node52,
		target = node56,
		update = function(parentSize)
			node56.Size = UDim2.new(1, 0, 20 / parentSize.Y, 0)
		end,
	})

	local node57 = Runtime.managed(Instance.new("TextButton"))
	node57.Name = "shopBuyButton"
	node57.Selectable = true
	node57.Text = "BUY FOR 500"
	CollectionService:AddTag(node57, "LumlBase")
	CollectionService:AddTag(node57, "sample-button")
	CollectionService:AddTag(node57, "button-primary")
	local flexItem_node57 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node57.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node57.GrowRatio = 1
	flexItem_node57.ShrinkRatio = 1
	flexItem_node57.Parent = node57
	node57.LayoutOrder = 3
	local corner_node57 = Runtime.managed(Instance.new("UICorner"))
	corner_node57.CornerRadius = UDim.new(0, 0)
	corner_node57.Parent = node57
	node57.Parent = flow_node52
	table.insert(responsiveBindings, {
		parent = flow_node52,
		target = node57,
		update = function(parentSize)
			node57.Size = UDim2.new(0, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node57,
		target = corner_node57,
		update = function(parentSize)
			corner_node57.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node58 = Runtime.managed(Instance.new("Frame"))
	node58.Name = "settingsCard"
	node58.LayoutOrder = 5
	CollectionService:AddTag(node58, "LumlBase")
	CollectionService:AddTag(node58, "component-card")
	local flow_node58 = Runtime.managed(Instance.new("Frame"))
	flow_node58.Name = "__MochiFlow_node58"
	flow_node58.BackgroundTransparency = 1
	flow_node58.BorderSizePixel = 0
	flow_node58.Position = UDim2.new(0, 0, 0, 0)
	flow_node58.Size = UDim2.new(1, 0, 1, 0)
	flow_node58.Parent = node58
	local layout_node58 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node58.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node58.FillDirection = Enum.FillDirection.Vertical
	layout_node58.Wraps = false
	layout_node58.Padding = UDim.new(0, 0)
	layout_node58.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node58.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node58.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node58.Parent = flow_node58
	local padding_node58 = Runtime.managed(Instance.new("UIPadding"))
	padding_node58.PaddingTop = UDim.new(0, 0)
	padding_node58.PaddingRight = UDim.new(0, 0)
	padding_node58.PaddingBottom = UDim.new(0, 0)
	padding_node58.PaddingLeft = UDim.new(0, 0)
	padding_node58.Parent = node58
	local corner_node58 = Runtime.managed(Instance.new("UICorner"))
	corner_node58.CornerRadius = UDim.new(0, 0)
	corner_node58.Parent = node58
	node58.Parent = node10
	table.insert(responsiveBindings, {
		parent = node10,
		target = node58,
		update = function(parentSize)
			node58.Size = UDim2.new(1, 0, 270 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node58,
		target = layout_node58,
		update = function(parentSize)
			layout_node58.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node58,
		target = padding_node58,
		update = function(parentSize)
			padding_node58.PaddingTop = UDim.new(14 / parentSize.Y, 0)
			padding_node58.PaddingRight = UDim.new(14 / parentSize.X, 0)
			padding_node58.PaddingBottom = UDim.new(14 / parentSize.Y, 0)
			padding_node58.PaddingLeft = UDim.new(14 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node58,
		target = corner_node58,
		update = function(parentSize)
			corner_node58.CornerRadius = UDim.new(16 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node59 = Runtime.managed(Instance.new("TextLabel"))
	node59.Name = "text_59"
	node59.Text = "Inputs and settings"
	CollectionService:AddTag(node59, "LumlBase")
	CollectionService:AddTag(node59, "card-title")
	node59.LayoutOrder = 1
	node59.Parent = flow_node58
	table.insert(responsiveBindings, {
		parent = flow_node58,
		target = node59,
		update = function(parentSize)
			node59.Size = UDim2.new(1, 0, 23 / parentSize.Y, 0)
		end,
	})

	local node60 = Runtime.managed(Instance.new("Frame"))
	node60.Name = "frame_60"
	CollectionService:AddTag(node60, "LumlBase")
	CollectionService:AddTag(node60, "card-body")
	CollectionService:AddTag(node60, "settings-body")
	local flow_node60 = Runtime.managed(Instance.new("Frame"))
	flow_node60.Name = "__MochiFlow_node60"
	flow_node60.BackgroundTransparency = 1
	flow_node60.BorderSizePixel = 0
	flow_node60.Position = UDim2.new(0, 0, 0, 0)
	flow_node60.Size = UDim2.new(1, 0, 1, 0)
	flow_node60.Parent = node60
	local layout_node60 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node60.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node60.FillDirection = Enum.FillDirection.Vertical
	layout_node60.Wraps = false
	layout_node60.Padding = UDim.new(0, 0)
	layout_node60.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node60.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node60.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node60.Parent = flow_node60
	local flexItem_node60 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node60.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node60.GrowRatio = 1
	flexItem_node60.ShrinkRatio = 1
	flexItem_node60.Parent = node60
	node60.LayoutOrder = 2
	node60.Parent = flow_node58
	table.insert(responsiveBindings, {
		parent = flow_node60,
		target = layout_node60,
		update = function(parentSize)
			layout_node60.Padding = UDim.new(8 / parentSize.Y, 0)
		end,
	})

	local node61 = Runtime.managed(Instance.new("TextBox"))
	node61.Name = "sampleInput"
	node61.TextEditable = true
	node61.ClearTextOnFocus = false
	CollectionService:AddTag(node61, "LumlBase")
	CollectionService:AddTag(node61, "code-input")
	node61.LayoutOrder = 1
	local padding_node61 = Runtime.managed(Instance.new("UIPadding"))
	padding_node61.PaddingTop = UDim.new(0, 0)
	padding_node61.PaddingRight = UDim.new(0, 0)
	padding_node61.PaddingBottom = UDim.new(0, 0)
	padding_node61.PaddingLeft = UDim.new(0, 0)
	padding_node61.Parent = node61
	local corner_node61 = Runtime.managed(Instance.new("UICorner"))
	corner_node61.CornerRadius = UDim.new(0, 0)
	corner_node61.Parent = node61
	node61.Parent = flow_node60
	table.insert(responsiveBindings, {
		parent = flow_node60,
		target = node61,
		update = function(parentSize)
			node61.Size = UDim2.new(1, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node61,
		target = padding_node61,
		update = function(parentSize)
			padding_node61.PaddingTop = UDim.new(8 / parentSize.Y, 0)
			padding_node61.PaddingRight = UDim.new(12 / parentSize.X, 0)
			padding_node61.PaddingBottom = UDim.new(8 / parentSize.Y, 0)
			padding_node61.PaddingLeft = UDim.new(12 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node61,
		target = corner_node61,
		update = function(parentSize)
			corner_node61.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node62 = Runtime.managed(Instance.new("Frame"))
	node62.Name = "frame_62"
	CollectionService:AddTag(node62, "LumlBase")
	CollectionService:AddTag(node62, "setting-row")
	local flow_node62 = Runtime.managed(Instance.new("Frame"))
	flow_node62.Name = "__MochiFlow_node62"
	flow_node62.BackgroundTransparency = 1
	flow_node62.BorderSizePixel = 0
	flow_node62.Position = UDim2.new(0, 0, 0, 0)
	flow_node62.Size = UDim2.new(1, 0, 1, 0)
	flow_node62.Parent = node62
	local layout_node62 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node62.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node62.FillDirection = Enum.FillDirection.Horizontal
	layout_node62.Wraps = false
	layout_node62.Padding = UDim.new(0, 0)
	layout_node62.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node62.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node62.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node62.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node62.Parent = flow_node62
	node62.LayoutOrder = 2
	node62.Parent = flow_node60
	table.insert(responsiveBindings, {
		parent = flow_node60,
		target = node62,
		update = function(parentSize)
			node62.Size = UDim2.new(1, 0, 34 / parentSize.Y, 0)
		end,
	})

	local node63 = Runtime.managed(Instance.new("TextLabel"))
	node63.Name = "text_63"
	node63.Text = "Music"
	CollectionService:AddTag(node63, "LumlBase")
	CollectionService:AddTag(node63, "setting-label")
	local flexItem_node63 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node63.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node63.GrowRatio = 1
	flexItem_node63.ShrinkRatio = 1
	flexItem_node63.Parent = node63
	node63.LayoutOrder = 1
	node63.Parent = flow_node62
	table.insert(responsiveBindings, {
		parent = flow_node62,
		target = node63,
		update = function(parentSize)
			node63.Size = UDim2.new(0, 0, 20 / parentSize.Y, 0)
		end,
	})

	local node64 = Runtime.managed(Instance.new("TextButton"))
	node64.Name = "musicToggle"
	node64.Selectable = true
	node64.Text = "ON"
	CollectionService:AddTag(node64, "LumlBase")
	CollectionService:AddTag(node64, "setting-toggle")
	CollectionService:AddTag(node64, "setting-toggle-on")
	node64.LayoutOrder = 2
	local corner_node64 = Runtime.managed(Instance.new("UICorner"))
	corner_node64.CornerRadius = UDim.new(0, 0)
	corner_node64.Parent = node64
	node64.Parent = flow_node62
	table.insert(responsiveBindings, {
		parent = flow_node62,
		target = node64,
		update = function(parentSize)
			node64.Size = UDim2.new(68 / parentSize.X, 0, 32 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node64,
		target = corner_node64,
		update = function(parentSize)
			corner_node64.CornerRadius = UDim.new(99 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node65 = Runtime.managed(Instance.new("Frame"))
	node65.Name = "frame_65"
	CollectionService:AddTag(node65, "LumlBase")
	CollectionService:AddTag(node65, "setting-row")
	local flow_node65 = Runtime.managed(Instance.new("Frame"))
	flow_node65.Name = "__MochiFlow_node65"
	flow_node65.BackgroundTransparency = 1
	flow_node65.BorderSizePixel = 0
	flow_node65.Position = UDim2.new(0, 0, 0, 0)
	flow_node65.Size = UDim2.new(1, 0, 1, 0)
	flow_node65.Parent = node65
	local layout_node65 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node65.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node65.FillDirection = Enum.FillDirection.Horizontal
	layout_node65.Wraps = false
	layout_node65.Padding = UDim.new(0, 0)
	layout_node65.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node65.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node65.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node65.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node65.Parent = flow_node65
	node65.LayoutOrder = 3
	node65.Parent = flow_node60
	table.insert(responsiveBindings, {
		parent = flow_node60,
		target = node65,
		update = function(parentSize)
			node65.Size = UDim2.new(1, 0, 34 / parentSize.Y, 0)
		end,
	})

	local node66 = Runtime.managed(Instance.new("TextLabel"))
	node66.Name = "text_66"
	node66.Text = "Sound effects"
	CollectionService:AddTag(node66, "LumlBase")
	CollectionService:AddTag(node66, "setting-label")
	local flexItem_node66 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node66.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node66.GrowRatio = 1
	flexItem_node66.ShrinkRatio = 1
	flexItem_node66.Parent = node66
	node66.LayoutOrder = 1
	node66.Parent = flow_node65
	table.insert(responsiveBindings, {
		parent = flow_node65,
		target = node66,
		update = function(parentSize)
			node66.Size = UDim2.new(0, 0, 20 / parentSize.Y, 0)
		end,
	})

	local node67 = Runtime.managed(Instance.new("TextButton"))
	node67.Name = "soundToggle"
	node67.Selectable = true
	node67.Text = "OFF"
	CollectionService:AddTag(node67, "LumlBase")
	CollectionService:AddTag(node67, "setting-toggle")
	node67.LayoutOrder = 2
	local corner_node67 = Runtime.managed(Instance.new("UICorner"))
	corner_node67.CornerRadius = UDim.new(0, 0)
	corner_node67.Parent = node67
	node67.Parent = flow_node65
	table.insert(responsiveBindings, {
		parent = flow_node65,
		target = node67,
		update = function(parentSize)
			node67.Size = UDim2.new(68 / parentSize.X, 0, 32 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node67,
		target = corner_node67,
		update = function(parentSize)
			corner_node67.CornerRadius = UDim.new(99 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node68 = Runtime.managed(Instance.new("Frame"))
	node68.Name = "tabsCard"
	node68.LayoutOrder = 6
	CollectionService:AddTag(node68, "LumlBase")
	CollectionService:AddTag(node68, "component-card")
	local flow_node68 = Runtime.managed(Instance.new("Frame"))
	flow_node68.Name = "__MochiFlow_node68"
	flow_node68.BackgroundTransparency = 1
	flow_node68.BorderSizePixel = 0
	flow_node68.Position = UDim2.new(0, 0, 0, 0)
	flow_node68.Size = UDim2.new(1, 0, 1, 0)
	flow_node68.Parent = node68
	local layout_node68 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node68.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node68.FillDirection = Enum.FillDirection.Vertical
	layout_node68.Wraps = false
	layout_node68.Padding = UDim.new(0, 0)
	layout_node68.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node68.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node68.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node68.Parent = flow_node68
	local padding_node68 = Runtime.managed(Instance.new("UIPadding"))
	padding_node68.PaddingTop = UDim.new(0, 0)
	padding_node68.PaddingRight = UDim.new(0, 0)
	padding_node68.PaddingBottom = UDim.new(0, 0)
	padding_node68.PaddingLeft = UDim.new(0, 0)
	padding_node68.Parent = node68
	local corner_node68 = Runtime.managed(Instance.new("UICorner"))
	corner_node68.CornerRadius = UDim.new(0, 0)
	corner_node68.Parent = node68
	node68.Parent = node10
	table.insert(responsiveBindings, {
		parent = node10,
		target = node68,
		update = function(parentSize)
			node68.Size = UDim2.new(1, 0, 270 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node68,
		target = layout_node68,
		update = function(parentSize)
			layout_node68.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node68,
		target = padding_node68,
		update = function(parentSize)
			padding_node68.PaddingTop = UDim.new(14 / parentSize.Y, 0)
			padding_node68.PaddingRight = UDim.new(14 / parentSize.X, 0)
			padding_node68.PaddingBottom = UDim.new(14 / parentSize.Y, 0)
			padding_node68.PaddingLeft = UDim.new(14 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node68,
		target = corner_node68,
		update = function(parentSize)
			corner_node68.CornerRadius = UDim.new(16 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node69 = Runtime.managed(Instance.new("TextLabel"))
	node69.Name = "text_69"
	node69.Text = "Tabs"
	CollectionService:AddTag(node69, "LumlBase")
	CollectionService:AddTag(node69, "card-title")
	node69.LayoutOrder = 1
	node69.Parent = flow_node68
	table.insert(responsiveBindings, {
		parent = flow_node68,
		target = node69,
		update = function(parentSize)
			node69.Size = UDim2.new(1, 0, 23 / parentSize.Y, 0)
		end,
	})

	local node70 = Runtime.managed(Instance.new("Frame"))
	node70.Name = "frame_70"
	CollectionService:AddTag(node70, "LumlBase")
	CollectionService:AddTag(node70, "card-body")
	CollectionService:AddTag(node70, "tabs-body")
	local flow_node70 = Runtime.managed(Instance.new("Frame"))
	flow_node70.Name = "__MochiFlow_node70"
	flow_node70.BackgroundTransparency = 1
	flow_node70.BorderSizePixel = 0
	flow_node70.Position = UDim2.new(0, 0, 0, 0)
	flow_node70.Size = UDim2.new(1, 0, 1, 0)
	flow_node70.Parent = node70
	local layout_node70 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node70.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node70.FillDirection = Enum.FillDirection.Vertical
	layout_node70.Wraps = false
	layout_node70.Padding = UDim.new(0, 0)
	layout_node70.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node70.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node70.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node70.Parent = flow_node70
	local flexItem_node70 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node70.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node70.GrowRatio = 1
	flexItem_node70.ShrinkRatio = 1
	flexItem_node70.Parent = node70
	node70.LayoutOrder = 2
	node70.Parent = flow_node68
	table.insert(responsiveBindings, {
		parent = flow_node70,
		target = layout_node70,
		update = function(parentSize)
			layout_node70.Padding = UDim.new(12 / parentSize.Y, 0)
		end,
	})

	local node71 = Runtime.managed(Instance.new("Frame"))
	node71.Name = "frame_71"
	CollectionService:AddTag(node71, "LumlBase")
	CollectionService:AddTag(node71, "sample-row")
	local flow_node71 = Runtime.managed(Instance.new("Frame"))
	flow_node71.Name = "__MochiFlow_node71"
	flow_node71.BackgroundTransparency = 1
	flow_node71.BorderSizePixel = 0
	flow_node71.Position = UDim2.new(0, 0, 0, 0)
	flow_node71.Size = UDim2.new(1, 0, 1, 0)
	flow_node71.Parent = node71
	local layout_node71 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node71.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node71.FillDirection = Enum.FillDirection.Horizontal
	layout_node71.Wraps = false
	layout_node71.Padding = UDim.new(0, 0)
	layout_node71.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node71.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node71.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node71.Parent = flow_node71
	node71.LayoutOrder = 1
	node71.Parent = flow_node70
	table.insert(responsiveBindings, {
		parent = flow_node70,
		target = node71,
		update = function(parentSize)
			node71.Size = UDim2.new(1, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node71,
		target = layout_node71,
		update = function(parentSize)
			layout_node71.Padding = UDim.new(8 / parentSize.X, 0)
		end,
	})

	local node72 = Runtime.managed(Instance.new("TextButton"))
	node72.Name = "petsTab"
	node72.Selectable = true
	node72.Text = "PETS"
	CollectionService:AddTag(node72, "LumlBase")
	CollectionService:AddTag(node72, "tab-button")
	CollectionService:AddTag(node72, "tab-selected")
	local flexItem_node72 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node72.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node72.GrowRatio = 1
	flexItem_node72.ShrinkRatio = 1
	flexItem_node72.Parent = node72
	node72.LayoutOrder = 1
	local corner_node72 = Runtime.managed(Instance.new("UICorner"))
	corner_node72.CornerRadius = UDim.new(0, 0)
	corner_node72.Parent = node72
	node72.Parent = flow_node71
	table.insert(responsiveBindings, {
		parent = flow_node71,
		target = node72,
		update = function(parentSize)
			node72.Size = UDim2.new(0, 0, 38 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node72,
		target = corner_node72,
		update = function(parentSize)
			corner_node72.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node73 = Runtime.managed(Instance.new("TextButton"))
	node73.Name = "hatsTab"
	node73.Selectable = true
	node73.Text = "HATS"
	CollectionService:AddTag(node73, "LumlBase")
	CollectionService:AddTag(node73, "tab-button")
	local flexItem_node73 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node73.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node73.GrowRatio = 1
	flexItem_node73.ShrinkRatio = 1
	flexItem_node73.Parent = node73
	node73.LayoutOrder = 2
	local corner_node73 = Runtime.managed(Instance.new("UICorner"))
	corner_node73.CornerRadius = UDim.new(0, 0)
	corner_node73.Parent = node73
	node73.Parent = flow_node71
	table.insert(responsiveBindings, {
		parent = flow_node71,
		target = node73,
		update = function(parentSize)
			node73.Size = UDim2.new(0, 0, 38 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node73,
		target = corner_node73,
		update = function(parentSize)
			corner_node73.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node74 = Runtime.managed(Instance.new("TextButton"))
	node74.Name = "trailsTab"
	node74.Selectable = true
	node74.Text = "TRAILS"
	CollectionService:AddTag(node74, "LumlBase")
	CollectionService:AddTag(node74, "tab-button")
	local flexItem_node74 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node74.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node74.GrowRatio = 1
	flexItem_node74.ShrinkRatio = 1
	flexItem_node74.Parent = node74
	node74.LayoutOrder = 3
	local corner_node74 = Runtime.managed(Instance.new("UICorner"))
	corner_node74.CornerRadius = UDim.new(0, 0)
	corner_node74.Parent = node74
	node74.Parent = flow_node71
	table.insert(responsiveBindings, {
		parent = flow_node71,
		target = node74,
		update = function(parentSize)
			node74.Size = UDim2.new(0, 0, 38 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node74,
		target = corner_node74,
		update = function(parentSize)
			corner_node74.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node75 = Runtime.managed(Instance.new("Frame"))
	node75.Name = "frame_75"
	CollectionService:AddTag(node75, "LumlBase")
	CollectionService:AddTag(node75, "tab-pane")
	local flow_node75 = Runtime.managed(Instance.new("Frame"))
	flow_node75.Name = "__MochiFlow_node75"
	flow_node75.BackgroundTransparency = 1
	flow_node75.BorderSizePixel = 0
	flow_node75.Position = UDim2.new(0, 0, 0, 0)
	flow_node75.Size = UDim2.new(1, 0, 1, 0)
	flow_node75.Parent = node75
	local layout_node75 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node75.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node75.FillDirection = Enum.FillDirection.Horizontal
	layout_node75.Wraps = false
	layout_node75.Padding = UDim.new(0, 0)
	layout_node75.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node75.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node75.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node75.Parent = flow_node75
	node75.LayoutOrder = 2
	local padding_node75 = Runtime.managed(Instance.new("UIPadding"))
	padding_node75.PaddingTop = UDim.new(0, 0)
	padding_node75.PaddingRight = UDim.new(0, 0)
	padding_node75.PaddingBottom = UDim.new(0, 0)
	padding_node75.PaddingLeft = UDim.new(0, 0)
	padding_node75.Parent = node75
	local corner_node75 = Runtime.managed(Instance.new("UICorner"))
	corner_node75.CornerRadius = UDim.new(0, 0)
	corner_node75.Parent = node75
	node75.Parent = flow_node70
	table.insert(responsiveBindings, {
		parent = flow_node70,
		target = node75,
		update = function(parentSize)
			node75.Size = UDim2.new(1, 0, 56 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node75,
		target = padding_node75,
		update = function(parentSize)
			padding_node75.PaddingTop = UDim.new(12 / parentSize.Y, 0)
			padding_node75.PaddingRight = UDim.new(12 / parentSize.X, 0)
			padding_node75.PaddingBottom = UDim.new(12 / parentSize.Y, 0)
			padding_node75.PaddingLeft = UDim.new(12 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node75,
		target = corner_node75,
		update = function(parentSize)
			corner_node75.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node76 = Runtime.managed(Instance.new("TextLabel"))
	node76.Name = "tabPane"
	node76.Text = "Your pets show up here."
	CollectionService:AddTag(node76, "LumlBase")
	CollectionService:AddTag(node76, "tab-pane-copy")
	node76.LayoutOrder = 1
	node76.Parent = flow_node75
	table.insert(responsiveBindings, {
		parent = flow_node75,
		target = node76,
		update = function(parentSize)
			node76.Size = UDim2.new(1, 0, 20 / parentSize.Y, 0)
		end,
	})

	local node77 = Runtime.managed(Instance.new("Frame"))
	node77.Name = "leaderboard"
	node77.LayoutOrder = 7
	CollectionService:AddTag(node77, "LumlBase")
	CollectionService:AddTag(node77, "component-card")
	local flow_node77 = Runtime.managed(Instance.new("Frame"))
	flow_node77.Name = "__MochiFlow_node77"
	flow_node77.BackgroundTransparency = 1
	flow_node77.BorderSizePixel = 0
	flow_node77.Position = UDim2.new(0, 0, 0, 0)
	flow_node77.Size = UDim2.new(1, 0, 1, 0)
	flow_node77.Parent = node77
	local layout_node77 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node77.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node77.FillDirection = Enum.FillDirection.Vertical
	layout_node77.Wraps = false
	layout_node77.Padding = UDim.new(0, 0)
	layout_node77.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node77.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node77.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node77.Parent = flow_node77
	local padding_node77 = Runtime.managed(Instance.new("UIPadding"))
	padding_node77.PaddingTop = UDim.new(0, 0)
	padding_node77.PaddingRight = UDim.new(0, 0)
	padding_node77.PaddingBottom = UDim.new(0, 0)
	padding_node77.PaddingLeft = UDim.new(0, 0)
	padding_node77.Parent = node77
	local corner_node77 = Runtime.managed(Instance.new("UICorner"))
	corner_node77.CornerRadius = UDim.new(0, 0)
	corner_node77.Parent = node77
	node77.Parent = node10
	table.insert(responsiveBindings, {
		parent = node10,
		target = node77,
		update = function(parentSize)
			node77.Size = UDim2.new(1, 0, 270 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node77,
		target = layout_node77,
		update = function(parentSize)
			layout_node77.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node77,
		target = padding_node77,
		update = function(parentSize)
			padding_node77.PaddingTop = UDim.new(14 / parentSize.Y, 0)
			padding_node77.PaddingRight = UDim.new(14 / parentSize.X, 0)
			padding_node77.PaddingBottom = UDim.new(14 / parentSize.Y, 0)
			padding_node77.PaddingLeft = UDim.new(14 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node77,
		target = corner_node77,
		update = function(parentSize)
			corner_node77.CornerRadius = UDim.new(16 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node78 = Runtime.managed(Instance.new("TextLabel"))
	node78.Name = "text_78"
	node78.Text = "Leaderboard"
	CollectionService:AddTag(node78, "LumlBase")
	CollectionService:AddTag(node78, "card-title")
	node78.LayoutOrder = 1
	node78.Parent = flow_node77
	table.insert(responsiveBindings, {
		parent = flow_node77,
		target = node78,
		update = function(parentSize)
			node78.Size = UDim2.new(1, 0, 23 / parentSize.Y, 0)
		end,
	})

	local node79 = Runtime.managed(Instance.new("Frame"))
	node79.Name = "frame_79"
	CollectionService:AddTag(node79, "LumlBase")
	CollectionService:AddTag(node79, "card-body")
	CollectionService:AddTag(node79, "leaderboard-body")
	local flow_node79 = Runtime.managed(Instance.new("Frame"))
	flow_node79.Name = "__MochiFlow_node79"
	flow_node79.BackgroundTransparency = 1
	flow_node79.BorderSizePixel = 0
	flow_node79.Position = UDim2.new(0, 0, 0, 0)
	flow_node79.Size = UDim2.new(1, 0, 1, 0)
	flow_node79.Parent = node79
	local layout_node79 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node79.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node79.FillDirection = Enum.FillDirection.Vertical
	layout_node79.Wraps = false
	layout_node79.Padding = UDim.new(0, 0)
	layout_node79.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node79.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node79.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node79.Parent = flow_node79
	local flexItem_node79 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node79.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node79.GrowRatio = 1
	flexItem_node79.ShrinkRatio = 1
	flexItem_node79.Parent = node79
	node79.LayoutOrder = 2
	node79.Parent = flow_node77
	table.insert(responsiveBindings, {
		parent = flow_node79,
		target = layout_node79,
		update = function(parentSize)
			layout_node79.Padding = UDim.new(7 / parentSize.Y, 0)
		end,
	})

	local node80 = Runtime.managed(Instance.new("Frame"))
	node80.Name = "frame_80"
	CollectionService:AddTag(node80, "LumlBase")
	CollectionService:AddTag(node80, "leaderboard-row")
	CollectionService:AddTag(node80, "leaderboard-first")
	local flow_node80 = Runtime.managed(Instance.new("Frame"))
	flow_node80.Name = "__MochiFlow_node80"
	flow_node80.BackgroundTransparency = 1
	flow_node80.BorderSizePixel = 0
	flow_node80.Position = UDim2.new(0, 0, 0, 0)
	flow_node80.Size = UDim2.new(1, 0, 1, 0)
	flow_node80.Parent = node80
	local layout_node80 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node80.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node80.FillDirection = Enum.FillDirection.Horizontal
	layout_node80.Wraps = false
	layout_node80.Padding = UDim.new(0, 0)
	layout_node80.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node80.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node80.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node80.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node80.Parent = flow_node80
	node80.LayoutOrder = 1
	local padding_node80 = Runtime.managed(Instance.new("UIPadding"))
	padding_node80.PaddingTop = UDim.new(0, 0)
	padding_node80.PaddingRight = UDim.new(0, 0)
	padding_node80.PaddingBottom = UDim.new(0, 0)
	padding_node80.PaddingLeft = UDim.new(0, 0)
	padding_node80.Parent = node80
	local corner_node80 = Runtime.managed(Instance.new("UICorner"))
	corner_node80.CornerRadius = UDim.new(0, 0)
	corner_node80.Parent = node80
	node80.Parent = flow_node79
	table.insert(responsiveBindings, {
		parent = flow_node79,
		target = node80,
		update = function(parentSize)
			node80.Size = UDim2.new(1, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node80,
		target = padding_node80,
		update = function(parentSize)
			padding_node80.PaddingTop = UDim.new(6 / parentSize.Y, 0)
			padding_node80.PaddingRight = UDim.new(10 / parentSize.X, 0)
			padding_node80.PaddingBottom = UDim.new(6 / parentSize.Y, 0)
			padding_node80.PaddingLeft = UDim.new(10 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node80,
		target = corner_node80,
		update = function(parentSize)
			corner_node80.CornerRadius = UDim.new(11 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node81 = Runtime.managed(Instance.new("TextLabel"))
	node81.Name = "text_81"
	node81.Text = "BlockyBen"
	CollectionService:AddTag(node81, "LumlBase")
	CollectionService:AddTag(node81, "leaderboard-name")
	local flexItem_node81 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node81.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node81.GrowRatio = 1
	flexItem_node81.ShrinkRatio = 1
	flexItem_node81.Parent = node81
	node81.LayoutOrder = 1
	node81.Parent = flow_node80
	table.insert(responsiveBindings, {
		parent = flow_node80,
		target = node81,
		update = function(parentSize)
			node81.Size = UDim2.new(0, 0, 18 / parentSize.Y, 0)
		end,
	})

	local node82 = Runtime.managed(Instance.new("TextLabel"))
	node82.Name = "text_82"
	node82.Text = "9,820"
	CollectionService:AddTag(node82, "LumlBase")
	CollectionService:AddTag(node82, "leaderboard-score")
	node82.LayoutOrder = 2
	node82.Parent = flow_node80
	table.insert(responsiveBindings, {
		parent = flow_node80,
		target = node82,
		update = function(parentSize)
			node82.Size = UDim2.new(70 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})

	local node83 = Runtime.managed(Instance.new("Frame"))
	node83.Name = "frame_83"
	CollectionService:AddTag(node83, "LumlBase")
	CollectionService:AddTag(node83, "leaderboard-row")
	local flow_node83 = Runtime.managed(Instance.new("Frame"))
	flow_node83.Name = "__MochiFlow_node83"
	flow_node83.BackgroundTransparency = 1
	flow_node83.BorderSizePixel = 0
	flow_node83.Position = UDim2.new(0, 0, 0, 0)
	flow_node83.Size = UDim2.new(1, 0, 1, 0)
	flow_node83.Parent = node83
	local layout_node83 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node83.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node83.FillDirection = Enum.FillDirection.Horizontal
	layout_node83.Wraps = false
	layout_node83.Padding = UDim.new(0, 0)
	layout_node83.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node83.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node83.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node83.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node83.Parent = flow_node83
	node83.LayoutOrder = 2
	local padding_node83 = Runtime.managed(Instance.new("UIPadding"))
	padding_node83.PaddingTop = UDim.new(0, 0)
	padding_node83.PaddingRight = UDim.new(0, 0)
	padding_node83.PaddingBottom = UDim.new(0, 0)
	padding_node83.PaddingLeft = UDim.new(0, 0)
	padding_node83.Parent = node83
	local corner_node83 = Runtime.managed(Instance.new("UICorner"))
	corner_node83.CornerRadius = UDim.new(0, 0)
	corner_node83.Parent = node83
	node83.Parent = flow_node79
	table.insert(responsiveBindings, {
		parent = flow_node79,
		target = node83,
		update = function(parentSize)
			node83.Size = UDim2.new(1, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node83,
		target = padding_node83,
		update = function(parentSize)
			padding_node83.PaddingTop = UDim.new(6 / parentSize.Y, 0)
			padding_node83.PaddingRight = UDim.new(10 / parentSize.X, 0)
			padding_node83.PaddingBottom = UDim.new(6 / parentSize.Y, 0)
			padding_node83.PaddingLeft = UDim.new(10 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node83,
		target = corner_node83,
		update = function(parentSize)
			corner_node83.CornerRadius = UDim.new(11 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node84 = Runtime.managed(Instance.new("TextLabel"))
	node84.Name = "text_84"
	node84.Text = "NoobMaster"
	CollectionService:AddTag(node84, "LumlBase")
	CollectionService:AddTag(node84, "leaderboard-name")
	local flexItem_node84 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node84.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node84.GrowRatio = 1
	flexItem_node84.ShrinkRatio = 1
	flexItem_node84.Parent = node84
	node84.LayoutOrder = 1
	node84.Parent = flow_node83
	table.insert(responsiveBindings, {
		parent = flow_node83,
		target = node84,
		update = function(parentSize)
			node84.Size = UDim2.new(0, 0, 18 / parentSize.Y, 0)
		end,
	})

	local node85 = Runtime.managed(Instance.new("TextLabel"))
	node85.Name = "text_85"
	node85.Text = "7,415"
	CollectionService:AddTag(node85, "LumlBase")
	CollectionService:AddTag(node85, "leaderboard-score")
	node85.LayoutOrder = 2
	node85.Parent = flow_node83
	table.insert(responsiveBindings, {
		parent = flow_node83,
		target = node85,
		update = function(parentSize)
			node85.Size = UDim2.new(70 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})

	local node86 = Runtime.managed(Instance.new("Frame"))
	node86.Name = "frame_86"
	CollectionService:AddTag(node86, "LumlBase")
	CollectionService:AddTag(node86, "leaderboard-row")
	CollectionService:AddTag(node86, "leaderboard-you")
	local flow_node86 = Runtime.managed(Instance.new("Frame"))
	flow_node86.Name = "__MochiFlow_node86"
	flow_node86.BackgroundTransparency = 1
	flow_node86.BorderSizePixel = 0
	flow_node86.Position = UDim2.new(0, 0, 0, 0)
	flow_node86.Size = UDim2.new(1, 0, 1, 0)
	flow_node86.Parent = node86
	local layout_node86 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node86.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node86.FillDirection = Enum.FillDirection.Horizontal
	layout_node86.Wraps = false
	layout_node86.Padding = UDim.new(0, 0)
	layout_node86.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node86.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node86.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node86.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node86.Parent = flow_node86
	node86.LayoutOrder = 3
	local padding_node86 = Runtime.managed(Instance.new("UIPadding"))
	padding_node86.PaddingTop = UDim.new(0, 0)
	padding_node86.PaddingRight = UDim.new(0, 0)
	padding_node86.PaddingBottom = UDim.new(0, 0)
	padding_node86.PaddingLeft = UDim.new(0, 0)
	padding_node86.Parent = node86
	local corner_node86 = Runtime.managed(Instance.new("UICorner"))
	corner_node86.CornerRadius = UDim.new(0, 0)
	corner_node86.Parent = node86
	node86.Parent = flow_node79
	table.insert(responsiveBindings, {
		parent = flow_node79,
		target = node86,
		update = function(parentSize)
			node86.Size = UDim2.new(1, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node86,
		target = padding_node86,
		update = function(parentSize)
			padding_node86.PaddingTop = UDim.new(6 / parentSize.Y, 0)
			padding_node86.PaddingRight = UDim.new(10 / parentSize.X, 0)
			padding_node86.PaddingBottom = UDim.new(6 / parentSize.Y, 0)
			padding_node86.PaddingLeft = UDim.new(10 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node86,
		target = corner_node86,
		update = function(parentSize)
			corner_node86.CornerRadius = UDim.new(11 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node87 = Runtime.managed(Instance.new("TextLabel"))
	node87.Name = "text_87"
	node87.Text = "You"
	CollectionService:AddTag(node87, "LumlBase")
	CollectionService:AddTag(node87, "leaderboard-name")
	local flexItem_node87 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node87.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node87.GrowRatio = 1
	flexItem_node87.ShrinkRatio = 1
	flexItem_node87.Parent = node87
	node87.LayoutOrder = 1
	node87.Parent = flow_node86
	table.insert(responsiveBindings, {
		parent = flow_node86,
		target = node87,
		update = function(parentSize)
			node87.Size = UDim2.new(0, 0, 18 / parentSize.Y, 0)
		end,
	})

	local node88 = Runtime.managed(Instance.new("TextLabel"))
	node88.Name = "text_88"
	node88.Text = "6,300"
	CollectionService:AddTag(node88, "LumlBase")
	CollectionService:AddTag(node88, "leaderboard-score")
	node88.LayoutOrder = 2
	node88.Parent = flow_node86
	table.insert(responsiveBindings, {
		parent = flow_node86,
		target = node88,
		update = function(parentSize)
			node88.Size = UDim2.new(70 / parentSize.X, 0, 18 / parentSize.Y, 0)
		end,
	})

	local node89 = Runtime.managed(Instance.new("Frame"))
	node89.Name = "questCard"
	node89.LayoutOrder = 8
	CollectionService:AddTag(node89, "LumlBase")
	CollectionService:AddTag(node89, "component-card")
	local flow_node89 = Runtime.managed(Instance.new("Frame"))
	flow_node89.Name = "__MochiFlow_node89"
	flow_node89.BackgroundTransparency = 1
	flow_node89.BorderSizePixel = 0
	flow_node89.Position = UDim2.new(0, 0, 0, 0)
	flow_node89.Size = UDim2.new(1, 0, 1, 0)
	flow_node89.Parent = node89
	local layout_node89 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node89.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node89.FillDirection = Enum.FillDirection.Vertical
	layout_node89.Wraps = false
	layout_node89.Padding = UDim.new(0, 0)
	layout_node89.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node89.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node89.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node89.Parent = flow_node89
	local padding_node89 = Runtime.managed(Instance.new("UIPadding"))
	padding_node89.PaddingTop = UDim.new(0, 0)
	padding_node89.PaddingRight = UDim.new(0, 0)
	padding_node89.PaddingBottom = UDim.new(0, 0)
	padding_node89.PaddingLeft = UDim.new(0, 0)
	padding_node89.Parent = node89
	local corner_node89 = Runtime.managed(Instance.new("UICorner"))
	corner_node89.CornerRadius = UDim.new(0, 0)
	corner_node89.Parent = node89
	node89.Parent = node10
	table.insert(responsiveBindings, {
		parent = node10,
		target = node89,
		update = function(parentSize)
			node89.Size = UDim2.new(1, 0, 270 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node89,
		target = layout_node89,
		update = function(parentSize)
			layout_node89.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node89,
		target = padding_node89,
		update = function(parentSize)
			padding_node89.PaddingTop = UDim.new(14 / parentSize.Y, 0)
			padding_node89.PaddingRight = UDim.new(14 / parentSize.X, 0)
			padding_node89.PaddingBottom = UDim.new(14 / parentSize.Y, 0)
			padding_node89.PaddingLeft = UDim.new(14 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node89,
		target = corner_node89,
		update = function(parentSize)
			corner_node89.CornerRadius = UDim.new(16 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node90 = Runtime.managed(Instance.new("Frame"))
	node90.Name = "frame_90"
	CollectionService:AddTag(node90, "LumlBase")
	CollectionService:AddTag(node90, "quest-heading")
	local flow_node90 = Runtime.managed(Instance.new("Frame"))
	flow_node90.Name = "__MochiFlow_node90"
	flow_node90.BackgroundTransparency = 1
	flow_node90.BorderSizePixel = 0
	flow_node90.Position = UDim2.new(0, 0, 0, 0)
	flow_node90.Size = UDim2.new(1, 0, 1, 0)
	flow_node90.Parent = node90
	local layout_node90 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node90.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node90.FillDirection = Enum.FillDirection.Horizontal
	layout_node90.Wraps = false
	layout_node90.Padding = UDim.new(0, 0)
	layout_node90.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node90.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node90.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node90.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node90.Parent = flow_node90
	node90.LayoutOrder = 1
	node90.Parent = flow_node89
	table.insert(responsiveBindings, {
		parent = flow_node89,
		target = node90,
		update = function(parentSize)
			node90.Size = UDim2.new(1, 0, 26 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node90,
		target = layout_node90,
		update = function(parentSize)
			layout_node90.Padding = UDim.new(8 / parentSize.X, 0)
		end,
	})

	local node91 = Runtime.managed(Instance.new("TextLabel"))
	node91.Name = "text_91"
	node91.Text = "Daily quest"
	CollectionService:AddTag(node91, "LumlBase")
	CollectionService:AddTag(node91, "card-title")
	local flexItem_node91 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node91.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node91.GrowRatio = 1
	flexItem_node91.ShrinkRatio = 1
	flexItem_node91.Parent = node91
	node91.LayoutOrder = 1
	node91.Parent = flow_node90
	table.insert(responsiveBindings, {
		parent = flow_node90,
		target = node91,
		update = function(parentSize)
			node91.Size = UDim2.new(0, 0, 23 / parentSize.Y, 0)
		end,
	})

	local node92 = Runtime.managed(Instance.new("Frame"))
	node92.Name = "frame_92"
	CollectionService:AddTag(node92, "LumlBase")
	CollectionService:AddTag(node92, "quest-badge")
	local flow_node92 = Runtime.managed(Instance.new("Frame"))
	flow_node92.Name = "__MochiFlow_node92"
	flow_node92.BackgroundTransparency = 1
	flow_node92.BorderSizePixel = 0
	flow_node92.Position = UDim2.new(0, 0, 0, 0)
	flow_node92.Size = UDim2.new(1, 0, 1, 0)
	flow_node92.Parent = node92
	local layout_node92 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node92.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node92.FillDirection = Enum.FillDirection.Horizontal
	layout_node92.Wraps = false
	layout_node92.Padding = UDim.new(0, 0)
	layout_node92.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node92.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node92.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node92.Parent = flow_node92
	node92.LayoutOrder = 2
	local corner_node92 = Runtime.managed(Instance.new("UICorner"))
	corner_node92.CornerRadius = UDim.new(0, 0)
	corner_node92.Parent = node92
	node92.Parent = flow_node90
	table.insert(responsiveBindings, {
		parent = flow_node90,
		target = node92,
		update = function(parentSize)
			node92.Size = UDim2.new(58 / parentSize.X, 0, 24 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node92,
		target = corner_node92,
		update = function(parentSize)
			corner_node92.CornerRadius = UDim.new(99 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node93 = Runtime.managed(Instance.new("TextLabel"))
	node93.Name = "text_93"
	node93.Text = "NEW"
	CollectionService:AddTag(node93, "LumlBase")
	CollectionService:AddTag(node93, "quest-badge-text")
	node93.LayoutOrder = 1
	node93.Parent = flow_node92
	table.insert(responsiveBindings, {
		parent = flow_node92,
		target = node93,
		update = function(parentSize)
			node93.Size = UDim2.new(1, 0, 15 / parentSize.Y, 0)
		end,
	})

	local node94 = Runtime.managed(Instance.new("Frame"))
	node94.Name = "frame_94"
	CollectionService:AddTag(node94, "LumlBase")
	CollectionService:AddTag(node94, "card-body")
	CollectionService:AddTag(node94, "quest-body")
	local flow_node94 = Runtime.managed(Instance.new("Frame"))
	flow_node94.Name = "__MochiFlow_node94"
	flow_node94.BackgroundTransparency = 1
	flow_node94.BorderSizePixel = 0
	flow_node94.Position = UDim2.new(0, 0, 0, 0)
	flow_node94.Size = UDim2.new(1, 0, 1, 0)
	flow_node94.Parent = node94
	local layout_node94 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node94.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node94.FillDirection = Enum.FillDirection.Vertical
	layout_node94.Wraps = false
	layout_node94.Padding = UDim.new(0, 0)
	layout_node94.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node94.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node94.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node94.Parent = flow_node94
	local flexItem_node94 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node94.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node94.GrowRatio = 1
	flexItem_node94.ShrinkRatio = 1
	flexItem_node94.Parent = node94
	node94.LayoutOrder = 2
	node94.Parent = flow_node89
	table.insert(responsiveBindings, {
		parent = flow_node94,
		target = layout_node94,
		update = function(parentSize)
			layout_node94.Padding = UDim.new(8 / parentSize.Y, 0)
		end,
	})

	local node95 = Runtime.managed(Instance.new("TextLabel"))
	node95.Name = "text_95"
	node95.Text = "Collect 10 gems"
	CollectionService:AddTag(node95, "LumlBase")
	CollectionService:AddTag(node95, "quest-description")
	node95.LayoutOrder = 1
	node95.Parent = flow_node94
	table.insert(responsiveBindings, {
		parent = flow_node94,
		target = node95,
		update = function(parentSize)
			node95.Size = UDim2.new(1, 0, 20 / parentSize.Y, 0)
		end,
	})

	local node96 = Runtime.managed(Instance.new("Frame"))
	node96.Name = "frame_96"
	CollectionService:AddTag(node96, "LumlBase")
	CollectionService:AddTag(node96, "progress-bar")
	node96.LayoutOrder = 2
	local corner_node96 = Runtime.managed(Instance.new("UICorner"))
	corner_node96.CornerRadius = UDim.new(0, 0)
	corner_node96.Parent = node96
	node96.Parent = flow_node94
	table.insert(responsiveBindings, {
		parent = flow_node94,
		target = node96,
		update = function(parentSize)
			node96.Size = UDim2.new(1, 0, 30 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node96,
		target = corner_node96,
		update = function(parentSize)
			corner_node96.CornerRadius = UDim.new(99 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node97 = Runtime.managed(Instance.new("Frame"))
	node97.Name = "questFill"
	CollectionService:AddTag(node97, "LumlBase")
	CollectionService:AddTag(node97, "progress-fill")
	CollectionService:AddTag(node97, "progress-quest")
	local corner_node97 = Runtime.managed(Instance.new("UICorner"))
	corner_node97.CornerRadius = UDim.new(0, 0)
	corner_node97.Parent = node97
	node97.Parent = node96
	table.insert(responsiveBindings, {
		parent = node97,
		target = corner_node97,
		update = function(parentSize)
			corner_node97.CornerRadius = UDim.new(99 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node98 = Runtime.managed(Instance.new("TextLabel"))
	node98.Name = "questValue"
	node98.Text = "7 / 10"
	CollectionService:AddTag(node98, "LumlBase")
	CollectionService:AddTag(node98, "progress-label")
	node98.Parent = node96

	local node99 = Runtime.managed(Instance.new("TextButton"))
	node99.Name = "collectGemButton"
	node99.Selectable = true
	node99.Text = "COLLECT GEM"
	CollectionService:AddTag(node99, "LumlBase")
	CollectionService:AddTag(node99, "sample-button")
	CollectionService:AddTag(node99, "button-gold")
	local flexItem_node99 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node99.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node99.GrowRatio = 1
	flexItem_node99.ShrinkRatio = 1
	flexItem_node99.Parent = node99
	node99.LayoutOrder = 3
	local corner_node99 = Runtime.managed(Instance.new("UICorner"))
	corner_node99.CornerRadius = UDim.new(0, 0)
	corner_node99.Parent = node99
	node99.Parent = flow_node94
	table.insert(responsiveBindings, {
		parent = flow_node94,
		target = node99,
		update = function(parentSize)
			node99.Size = UDim2.new(0, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node99,
		target = corner_node99,
		update = function(parentSize)
			corner_node99.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node100 = Runtime.managed(Instance.new("Frame"))
	node100.Name = "sliderCard"
	node100.LayoutOrder = 9
	CollectionService:AddTag(node100, "LumlBase")
	CollectionService:AddTag(node100, "component-card")
	local flow_node100 = Runtime.managed(Instance.new("Frame"))
	flow_node100.Name = "__MochiFlow_node100"
	flow_node100.BackgroundTransparency = 1
	flow_node100.BorderSizePixel = 0
	flow_node100.Position = UDim2.new(0, 0, 0, 0)
	flow_node100.Size = UDim2.new(1, 0, 1, 0)
	flow_node100.Parent = node100
	local layout_node100 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node100.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node100.FillDirection = Enum.FillDirection.Vertical
	layout_node100.Wraps = false
	layout_node100.Padding = UDim.new(0, 0)
	layout_node100.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node100.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node100.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node100.Parent = flow_node100
	local padding_node100 = Runtime.managed(Instance.new("UIPadding"))
	padding_node100.PaddingTop = UDim.new(0, 0)
	padding_node100.PaddingRight = UDim.new(0, 0)
	padding_node100.PaddingBottom = UDim.new(0, 0)
	padding_node100.PaddingLeft = UDim.new(0, 0)
	padding_node100.Parent = node100
	local corner_node100 = Runtime.managed(Instance.new("UICorner"))
	corner_node100.CornerRadius = UDim.new(0, 0)
	corner_node100.Parent = node100
	node100.Parent = node10
	table.insert(responsiveBindings, {
		parent = node10,
		target = node100,
		update = function(parentSize)
			node100.Size = UDim2.new(1, 0, 270 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node100,
		target = layout_node100,
		update = function(parentSize)
			layout_node100.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node100,
		target = padding_node100,
		update = function(parentSize)
			padding_node100.PaddingTop = UDim.new(14 / parentSize.Y, 0)
			padding_node100.PaddingRight = UDim.new(14 / parentSize.X, 0)
			padding_node100.PaddingBottom = UDim.new(14 / parentSize.Y, 0)
			padding_node100.PaddingLeft = UDim.new(14 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node100,
		target = corner_node100,
		update = function(parentSize)
			corner_node100.CornerRadius = UDim.new(16 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node101 = Runtime.managed(Instance.new("TextLabel"))
	node101.Name = "text_101"
	node101.Text = "Slider"
	CollectionService:AddTag(node101, "LumlBase")
	CollectionService:AddTag(node101, "card-title")
	node101.LayoutOrder = 1
	node101.Parent = flow_node100
	table.insert(responsiveBindings, {
		parent = flow_node100,
		target = node101,
		update = function(parentSize)
			node101.Size = UDim2.new(1, 0, 23 / parentSize.Y, 0)
		end,
	})

	local node102 = Runtime.managed(Instance.new("Frame"))
	node102.Name = "frame_102"
	CollectionService:AddTag(node102, "LumlBase")
	CollectionService:AddTag(node102, "card-body")
	CollectionService:AddTag(node102, "slider-body")
	local flow_node102 = Runtime.managed(Instance.new("Frame"))
	flow_node102.Name = "__MochiFlow_node102"
	flow_node102.BackgroundTransparency = 1
	flow_node102.BorderSizePixel = 0
	flow_node102.Position = UDim2.new(0, 0, 0, 0)
	flow_node102.Size = UDim2.new(1, 0, 1, 0)
	flow_node102.Parent = node102
	local layout_node102 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node102.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node102.FillDirection = Enum.FillDirection.Vertical
	layout_node102.Wraps = false
	layout_node102.Padding = UDim.new(0, 0)
	layout_node102.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node102.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node102.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node102.Parent = flow_node102
	local flexItem_node102 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node102.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node102.GrowRatio = 1
	flexItem_node102.ShrinkRatio = 1
	flexItem_node102.Parent = node102
	node102.LayoutOrder = 2
	node102.Parent = flow_node100
	table.insert(responsiveBindings, {
		parent = flow_node102,
		target = layout_node102,
		update = function(parentSize)
			layout_node102.Padding = UDim.new(12 / parentSize.Y, 0)
		end,
	})

	local node103 = Runtime.managed(Instance.new("Frame"))
	node103.Name = "frame_103"
	CollectionService:AddTag(node103, "LumlBase")
	CollectionService:AddTag(node103, "slider-heading")
	local flow_node103 = Runtime.managed(Instance.new("Frame"))
	flow_node103.Name = "__MochiFlow_node103"
	flow_node103.BackgroundTransparency = 1
	flow_node103.BorderSizePixel = 0
	flow_node103.Position = UDim2.new(0, 0, 0, 0)
	flow_node103.Size = UDim2.new(1, 0, 1, 0)
	flow_node103.Parent = node103
	local layout_node103 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node103.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node103.FillDirection = Enum.FillDirection.Horizontal
	layout_node103.Wraps = false
	layout_node103.Padding = UDim.new(0, 0)
	layout_node103.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node103.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node103.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node103.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node103.Parent = flow_node103
	node103.LayoutOrder = 1
	node103.Parent = flow_node102
	table.insert(responsiveBindings, {
		parent = flow_node102,
		target = node103,
		update = function(parentSize)
			node103.Size = UDim2.new(1, 0, 22 / parentSize.Y, 0)
		end,
	})

	local node104 = Runtime.managed(Instance.new("TextLabel"))
	node104.Name = "text_104"
	node104.Text = "Volume"
	CollectionService:AddTag(node104, "LumlBase")
	CollectionService:AddTag(node104, "setting-label")
	local flexItem_node104 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node104.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node104.GrowRatio = 1
	flexItem_node104.ShrinkRatio = 1
	flexItem_node104.Parent = node104
	node104.LayoutOrder = 1
	node104.Parent = flow_node103
	table.insert(responsiveBindings, {
		parent = flow_node103,
		target = node104,
		update = function(parentSize)
			node104.Size = UDim2.new(0, 0, 20 / parentSize.Y, 0)
		end,
	})

	local node105 = Runtime.managed(Instance.new("TextLabel"))
	node105.Name = "volumeValue"
	node105.Text = "60%"
	CollectionService:AddTag(node105, "LumlBase")
	CollectionService:AddTag(node105, "volume-value")
	node105.LayoutOrder = 2
	node105.Parent = flow_node103
	table.insert(responsiveBindings, {
		parent = flow_node103,
		target = node105,
		update = function(parentSize)
			node105.Size = UDim2.new(50 / parentSize.X, 0, 20 / parentSize.Y, 0)
		end,
	})

	local node106 = Runtime.managed(Instance.new("Frame"))
	node106.Name = "frame_106"
	CollectionService:AddTag(node106, "LumlBase")
	CollectionService:AddTag(node106, "volume-controls")
	local flow_node106 = Runtime.managed(Instance.new("Frame"))
	flow_node106.Name = "__MochiFlow_node106"
	flow_node106.BackgroundTransparency = 1
	flow_node106.BorderSizePixel = 0
	flow_node106.Position = UDim2.new(0, 0, 0, 0)
	flow_node106.Size = UDim2.new(1, 0, 1, 0)
	flow_node106.Parent = node106
	local layout_node106 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node106.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node106.FillDirection = Enum.FillDirection.Horizontal
	layout_node106.Wraps = false
	layout_node106.Padding = UDim.new(0, 0)
	layout_node106.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node106.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node106.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node106.Parent = flow_node106
	node106.LayoutOrder = 2
	node106.Parent = flow_node102
	table.insert(responsiveBindings, {
		parent = flow_node102,
		target = node106,
		update = function(parentSize)
			node106.Size = UDim2.new(1, 0, 38 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node106,
		target = layout_node106,
		update = function(parentSize)
			layout_node106.Padding = UDim.new(8 / parentSize.X, 0)
		end,
	})

	local node107 = Runtime.managed(Instance.new("TextButton"))
	node107.Name = "volumeDown"
	node107.Selectable = true
	node107.Text = "-"
	CollectionService:AddTag(node107, "LumlBase")
	CollectionService:AddTag(node107, "volume-step")
	node107.LayoutOrder = 1
	local corner_node107 = Runtime.managed(Instance.new("UICorner"))
	corner_node107.CornerRadius = UDim.new(0, 0)
	corner_node107.Parent = node107
	node107.Parent = flow_node106
	table.insert(responsiveBindings, {
		parent = flow_node106,
		target = node107,
		update = function(parentSize)
			node107.Size = UDim2.new(34 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node107,
		target = corner_node107,
		update = function(parentSize)
			corner_node107.CornerRadius = UDim.new(10 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node108 = Runtime.managed(Instance.new("Frame"))
	node108.Name = "volumeTrack"
	CollectionService:AddTag(node108, "LumlBase")
	CollectionService:AddTag(node108, "volume-track")
	local flexItem_node108 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node108.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node108.GrowRatio = 1
	flexItem_node108.ShrinkRatio = 1
	flexItem_node108.Parent = node108
	node108.LayoutOrder = 2
	local corner_node108 = Runtime.managed(Instance.new("UICorner"))
	corner_node108.CornerRadius = UDim.new(0, 0)
	corner_node108.Parent = node108
	node108.Parent = flow_node106
	table.insert(responsiveBindings, {
		parent = flow_node106,
		target = node108,
		update = function(parentSize)
			node108.Size = UDim2.new(0, 0, 18 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node108,
		target = corner_node108,
		update = function(parentSize)
			corner_node108.CornerRadius = UDim.new(99 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node109 = Runtime.managed(Instance.new("Frame"))
	node109.Name = "volumeFill"
	CollectionService:AddTag(node109, "LumlBase")
	CollectionService:AddTag(node109, "volume-fill")
	local corner_node109 = Runtime.managed(Instance.new("UICorner"))
	corner_node109.CornerRadius = UDim.new(0, 0)
	corner_node109.Parent = node109
	node109.Parent = node108
	table.insert(responsiveBindings, {
		parent = node109,
		target = corner_node109,
		update = function(parentSize)
			corner_node109.CornerRadius = UDim.new(99 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node110 = Runtime.managed(Instance.new("TextButton"))
	node110.Name = "volumeHandle"
	node110.Selectable = true
	node110.Text = " "
	CollectionService:AddTag(node110, "LumlBase")
	CollectionService:AddTag(node110, "volume-handle")
	local corner_node110 = Runtime.managed(Instance.new("UICorner"))
	corner_node110.CornerRadius = UDim.new(0, 0)
	corner_node110.Parent = node110
	node110.Parent = node108
	table.insert(responsiveBindings, {
		parent = node108,
		target = node110,
		update = function(parentSize)
			node110.Size = UDim2.new(20 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node110,
		target = corner_node110,
		update = function(parentSize)
			corner_node110.CornerRadius = UDim.new(9 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node111 = Runtime.managed(Instance.new("TextButton"))
	node111.Name = "volumeUp"
	node111.Selectable = true
	node111.Text = "+"
	CollectionService:AddTag(node111, "LumlBase")
	CollectionService:AddTag(node111, "volume-step")
	node111.LayoutOrder = 3
	local corner_node111 = Runtime.managed(Instance.new("UICorner"))
	corner_node111.CornerRadius = UDim.new(0, 0)
	corner_node111.Parent = node111
	node111.Parent = flow_node106
	table.insert(responsiveBindings, {
		parent = flow_node106,
		target = node111,
		update = function(parentSize)
			node111.Size = UDim2.new(34 / parentSize.X, 0, 34 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node111,
		target = corner_node111,
		update = function(parentSize)
			corner_node111.CornerRadius = UDim.new(10 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node112 = Runtime.managed(Instance.new("TextLabel"))
	node112.Name = "text_112"
	node112.Text = "Drag the handle or use the step buttons."
	CollectionService:AddTag(node112, "LumlBase")
	CollectionService:AddTag(node112, "slider-hint")
	node112.LayoutOrder = 3
	node112.Parent = flow_node102
	table.insert(responsiveBindings, {
		parent = flow_node102,
		target = node112,
		update = function(parentSize)
			node112.Size = UDim2.new(1, 0, 18 / parentSize.Y, 0)
		end,
	})

	local node113 = Runtime.managed(Instance.new("Frame"))
	node113.Name = "hotbarCard"
	node113.LayoutOrder = 10
	CollectionService:AddTag(node113, "LumlBase")
	CollectionService:AddTag(node113, "component-card")
	local flow_node113 = Runtime.managed(Instance.new("Frame"))
	flow_node113.Name = "__MochiFlow_node113"
	flow_node113.BackgroundTransparency = 1
	flow_node113.BorderSizePixel = 0
	flow_node113.Position = UDim2.new(0, 0, 0, 0)
	flow_node113.Size = UDim2.new(1, 0, 1, 0)
	flow_node113.Parent = node113
	local layout_node113 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node113.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node113.FillDirection = Enum.FillDirection.Vertical
	layout_node113.Wraps = false
	layout_node113.Padding = UDim.new(0, 0)
	layout_node113.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node113.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node113.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node113.Parent = flow_node113
	local padding_node113 = Runtime.managed(Instance.new("UIPadding"))
	padding_node113.PaddingTop = UDim.new(0, 0)
	padding_node113.PaddingRight = UDim.new(0, 0)
	padding_node113.PaddingBottom = UDim.new(0, 0)
	padding_node113.PaddingLeft = UDim.new(0, 0)
	padding_node113.Parent = node113
	local corner_node113 = Runtime.managed(Instance.new("UICorner"))
	corner_node113.CornerRadius = UDim.new(0, 0)
	corner_node113.Parent = node113
	node113.Parent = node10
	table.insert(responsiveBindings, {
		parent = node10,
		target = node113,
		update = function(parentSize)
			node113.Size = UDim2.new(1, 0, 270 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node113,
		target = layout_node113,
		update = function(parentSize)
			layout_node113.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node113,
		target = padding_node113,
		update = function(parentSize)
			padding_node113.PaddingTop = UDim.new(14 / parentSize.Y, 0)
			padding_node113.PaddingRight = UDim.new(14 / parentSize.X, 0)
			padding_node113.PaddingBottom = UDim.new(14 / parentSize.Y, 0)
			padding_node113.PaddingLeft = UDim.new(14 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node113,
		target = corner_node113,
		update = function(parentSize)
			corner_node113.CornerRadius = UDim.new(16 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node114 = Runtime.managed(Instance.new("TextLabel"))
	node114.Name = "text_114"
	node114.Text = "Hotbar"
	CollectionService:AddTag(node114, "LumlBase")
	CollectionService:AddTag(node114, "card-title")
	node114.LayoutOrder = 1
	node114.Parent = flow_node113
	table.insert(responsiveBindings, {
		parent = flow_node113,
		target = node114,
		update = function(parentSize)
			node114.Size = UDim2.new(1, 0, 23 / parentSize.Y, 0)
		end,
	})

	local node115 = Runtime.managed(Instance.new("Frame"))
	node115.Name = "frame_115"
	CollectionService:AddTag(node115, "LumlBase")
	CollectionService:AddTag(node115, "card-body")
	CollectionService:AddTag(node115, "hotbar-body")
	local flow_node115 = Runtime.managed(Instance.new("Frame"))
	flow_node115.Name = "__MochiFlow_node115"
	flow_node115.BackgroundTransparency = 1
	flow_node115.BorderSizePixel = 0
	flow_node115.Position = UDim2.new(0, 0, 0, 0)
	flow_node115.Size = UDim2.new(1, 0, 1, 0)
	flow_node115.Parent = node115
	local layout_node115 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node115.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node115.FillDirection = Enum.FillDirection.Vertical
	layout_node115.Wraps = false
	layout_node115.Padding = UDim.new(0, 0)
	layout_node115.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node115.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node115.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node115.Parent = flow_node115
	local flexItem_node115 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node115.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node115.GrowRatio = 1
	flexItem_node115.ShrinkRatio = 1
	flexItem_node115.Parent = node115
	node115.LayoutOrder = 2
	node115.Parent = flow_node113
	table.insert(responsiveBindings, {
		parent = flow_node115,
		target = layout_node115,
		update = function(parentSize)
			layout_node115.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})

	local node116 = Runtime.managed(Instance.new("Frame"))
	node116.Name = "frame_116"
	CollectionService:AddTag(node116, "LumlBase")
	CollectionService:AddTag(node116, "hotbar-row")
	local flow_node116 = Runtime.managed(Instance.new("Frame"))
	flow_node116.Name = "__MochiFlow_node116"
	flow_node116.BackgroundTransparency = 1
	flow_node116.BorderSizePixel = 0
	flow_node116.Position = UDim2.new(0, 0, 0, 0)
	flow_node116.Size = UDim2.new(1, 0, 1, 0)
	flow_node116.Parent = node116
	local layout_node116 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node116.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node116.FillDirection = Enum.FillDirection.Horizontal
	layout_node116.Wraps = false
	layout_node116.Padding = UDim.new(0, 0)
	layout_node116.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node116.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node116.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node116.Parent = flow_node116
	node116.LayoutOrder = 1
	node116.Parent = flow_node115
	table.insert(responsiveBindings, {
		parent = flow_node115,
		target = node116,
		update = function(parentSize)
			node116.Size = UDim2.new(1, 0, 76 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node116,
		target = layout_node116,
		update = function(parentSize)
			layout_node116.Padding = UDim.new(8 / parentSize.X, 0)
		end,
	})

	local node117 = Runtime.managed(Instance.new("TextButton"))
	node117.Name = "hotbarSword"
	node117.Selectable = true
	node117.Text = "1 / SWD"
	CollectionService:AddTag(node117, "LumlBase")
	CollectionService:AddTag(node117, "hotbar-slot")
	CollectionService:AddTag(node117, "hotbar-selected")
	node117.LayoutOrder = 1
	local corner_node117 = Runtime.managed(Instance.new("UICorner"))
	corner_node117.CornerRadius = UDim.new(0, 0)
	corner_node117.Parent = node117
	node117.Parent = flow_node116
	table.insert(responsiveBindings, {
		parent = flow_node116,
		target = node117,
		update = function(parentSize)
			node117.Size = UDim2.new(64 / parentSize.X, 0, 68 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node117,
		target = corner_node117,
		update = function(parentSize)
			corner_node117.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node118 = Runtime.managed(Instance.new("TextButton"))
	node118.Name = "hotbarBow"
	node118.Selectable = true
	node118.Text = "2 / BOW"
	CollectionService:AddTag(node118, "LumlBase")
	CollectionService:AddTag(node118, "hotbar-slot")
	node118.LayoutOrder = 2
	local corner_node118 = Runtime.managed(Instance.new("UICorner"))
	corner_node118.CornerRadius = UDim.new(0, 0)
	corner_node118.Parent = node118
	node118.Parent = flow_node116
	table.insert(responsiveBindings, {
		parent = flow_node116,
		target = node118,
		update = function(parentSize)
			node118.Size = UDim2.new(64 / parentSize.X, 0, 68 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node118,
		target = corner_node118,
		update = function(parentSize)
			corner_node118.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node119 = Runtime.managed(Instance.new("TextButton"))
	node119.Name = "hotbarPotion"
	node119.Selectable = true
	node119.Text = "3 / POT"
	CollectionService:AddTag(node119, "LumlBase")
	CollectionService:AddTag(node119, "hotbar-slot")
	node119.LayoutOrder = 3
	local corner_node119 = Runtime.managed(Instance.new("UICorner"))
	corner_node119.CornerRadius = UDim.new(0, 0)
	corner_node119.Parent = node119
	node119.Parent = flow_node116
	table.insert(responsiveBindings, {
		parent = flow_node116,
		target = node119,
		update = function(parentSize)
			node119.Size = UDim2.new(64 / parentSize.X, 0, 68 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node119,
		target = corner_node119,
		update = function(parentSize)
			corner_node119.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node120 = Runtime.managed(Instance.new("TextLabel"))
	node120.Name = "status"
	node120.Text = "SHOWCASE ONLY / NO GAMEPLAY SYSTEMS"
	CollectionService:AddTag(node120, "LumlBase")
	CollectionService:AddTag(node120, "status")
	node120.LayoutOrder = 4
	node120.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node120,
		update = function(parentSize)
			node120.Size = UDim2.new(1, 0, 18 / parentSize.Y, 0)
		end,
	})

	local node121 = Runtime.managed(Instance.new("Frame"))
	node121.Name = "toast"
	CollectionService:AddTag(node121, "LumlBase")
	CollectionService:AddTag(node121, "toast")
	local flow_node121 = Runtime.managed(Instance.new("Frame"))
	flow_node121.Name = "__MochiFlow_node121"
	flow_node121.BackgroundTransparency = 1
	flow_node121.BorderSizePixel = 0
	flow_node121.Position = UDim2.new(0, 0, 0, 0)
	flow_node121.Size = UDim2.new(1, 0, 1, 0)
	flow_node121.Parent = node121
	local layout_node121 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node121.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node121.FillDirection = Enum.FillDirection.Horizontal
	layout_node121.Wraps = false
	layout_node121.Padding = UDim.new(0, 0)
	layout_node121.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node121.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node121.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node121.Parent = flow_node121
	local corner_node121 = Runtime.managed(Instance.new("UICorner"))
	corner_node121.CornerRadius = UDim.new(0, 0)
	corner_node121.Parent = node121
	node121.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node121,
		update = function(parentSize)
			node121.Size = UDim2.new(270 / parentSize.X, 0, 42 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node121,
		target = corner_node121,
		update = function(parentSize)
			corner_node121.CornerRadius = UDim.new(12 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node121,
		update = function(parentSize)
			node121.Position = UDim2.new(0.5, 0, 1 - 42 / parentSize.Y, 0)
		end,
	})

	local node122 = Runtime.managed(Instance.new("TextLabel"))
	node122.Name = "toastText"
	node122.Text = "BOUGHT BABY DRAGON"
	CollectionService:AddTag(node122, "LumlBase")
	CollectionService:AddTag(node122, "toast-text")
	node122.LayoutOrder = 1
	node122.Parent = flow_node121
	table.insert(responsiveBindings, {
		parent = flow_node121,
		target = node122,
		update = function(parentSize)
			node122.Size = UDim2.new(1, 0, 18 / parentSize.Y, 0)
		end,
	})

	local node123 = Runtime.managed(Instance.new("Frame"))
	node123.Name = "dialogOverlay"
	CollectionService:AddTag(node123, "LumlBase")
	CollectionService:AddTag(node123, "dialog-overlay")
	local flow_node123 = Runtime.managed(Instance.new("Frame"))
	flow_node123.Name = "__MochiFlow_node123"
	flow_node123.BackgroundTransparency = 1
	flow_node123.BorderSizePixel = 0
	flow_node123.Position = UDim2.new(0, 0, 0, 0)
	flow_node123.Size = UDim2.new(1, 0, 1, 0)
	flow_node123.Parent = node123
	local layout_node123 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node123.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node123.FillDirection = Enum.FillDirection.Horizontal
	layout_node123.Wraps = false
	layout_node123.Padding = UDim.new(0, 0)
	layout_node123.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node123.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node123.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node123.Parent = flow_node123
	node123.Parent = node1

	local node124 = Runtime.managed(Instance.new("Frame"))
	node124.Name = "frame_124"
	CollectionService:AddTag(node124, "LumlBase")
	CollectionService:AddTag(node124, "dialog-panel")
	local flow_node124 = Runtime.managed(Instance.new("Frame"))
	flow_node124.Name = "__MochiFlow_node124"
	flow_node124.BackgroundTransparency = 1
	flow_node124.BorderSizePixel = 0
	flow_node124.Position = UDim2.new(0, 0, 0, 0)
	flow_node124.Size = UDim2.new(1, 0, 1, 0)
	flow_node124.Parent = node124
	local layout_node124 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node124.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node124.FillDirection = Enum.FillDirection.Vertical
	layout_node124.Wraps = false
	layout_node124.Padding = UDim.new(0, 0)
	layout_node124.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node124.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node124.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node124.Parent = flow_node124
	node124.LayoutOrder = 1
	local padding_node124 = Runtime.managed(Instance.new("UIPadding"))
	padding_node124.PaddingTop = UDim.new(0, 0)
	padding_node124.PaddingRight = UDim.new(0, 0)
	padding_node124.PaddingBottom = UDim.new(0, 0)
	padding_node124.PaddingLeft = UDim.new(0, 0)
	padding_node124.Parent = node124
	local corner_node124 = Runtime.managed(Instance.new("UICorner"))
	corner_node124.CornerRadius = UDim.new(0, 0)
	corner_node124.Parent = node124
	node124.Parent = flow_node123
	table.insert(responsiveBindings, {
		parent = flow_node123,
		target = node124,
		update = function(parentSize)
			node124.Size = UDim2.new(0.88, 0, 190 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node124,
		target = layout_node124,
		update = function(parentSize)
			layout_node124.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node124,
		target = padding_node124,
		update = function(parentSize)
			padding_node124.PaddingTop = UDim.new(18 / parentSize.Y, 0)
			padding_node124.PaddingRight = UDim.new(18 / parentSize.X, 0)
			padding_node124.PaddingBottom = UDim.new(18 / parentSize.Y, 0)
			padding_node124.PaddingLeft = UDim.new(18 / parentSize.X, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node124,
		target = corner_node124,
		update = function(parentSize)
			corner_node124.CornerRadius = UDim.new(18 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node125 = Runtime.managed(Instance.new("TextLabel"))
	node125.Name = "text_125"
	node125.Text = "Buy baby dragon?"
	CollectionService:AddTag(node125, "LumlBase")
	CollectionService:AddTag(node125, "dialog-title")
	node125.LayoutOrder = 1
	node125.Parent = flow_node124
	table.insert(responsiveBindings, {
		parent = flow_node124,
		target = node125,
		update = function(parentSize)
			node125.Size = UDim2.new(1, 0, 26 / parentSize.Y, 0)
		end,
	})

	local node126 = Runtime.managed(Instance.new("TextLabel"))
	node126.Name = "text_126"
	node126.Text = "This costs 500 coins."
	CollectionService:AddTag(node126, "LumlBase")
	CollectionService:AddTag(node126, "dialog-copy")
	node126.LayoutOrder = 2
	node126.Parent = flow_node124
	table.insert(responsiveBindings, {
		parent = flow_node124,
		target = node126,
		update = function(parentSize)
			node126.Size = UDim2.new(1, 0, 20 / parentSize.Y, 0)
		end,
	})

	local node127 = Runtime.managed(Instance.new("Frame"))
	node127.Name = "frame_127"
	CollectionService:AddTag(node127, "LumlBase")
	CollectionService:AddTag(node127, "dialog-actions")
	local flow_node127 = Runtime.managed(Instance.new("Frame"))
	flow_node127.Name = "__MochiFlow_node127"
	flow_node127.BackgroundTransparency = 1
	flow_node127.BorderSizePixel = 0
	flow_node127.Position = UDim2.new(0, 0, 0, 0)
	flow_node127.Size = UDim2.new(1, 0, 1, 0)
	flow_node127.Parent = node127
	local layout_node127 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node127.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node127.FillDirection = Enum.FillDirection.Horizontal
	layout_node127.Wraps = false
	layout_node127.Padding = UDim.new(0, 0)
	layout_node127.HorizontalAlignment = Enum.HorizontalAlignment.Right
	layout_node127.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node127.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node127.Parent = flow_node127
	node127.LayoutOrder = 3
	node127.Parent = flow_node124
	table.insert(responsiveBindings, {
		parent = flow_node124,
		target = node127,
		update = function(parentSize)
			node127.Size = UDim2.new(1, 0, 38 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node127,
		target = layout_node127,
		update = function(parentSize)
			layout_node127.Padding = UDim.new(8 / parentSize.X, 0)
		end,
	})

	local node128 = Runtime.managed(Instance.new("TextButton"))
	node128.Name = "dialogCancel"
	node128.Selectable = true
	node128.Text = "CANCEL"
	CollectionService:AddTag(node128, "LumlBase")
	CollectionService:AddTag(node128, "compact-button")
	CollectionService:AddTag(node128, "button-red")
	local flexItem_node128 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node128.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node128.GrowRatio = 1
	flexItem_node128.ShrinkRatio = 1
	flexItem_node128.Parent = node128
	node128.LayoutOrder = 1
	local corner_node128 = Runtime.managed(Instance.new("UICorner"))
	corner_node128.CornerRadius = UDim.new(0, 0)
	corner_node128.Parent = node128
	node128.Parent = flow_node127
	table.insert(responsiveBindings, {
		parent = flow_node127,
		target = node128,
		update = function(parentSize)
			node128.Size = UDim2.new(0, 0, 36 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node128,
		target = corner_node128,
		update = function(parentSize)
			corner_node128.CornerRadius = UDim.new(11 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local node129 = Runtime.managed(Instance.new("TextButton"))
	node129.Name = "dialogBuy"
	node129.Selectable = true
	node129.Text = "BUY"
	CollectionService:AddTag(node129, "LumlBase")
	CollectionService:AddTag(node129, "compact-button")
	CollectionService:AddTag(node129, "button-primary")
	local flexItem_node129 = Runtime.managed(Instance.new("UIFlexItem"))
	flexItem_node129.FlexMode = Enum.UIFlexMode.Custom
	flexItem_node129.GrowRatio = 1
	flexItem_node129.ShrinkRatio = 1
	flexItem_node129.Parent = node129
	node129.LayoutOrder = 2
	local corner_node129 = Runtime.managed(Instance.new("UICorner"))
	corner_node129.CornerRadius = UDim.new(0, 0)
	corner_node129.Parent = node129
	node129.Parent = flow_node127
	table.insert(responsiveBindings, {
		parent = flow_node127,
		target = node129,
		update = function(parentSize)
			node129.Size = UDim2.new(0, 0, 36 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node129,
		target = corner_node129,
		update = function(parentSize)
			corner_node129.CornerRadius = UDim.new(11 / math.min(parentSize.X, parentSize.Y), 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["app"] = node1,
		["componentScroll"] = node9,
		["componentGrid"] = node10,
		["componentLayout"] = node11,
		["buttonsCard"] = node12,
		["playButton"] = node16,
		["inventoryButton"] = node17,
		["rewardButton"] = node19,
		["leaveButton"] = node20,
		["lockedButton"] = node21,
		["hudCard"] = node22,
		["healthFill"] = node26,
		["healthValue"] = node27,
		["hitButton"] = node36,
		["inventoryCard"] = node37,
		["inventoryGrid"] = node40,
		["inventoryLayout"] = node41,
		["slotSword"] = node42,
		["slotShield"] = node43,
		["slotPotion"] = node44,
		["slotKey"] = node45,
		["slotApple"] = node46,
		["slotEmptyOne"] = node47,
		["slotEmptyTwo"] = node48,
		["slotEmptyThree"] = node49,
		["shopCard"] = node50,
		["shopBuyButton"] = node57,
		["settingsCard"] = node58,
		["sampleInput"] = node61,
		["musicToggle"] = node64,
		["soundToggle"] = node67,
		["tabsCard"] = node68,
		["petsTab"] = node72,
		["hatsTab"] = node73,
		["trailsTab"] = node74,
		["tabPane"] = node76,
		["leaderboard"] = node77,
		["questCard"] = node89,
		["questFill"] = node97,
		["questValue"] = node98,
		["collectGemButton"] = node99,
		["sliderCard"] = node100,
		["volumeValue"] = node105,
		["volumeDown"] = node107,
		["volumeTrack"] = node108,
		["volumeFill"] = node109,
		["volumeHandle"] = node110,
		["volumeUp"] = node111,
		["hotbarCard"] = node113,
		["hotbarSword"] = node117,
		["hotbarBow"] = node118,
		["hotbarPotion"] = node119,
		["status"] = node120,
		["toast"] = node121,
		["toastText"] = node122,
		["dialogOverlay"] = node123,
		["dialogCancel"] = node128,
		["dialogBuy"] = node129,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	return handle
end

return Gallery