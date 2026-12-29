local CollectionService = game:GetService("CollectionService")
local Runtime = require(script.Parent.MochiRuntime)

local Showcase = {}

function Showcase.mount(parent)
	if parent == nil then
		local player = game:GetService("Players").LocalPlayer
		if not player then
			error("UI modules must be mounted on a client or given an explicit parent.")
		end
		parent = player:WaitForChild("PlayerGui")
	end
	local screen = Runtime.managed(Instance.new("ScreenGui"))
	screen.Name = "Showcase"
	screen.ResetOnSpawn = false
	screen.IgnoreGuiInset = true
	screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	local styleSheet = Runtime.managed(Instance.new("StyleSheet"))
	styleSheet.Name = "ShowcaseStyles"
	styleSheet.Parent = screen
	local styleLink = Runtime.managed(Instance.new("StyleLink"))
	styleLink.Name = "ShowcaseStyleLink"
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
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(1, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".app::UIGradient", 10, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.164706, 0.105882, 0.388235)), ColorSequenceKeypoint.new(1, Color3.new(0.043137, 0.039216, 0.117647))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 70,
	})
	Runtime.addStyleRule(styleSheet, ".hud", 20, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".profile", 30, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".avatar", 40, {
		["BackgroundColor3"] = Color3.fromHex("ffc83d"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".avatar::UIStroke", 40, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".avatar::UICorner", 40, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".face", 50, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".who", 60, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".name", 70, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".track", 80, {
		["BackgroundColor3"] = Color3.fromHex("0d0a22"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".track::UICorner", 80, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".fill", 90, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0.64, 0, 1, 0),
	})
	Runtime.addStyleRule(styleSheet, ".fill::UIGradient", 90, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.270588, 0.784314, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.741176, 0.458824, 1))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".fill::UICorner", 90, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".wallet", 100, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".pill", 110, {
		["BackgroundColor3"] = Color3.fromHex("191433"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".pill::UIStroke", 110, {
		["Color"] = Color3.fromHex("4b3f8f"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".pill::UICorner", 110, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".money", 120, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".body", 130, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".nav", 140, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".tab", 150, {
		["BackgroundColor3"] = Color3.fromHex("191433"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".tab::UIStroke", 150, {
		["Color"] = Color3.fromHex("4b3f8f"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".tab::UICorner", 150, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".tab-on", 160, {
		["BackgroundColor3"] = Color3.fromHex("7b4dff"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".content", 170, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".page", 180, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".heading", 190, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".hero", 210, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".hero::UIGradient", 210, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.372549, 0.658824)), ColorSequenceKeypoint.new(0.5, Color3.new(0.482353, 0.301961, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.164706, 0.662745, 0.909804))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 45,
	})
	Runtime.addStyleRule(styleSheet, ".hero::UIStroke", 210, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".hero::UICorner", 210, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".season", 220, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".headline", 230, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".sub", 240, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".playWrap", 250, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".play", 260, {
		["BackgroundColor3"] = Color3.fromHex("35d07f"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".play::UIStroke", 260, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".play::UICorner", 260, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".modes", 270, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".mode", 280, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".mode::UIStroke", 280, {
		["Color"] = Color3.fromHex("4b3f8f"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".mode::UICorner", 280, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".solo", 290, {
		["BackgroundColor3"] = Color3.fromHex("1d5c8f"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".squad", 300, {
		["BackgroundColor3"] = Color3.fromHex("5a2f9e"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".boss", 310, {
		["BackgroundColor3"] = Color3.fromHex("99304f"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".shopRow", 320, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".petRow", 330, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".days", 340, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".day", 350, {
		["BackgroundColor3"] = Color3.fromHex("191433"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".day::UIStroke", 350, {
		["Color"] = Color3.fromHex("4b3f8f"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".day::UICorner", 350, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".claimed", 360, {
		["BackgroundColor3"] = Color3.fromHex("173d35"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".claimed::UIStroke", 360, {
		["Color"] = Color3.fromHex("35d07f"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".today", 370, {
		["BackgroundColor3"] = Color3.fromHex("6b3f0c"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".today::UIStroke", 370, {
		["Color"] = Color3.fromHex("ffc83d"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".dayName", 380, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".amount", 390, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".prize", 400, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".claim", 410, {
		["BackgroundColor3"] = Color3.fromHex("ff9f1c"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".claim::UIStroke", 410, {
		["Color"] = Color3.fromHex("ffffff"),
		["Transparency"] = 0,
		["Thickness"] = 4,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".claim::UICorner", 410, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".note", 420, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".toasts", 430, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".toast", 440, {
		["BackgroundColor3"] = Color3.fromHex("0d0a22"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".toast::UIStroke", 440, {
		["Color"] = Color3.fromHex("ffc83d"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".toast::UICorner", 440, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-card", 450, {
		["BackgroundColor3"] = Color3.fromHex("221b45"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-card::UIStroke", 450, {
		["Color"] = Color3.fromHex("4b3f8f"),
		["Transparency"] = 0,
		["Thickness"] = 2,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-card::UICorner", 450, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-art", 460, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-art::UICorner", 460, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-pink", 470, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-pink::UIGradient", 470, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.560784, 0.815686)), ColorSequenceKeypoint.new(1, Color3.new(0.607843, 0.247059, 0.839216))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-blue", 480, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-blue::UIGradient", 480, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.435294, 0.890196, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.203922, 0.345098, 0.839216))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-gold", 490, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-gold::UIGradient", 490, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.886275, 0.478431)), ColorSequenceKeypoint.new(1, Color3.new(0.94902, 0.47451, 0.168627))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-green", 500, {
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-green::UIGradient", 500, {
		["Color"] = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.65098, 0.968627, 0.482353)), ColorSequenceKeypoint.new(1, Color3.new(0.078431, 0.603922, 0.478431))}),
		["Transparency"] = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0)}),
		["Rotation"] = 90,
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-icon", 510, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-title", 520, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-tag", 530, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-buy", 540, {
		["BackgroundColor3"] = Color3.fromHex("35d07f"),
		["BackgroundTransparency"] = 0,
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-buy::UIStroke", 540, {
		["Color"] = Color3.fromHex("14804a"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-buy::UICorner", 540, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".PetCard-card", 550, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".PetCard-card::UICorner", 550, {
		["CornerRadius"] = UDim.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".PetCard-common", 560, {
		["BackgroundColor3"] = Color3.fromHex("2b3552"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".PetCard-common::UIStroke", 560, {
		["Color"] = Color3.fromHex("7f8db8"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".PetCard-rare", 570, {
		["BackgroundColor3"] = Color3.fromHex("15426b"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".PetCard-rare::UIStroke", 570, {
		["Color"] = Color3.fromHex("45c8ff"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".PetCard-epic", 580, {
		["BackgroundColor3"] = Color3.fromHex("3e1d6e"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".PetCard-epic::UIStroke", 580, {
		["Color"] = Color3.fromHex("bd75ff"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".PetCard-legendary", 590, {
		["BackgroundColor3"] = Color3.fromHex("6b3f0c"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".PetCard-legendary::UIStroke", 590, {
		["Color"] = Color3.fromHex("ffc83d"),
		["Transparency"] = 0,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
	})
	Runtime.addStyleRule(styleSheet, ".PetCard-icon", 600, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".PetCard-title", 610, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".PetCard-label", 620, {
		["Size"] = UDim2.new(0, 0, 0, 0),
	})
	Runtime.addStyleRule(styleSheet, ".tab-on:Hover", 640, {
		["BackgroundColor3"] = Color3.fromHex("8d63ff"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-buy:Hover", 710, {
		["BackgroundColor3"] = Color3.fromHex("4ae695"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, ".ShopCard-buy:Press", 720, {
		["BackgroundColor3"] = Color3.fromHex("27ab66"),
		["BackgroundTransparency"] = 0,
	})
	Runtime.addStyleRule(styleSheet, "#pageLobby", 760, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#pageShop", 760, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#pagePets", 760, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#pageRewards", 760, {
		["Position"] = UDim2.new(0, 0, 0, 0),
		["AnchorPoint"] = Vector2.new(0, 0),
	})
	Runtime.addStyleRule(styleSheet, "#toasts", 760, {
		["Position"] = UDim2.new(0.5, 0, 1, 0),
		["AnchorPoint"] = Vector2.new(0, 1),
	})
	Runtime.addStyleRule(styleSheet, "#text_5", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 32,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#playerName", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 16,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#coins", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 19,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#gems", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 19,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#tabLobby", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 19,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#tabShop", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 19,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#tabPets", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 19,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#tabRewards", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 19,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_24", 750, {
		["TextColor3"] = Color3.fromHex("fff3b0"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_25", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 52,
		["FontFace"] = Font.fromEnum(Enum.Font.LuckiestGuy),
	})
	Runtime.addStyleRule(styleSheet, "#status", 750, {
		["TextColor3"] = Color3.fromHex("f1ecff"),
		["TextTransparency"] = 0,
		["TextSize"] = 15,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#play", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 32,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#modeSolo", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#modeSquad", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#modeBoss", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 22,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_34", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 28,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#petHeading", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 28,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_41", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 28,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#claim", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 24,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_44", 750, {
		["TextColor3"] = Color3.fromHex("a9a1d6"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_template_template_node46_frame_4_5_text_5_7", 750, {
		["TextSize"] = 76,
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node46_text_7_5", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 19,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node46_text_8_5", 750, {
		["TextColor3"] = Color3.fromHex("a9a1d6"),
		["TextTransparency"] = 0,
		["TextSize"] = 13,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#button_template_node46_button_9_5", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 19,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node47_text_4_5", 750, {
		["TextSize"] = 58,
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node47_text_5_5", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.FredokaOne),
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node47_text_6_5", 750, {
		["TextColor3"] = Color3.fromHex("d5d0f5"),
		["TextTransparency"] = 0,
		["TextSize"] = 12,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node48_text_77_7", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node48_text_78_7", 750, {
		["TextSize"] = 42,
	})
	Runtime.addStyleRule(styleSheet, "#text_template_node48_text_79_7", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 14,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})
	Runtime.addStyleRule(styleSheet, "#text_node49", 750, {
		["TextColor3"] = Color3.fromHex("ffffff"),
		["TextTransparency"] = 0,
		["TextSize"] = 17,
		["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
	})

	local node1 = Runtime.managed(Instance.new("Frame"))
	node1.Name = "frame_1"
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
	layout_node1.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node1.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node1.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node1.Parent = flow_node1
	node1.Parent = screen
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = layout_node1,
		update = function(parentSize)
			layout_node1.Padding = UDim.new(12 / parentSize.Y, 0)
		end,
	})

	local node2 = Runtime.managed(Instance.new("Frame"))
	node2.Name = "frame_2"
	CollectionService:AddTag(node2, "LumlBase")
	CollectionService:AddTag(node2, "hud")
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
	layout_node2.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
	layout_node2.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node2.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node2.Parent = flow_node2
	node2.LayoutOrder = 1
	node2.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node2,
		update = function(parentSize)
			node2.Size = UDim2.new(880 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})

	local node3 = Runtime.managed(Instance.new("Frame"))
	node3.Name = "frame_3"
	CollectionService:AddTag(node3, "LumlBase")
	CollectionService:AddTag(node3, "profile")
	local flow_node3 = Runtime.managed(Instance.new("Frame"))
	flow_node3.Name = "__MochiFlow_node3"
	flow_node3.BackgroundTransparency = 1
	flow_node3.BorderSizePixel = 0
	flow_node3.Position = UDim2.new(0, 0, 0, 0)
	flow_node3.Size = UDim2.new(1, 0, 1, 0)
	flow_node3.Parent = node3
	local layout_node3 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node3.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node3.FillDirection = Enum.FillDirection.Horizontal
	layout_node3.Wraps = false
	layout_node3.Padding = UDim.new(0, 0)
	layout_node3.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node3.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node3.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node3.Parent = flow_node3
	node3.LayoutOrder = 1
	node3.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node3,
		update = function(parentSize)
			node3.Size = UDim2.new(290 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node3,
		target = layout_node3,
		update = function(parentSize)
			layout_node3.Padding = UDim.new(10 / parentSize.X, 0)
		end,
	})

	local node4 = Runtime.managed(Instance.new("Frame"))
	node4.Name = "frame_4"
	CollectionService:AddTag(node4, "LumlBase")
	CollectionService:AddTag(node4, "avatar")
	local flow_node4 = Runtime.managed(Instance.new("Frame"))
	flow_node4.Name = "__MochiFlow_node4"
	flow_node4.BackgroundTransparency = 1
	flow_node4.BorderSizePixel = 0
	flow_node4.Position = UDim2.new(0, 0, 0, 0)
	flow_node4.Size = UDim2.new(1, 0, 1, 0)
	flow_node4.Parent = node4
	local layout_node4 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node4.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node4.FillDirection = Enum.FillDirection.Horizontal
	layout_node4.Wraps = false
	layout_node4.Padding = UDim.new(0, 0)
	layout_node4.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node4.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node4.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node4.Parent = flow_node4
	node4.LayoutOrder = 1
	local corner_node4 = Runtime.managed(Instance.new("UICorner"))
	corner_node4.CornerRadius = UDim.new(0, 0)
	corner_node4.Parent = node4
	node4.Parent = flow_node3
	table.insert(responsiveBindings, {
		parent = flow_node3,
		target = node4,
		update = function(parentSize)
			node4.Size = UDim2.new(52 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node4,
		target = corner_node4,
		update = function(parentSize)
			corner_node4.CornerRadius = UDim.new(0, 26)
		end,
	})

	local node5 = Runtime.managed(Instance.new("TextLabel"))
	node5.Name = "text_5"
	node5.Text = "😎"
	CollectionService:AddTag(node5, "LumlBase")
	CollectionService:AddTag(node5, "face")
	node5.LayoutOrder = 1
	node5.Parent = flow_node4
	table.insert(responsiveBindings, {
		parent = flow_node4,
		target = node5,
		update = function(parentSize)
			node5.Size = UDim2.new(40 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})

	local node6 = Runtime.managed(Instance.new("Frame"))
	node6.Name = "frame_6"
	CollectionService:AddTag(node6, "LumlBase")
	CollectionService:AddTag(node6, "who")
	local flow_node6 = Runtime.managed(Instance.new("Frame"))
	flow_node6.Name = "__MochiFlow_node6"
	flow_node6.BackgroundTransparency = 1
	flow_node6.BorderSizePixel = 0
	flow_node6.Position = UDim2.new(0, 0, 0, 0)
	flow_node6.Size = UDim2.new(1, 0, 1, 0)
	flow_node6.Parent = node6
	local layout_node6 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node6.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node6.FillDirection = Enum.FillDirection.Vertical
	layout_node6.Wraps = false
	layout_node6.Padding = UDim.new(0, 0)
	layout_node6.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node6.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node6.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node6.Parent = flow_node6
	node6.LayoutOrder = 2
	node6.Parent = flow_node3
	table.insert(responsiveBindings, {
		parent = flow_node3,
		target = node6,
		update = function(parentSize)
			node6.Size = UDim2.new(220 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node6,
		target = layout_node6,
		update = function(parentSize)
			layout_node6.Padding = UDim.new(6 / parentSize.Y, 0)
		end,
	})

	local node7 = Runtime.managed(Instance.new("TextLabel"))
	node7.Name = "playerName"
	node7.Text = "Player  •  Lv 27"
	CollectionService:AddTag(node7, "LumlBase")
	CollectionService:AddTag(node7, "name")
	node7.LayoutOrder = 1
	node7.Parent = flow_node6
	table.insert(responsiveBindings, {
		parent = flow_node6,
		target = node7,
		update = function(parentSize)
			node7.Size = UDim2.new(220 / parentSize.X, 0, 20 / parentSize.Y, 0)
		end,
	})

	local node8 = Runtime.managed(Instance.new("Frame"))
	node8.Name = "frame_8"
	CollectionService:AddTag(node8, "LumlBase")
	CollectionService:AddTag(node8, "track")
	node8.LayoutOrder = 2
	local corner_node8 = Runtime.managed(Instance.new("UICorner"))
	corner_node8.CornerRadius = UDim.new(0, 0)
	corner_node8.Parent = node8
	node8.Parent = flow_node6
	table.insert(responsiveBindings, {
		parent = flow_node6,
		target = node8,
		update = function(parentSize)
			node8.Size = UDim2.new(200 / parentSize.X, 0, 10 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node8,
		target = corner_node8,
		update = function(parentSize)
			corner_node8.CornerRadius = UDim.new(0, 5)
		end,
	})

	local node9 = Runtime.managed(Instance.new("Frame"))
	node9.Name = "xpFill"
	CollectionService:AddTag(node9, "LumlBase")
	CollectionService:AddTag(node9, "fill")
	local corner_node9 = Runtime.managed(Instance.new("UICorner"))
	corner_node9.CornerRadius = UDim.new(0, 0)
	corner_node9.Parent = node9
	node9.Parent = node8
	table.insert(responsiveBindings, {
		parent = node9,
		target = corner_node9,
		update = function(parentSize)
			corner_node9.CornerRadius = UDim.new(0, 5)
		end,
	})

	local node10 = Runtime.managed(Instance.new("Frame"))
	node10.Name = "frame_10"
	CollectionService:AddTag(node10, "LumlBase")
	CollectionService:AddTag(node10, "wallet")
	local flow_node10 = Runtime.managed(Instance.new("Frame"))
	flow_node10.Name = "__MochiFlow_node10"
	flow_node10.BackgroundTransparency = 1
	flow_node10.BorderSizePixel = 0
	flow_node10.Position = UDim2.new(0, 0, 0, 0)
	flow_node10.Size = UDim2.new(1, 0, 1, 0)
	flow_node10.Parent = node10
	local layout_node10 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node10.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node10.FillDirection = Enum.FillDirection.Horizontal
	layout_node10.Wraps = false
	layout_node10.Padding = UDim.new(0, 0)
	layout_node10.HorizontalAlignment = Enum.HorizontalAlignment.Right
	layout_node10.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node10.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node10.Parent = flow_node10
	node10.LayoutOrder = 2
	node10.Parent = flow_node2
	table.insert(responsiveBindings, {
		parent = flow_node2,
		target = node10,
		update = function(parentSize)
			node10.Size = UDim2.new(312 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node10,
		target = layout_node10,
		update = function(parentSize)
			layout_node10.Padding = UDim.new(12 / parentSize.X, 0)
		end,
	})

	local node11 = Runtime.managed(Instance.new("Frame"))
	node11.Name = "frame_11"
	CollectionService:AddTag(node11, "LumlBase")
	CollectionService:AddTag(node11, "pill")
	local flow_node11 = Runtime.managed(Instance.new("Frame"))
	flow_node11.Name = "__MochiFlow_node11"
	flow_node11.BackgroundTransparency = 1
	flow_node11.BorderSizePixel = 0
	flow_node11.Position = UDim2.new(0, 0, 0, 0)
	flow_node11.Size = UDim2.new(1, 0, 1, 0)
	flow_node11.Parent = node11
	local layout_node11 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node11.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node11.FillDirection = Enum.FillDirection.Horizontal
	layout_node11.Wraps = false
	layout_node11.Padding = UDim.new(0, 0)
	layout_node11.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node11.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node11.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node11.Parent = flow_node11
	node11.LayoutOrder = 1
	local corner_node11 = Runtime.managed(Instance.new("UICorner"))
	corner_node11.CornerRadius = UDim.new(0, 0)
	corner_node11.Parent = node11
	node11.Parent = flow_node10
	table.insert(responsiveBindings, {
		parent = flow_node10,
		target = node11,
		update = function(parentSize)
			node11.Size = UDim2.new(150 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node11,
		target = corner_node11,
		update = function(parentSize)
			corner_node11.CornerRadius = UDim.new(0, 22)
		end,
	})

	local node12 = Runtime.managed(Instance.new("TextLabel"))
	node12.Name = "coins"
	node12.Text = "🪙 12500"
	CollectionService:AddTag(node12, "LumlBase")
	CollectionService:AddTag(node12, "money")
	node12.LayoutOrder = 1
	node12.Parent = flow_node11
	table.insert(responsiveBindings, {
		parent = flow_node11,
		target = node12,
		update = function(parentSize)
			node12.Size = UDim2.new(130 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})

	local node13 = Runtime.managed(Instance.new("Frame"))
	node13.Name = "frame_13"
	CollectionService:AddTag(node13, "LumlBase")
	CollectionService:AddTag(node13, "pill")
	local flow_node13 = Runtime.managed(Instance.new("Frame"))
	flow_node13.Name = "__MochiFlow_node13"
	flow_node13.BackgroundTransparency = 1
	flow_node13.BorderSizePixel = 0
	flow_node13.Position = UDim2.new(0, 0, 0, 0)
	flow_node13.Size = UDim2.new(1, 0, 1, 0)
	flow_node13.Parent = node13
	local layout_node13 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node13.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node13.FillDirection = Enum.FillDirection.Horizontal
	layout_node13.Wraps = false
	layout_node13.Padding = UDim.new(0, 0)
	layout_node13.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node13.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node13.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node13.Parent = flow_node13
	node13.LayoutOrder = 2
	local corner_node13 = Runtime.managed(Instance.new("UICorner"))
	corner_node13.CornerRadius = UDim.new(0, 0)
	corner_node13.Parent = node13
	node13.Parent = flow_node10
	table.insert(responsiveBindings, {
		parent = flow_node10,
		target = node13,
		update = function(parentSize)
			node13.Size = UDim2.new(150 / parentSize.X, 0, 44 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node13,
		target = corner_node13,
		update = function(parentSize)
			corner_node13.CornerRadius = UDim.new(0, 22)
		end,
	})

	local node14 = Runtime.managed(Instance.new("TextLabel"))
	node14.Name = "gems"
	node14.Text = "💎 340"
	CollectionService:AddTag(node14, "LumlBase")
	CollectionService:AddTag(node14, "money")
	node14.LayoutOrder = 1
	node14.Parent = flow_node13
	table.insert(responsiveBindings, {
		parent = flow_node13,
		target = node14,
		update = function(parentSize)
			node14.Size = UDim2.new(130 / parentSize.X, 0, 30 / parentSize.Y, 0)
		end,
	})

	local node15 = Runtime.managed(Instance.new("Frame"))
	node15.Name = "frame_15"
	CollectionService:AddTag(node15, "LumlBase")
	CollectionService:AddTag(node15, "body")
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
	layout_node15.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node15.Parent = flow_node15
	node15.LayoutOrder = 2
	node15.Parent = flow_node1
	table.insert(responsiveBindings, {
		parent = flow_node1,
		target = node15,
		update = function(parentSize)
			node15.Size = UDim2.new(880 / parentSize.X, 0, 364 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node15,
		target = layout_node15,
		update = function(parentSize)
			layout_node15.Padding = UDim.new(14 / parentSize.X, 0)
		end,
	})

	local node16 = Runtime.managed(Instance.new("Frame"))
	node16.Name = "frame_16"
	CollectionService:AddTag(node16, "LumlBase")
	CollectionService:AddTag(node16, "nav")
	local flow_node16 = Runtime.managed(Instance.new("Frame"))
	flow_node16.Name = "__MochiFlow_node16"
	flow_node16.BackgroundTransparency = 1
	flow_node16.BorderSizePixel = 0
	flow_node16.Position = UDim2.new(0, 0, 0, 0)
	flow_node16.Size = UDim2.new(1, 0, 1, 0)
	flow_node16.Parent = node16
	local layout_node16 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node16.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node16.FillDirection = Enum.FillDirection.Vertical
	layout_node16.Wraps = false
	layout_node16.Padding = UDim.new(0, 0)
	layout_node16.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node16.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node16.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node16.Parent = flow_node16
	node16.LayoutOrder = 1
	node16.Parent = flow_node15
	table.insert(responsiveBindings, {
		parent = flow_node15,
		target = node16,
		update = function(parentSize)
			node16.Size = UDim2.new(148 / parentSize.X, 0, 364 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node16,
		target = layout_node16,
		update = function(parentSize)
			layout_node16.Padding = UDim.new(10 / parentSize.Y, 0)
		end,
	})

	local node17 = Runtime.managed(Instance.new("TextButton"))
	node17.Name = "tabLobby"
	node17.Text = "🎮  Play"
	CollectionService:AddTag(node17, "LumlBase")
	CollectionService:AddTag(node17, "tab")
	CollectionService:AddTag(node17, "tab-on")
	node17.LayoutOrder = 1
	local corner_node17 = Runtime.managed(Instance.new("UICorner"))
	corner_node17.CornerRadius = UDim.new(0, 0)
	corner_node17.Parent = node17
	node17.Parent = flow_node16
	table.insert(responsiveBindings, {
		parent = flow_node16,
		target = node17,
		update = function(parentSize)
			node17.Size = UDim2.new(148 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node17,
		target = corner_node17,
		update = function(parentSize)
			corner_node17.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node18 = Runtime.managed(Instance.new("TextButton"))
	node18.Name = "tabShop"
	node18.Text = "🛒  Shop"
	CollectionService:AddTag(node18, "LumlBase")
	CollectionService:AddTag(node18, "tab")
	node18.LayoutOrder = 2
	local corner_node18 = Runtime.managed(Instance.new("UICorner"))
	corner_node18.CornerRadius = UDim.new(0, 0)
	corner_node18.Parent = node18
	node18.Parent = flow_node16
	table.insert(responsiveBindings, {
		parent = flow_node16,
		target = node18,
		update = function(parentSize)
			node18.Size = UDim2.new(148 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node18,
		target = corner_node18,
		update = function(parentSize)
			corner_node18.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node19 = Runtime.managed(Instance.new("TextButton"))
	node19.Name = "tabPets"
	node19.Text = "🐾  Pets"
	CollectionService:AddTag(node19, "LumlBase")
	CollectionService:AddTag(node19, "tab")
	node19.LayoutOrder = 3
	local corner_node19 = Runtime.managed(Instance.new("UICorner"))
	corner_node19.CornerRadius = UDim.new(0, 0)
	corner_node19.Parent = node19
	node19.Parent = flow_node16
	table.insert(responsiveBindings, {
		parent = flow_node16,
		target = node19,
		update = function(parentSize)
			node19.Size = UDim2.new(148 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node19,
		target = corner_node19,
		update = function(parentSize)
			corner_node19.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node20 = Runtime.managed(Instance.new("TextButton"))
	node20.Name = "tabRewards"
	node20.Text = "🎁  Daily"
	CollectionService:AddTag(node20, "LumlBase")
	CollectionService:AddTag(node20, "tab")
	node20.LayoutOrder = 4
	local corner_node20 = Runtime.managed(Instance.new("UICorner"))
	corner_node20.CornerRadius = UDim.new(0, 0)
	corner_node20.Parent = node20
	node20.Parent = flow_node16
	table.insert(responsiveBindings, {
		parent = flow_node16,
		target = node20,
		update = function(parentSize)
			node20.Size = UDim2.new(148 / parentSize.X, 0, 52 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node20,
		target = corner_node20,
		update = function(parentSize)
			corner_node20.CornerRadius = UDim.new(0, 16)
		end,
	})

	local node21 = Runtime.managed(Instance.new("Frame"))
	node21.Name = "frame_21"
	CollectionService:AddTag(node21, "LumlBase")
	CollectionService:AddTag(node21, "content")
	node21.LayoutOrder = 2
	node21.Parent = flow_node15
	table.insert(responsiveBindings, {
		parent = flow_node15,
		target = node21,
		update = function(parentSize)
			node21.Size = UDim2.new(718 / parentSize.X, 0, 364 / parentSize.Y, 0)
		end,
	})

	local node22 = Runtime.managed(Instance.new("Frame"))
	node22.Name = "pageLobby"
	CollectionService:AddTag(node22, "LumlBase")
	CollectionService:AddTag(node22, "page")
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
	layout_node22.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node22.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node22.Parent = flow_node22
	node22.Parent = node21
	table.insert(responsiveBindings, {
		parent = node21,
		target = node22,
		update = function(parentSize)
			node22.Size = UDim2.new(718 / parentSize.X, 0, 364 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node22,
		target = layout_node22,
		update = function(parentSize)
			layout_node22.Padding = UDim.new(12 / parentSize.Y, 0)
		end,
	})

	local node23 = Runtime.managed(Instance.new("Frame"))
	node23.Name = "frame_23"
	CollectionService:AddTag(node23, "LumlBase")
	CollectionService:AddTag(node23, "hero")
	local flow_node23 = Runtime.managed(Instance.new("Frame"))
	flow_node23.Name = "__MochiFlow_node23"
	flow_node23.BackgroundTransparency = 1
	flow_node23.BorderSizePixel = 0
	flow_node23.Position = UDim2.new(0, 0, 0, 0)
	flow_node23.Size = UDim2.new(1, 0, 1, 0)
	flow_node23.Parent = node23
	local layout_node23 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node23.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node23.FillDirection = Enum.FillDirection.Vertical
	layout_node23.Wraps = false
	layout_node23.Padding = UDim.new(0, 0)
	layout_node23.VerticalAlignment = Enum.VerticalAlignment.Center
	layout_node23.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node23.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node23.Parent = flow_node23
	node23.LayoutOrder = 1
	local corner_node23 = Runtime.managed(Instance.new("UICorner"))
	corner_node23.CornerRadius = UDim.new(0, 0)
	corner_node23.Parent = node23
	node23.Parent = flow_node22
	table.insert(responsiveBindings, {
		parent = flow_node22,
		target = node23,
		update = function(parentSize)
			node23.Size = UDim2.new(718 / parentSize.X, 0, 232 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node23,
		target = layout_node23,
		update = function(parentSize)
			layout_node23.Padding = UDim.new(6 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node23,
		target = corner_node23,
		update = function(parentSize)
			corner_node23.CornerRadius = UDim.new(0, 22)
		end,
	})

	local node24 = Runtime.managed(Instance.new("TextLabel"))
	node24.Name = "text_24"
	node24.Text = "SEASON 4  •  NEON SKIES"
	CollectionService:AddTag(node24, "LumlBase")
	CollectionService:AddTag(node24, "season")
	node24.LayoutOrder = 1
	node24.Parent = flow_node23
	table.insert(responsiveBindings, {
		parent = flow_node23,
		target = node24,
		update = function(parentSize)
			node24.Size = UDim2.new(600 / parentSize.X, 0, 20 / parentSize.Y, 0)
		end,
	})

	local node25 = Runtime.managed(Instance.new("TextLabel"))
	node25.Name = "text_25"
	node25.Text = "SKY ISLAND RUSH"
	CollectionService:AddTag(node25, "LumlBase")
	CollectionService:AddTag(node25, "headline")
	node25.LayoutOrder = 2
	node25.Parent = flow_node23
	table.insert(responsiveBindings, {
		parent = flow_node23,
		target = node25,
		update = function(parentSize)
			node25.Size = UDim2.new(660 / parentSize.X, 0, 58 / parentSize.Y, 0)
		end,
	})

	local node26 = Runtime.managed(Instance.new("TextLabel"))
	node26.Name = "status"
	node26.Text = "8 players online in your party region"
	CollectionService:AddTag(node26, "LumlBase")
	CollectionService:AddTag(node26, "sub")
	node26.LayoutOrder = 3
	node26.Parent = flow_node23
	table.insert(responsiveBindings, {
		parent = flow_node23,
		target = node26,
		update = function(parentSize)
			node26.Size = UDim2.new(600 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})

	local node27 = Runtime.managed(Instance.new("Frame"))
	node27.Name = "frame_27"
	CollectionService:AddTag(node27, "LumlBase")
	CollectionService:AddTag(node27, "playWrap")
	node27.LayoutOrder = 4
	node27.Parent = flow_node23
	table.insert(responsiveBindings, {
		parent = flow_node23,
		target = node27,
		update = function(parentSize)
			node27.Size = UDim2.new(250 / parentSize.X, 0, 66 / parentSize.Y, 0)
		end,
	})

	local node28 = Runtime.managed(Instance.new("TextButton"))
	node28.Name = "play"
	node28.Text = "▶  PLAY"
	CollectionService:AddTag(node28, "LumlBase")
	CollectionService:AddTag(node28, "play")
	local corner_node28 = Runtime.managed(Instance.new("UICorner"))
	corner_node28.CornerRadius = UDim.new(0, 0)
	corner_node28.Parent = node28
	node28.Parent = node27
	table.insert(responsiveBindings, {
		parent = node27,
		target = node28,
		update = function(parentSize)
			node28.Size = UDim2.new(250 / parentSize.X, 0, 66 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node28,
		target = corner_node28,
		update = function(parentSize)
			corner_node28.CornerRadius = UDim.new(0, 22)
		end,
	})

	local node29 = Runtime.managed(Instance.new("Frame"))
	node29.Name = "frame_29"
	CollectionService:AddTag(node29, "LumlBase")
	CollectionService:AddTag(node29, "modes")
	local flow_node29 = Runtime.managed(Instance.new("Frame"))
	flow_node29.Name = "__MochiFlow_node29"
	flow_node29.BackgroundTransparency = 1
	flow_node29.BorderSizePixel = 0
	flow_node29.Position = UDim2.new(0, 0, 0, 0)
	flow_node29.Size = UDim2.new(1, 0, 1, 0)
	flow_node29.Parent = node29
	local layout_node29 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node29.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node29.FillDirection = Enum.FillDirection.Horizontal
	layout_node29.Wraps = false
	layout_node29.Padding = UDim.new(0, 0)
	layout_node29.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node29.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node29.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node29.Parent = flow_node29
	node29.LayoutOrder = 2
	node29.Parent = flow_node22
	table.insert(responsiveBindings, {
		parent = flow_node22,
		target = node29,
		update = function(parentSize)
			node29.Size = UDim2.new(718 / parentSize.X, 0, 120 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node29,
		target = layout_node29,
		update = function(parentSize)
			layout_node29.Padding = UDim.new(12 / parentSize.X, 0)
		end,
	})

	local node30 = Runtime.managed(Instance.new("TextButton"))
	node30.Name = "modeSolo"
	node30.Text = "⚡ Solo Sprint"
	CollectionService:AddTag(node30, "LumlBase")
	CollectionService:AddTag(node30, "mode")
	CollectionService:AddTag(node30, "solo")
	node30.LayoutOrder = 1
	local corner_node30 = Runtime.managed(Instance.new("UICorner"))
	corner_node30.CornerRadius = UDim.new(0, 0)
	corner_node30.Parent = node30
	node30.Parent = flow_node29
	table.insert(responsiveBindings, {
		parent = flow_node29,
		target = node30,
		update = function(parentSize)
			node30.Size = UDim2.new(231 / parentSize.X, 0, 120 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node30,
		target = corner_node30,
		update = function(parentSize)
			corner_node30.CornerRadius = UDim.new(0, 18)
		end,
	})

	local node31 = Runtime.managed(Instance.new("TextButton"))
	node31.Name = "modeSquad"
	node31.Text = "🛡 Squad Battle"
	CollectionService:AddTag(node31, "LumlBase")
	CollectionService:AddTag(node31, "mode")
	CollectionService:AddTag(node31, "squad")
	node31.LayoutOrder = 2
	local corner_node31 = Runtime.managed(Instance.new("UICorner"))
	corner_node31.CornerRadius = UDim.new(0, 0)
	corner_node31.Parent = node31
	node31.Parent = flow_node29
	table.insert(responsiveBindings, {
		parent = flow_node29,
		target = node31,
		update = function(parentSize)
			node31.Size = UDim2.new(231 / parentSize.X, 0, 120 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node31,
		target = corner_node31,
		update = function(parentSize)
			corner_node31.CornerRadius = UDim.new(0, 18)
		end,
	})

	local node32 = Runtime.managed(Instance.new("TextButton"))
	node32.Name = "modeBoss"
	node32.Text = "🐉 Boss Raid"
	CollectionService:AddTag(node32, "LumlBase")
	CollectionService:AddTag(node32, "mode")
	CollectionService:AddTag(node32, "boss")
	node32.LayoutOrder = 3
	local corner_node32 = Runtime.managed(Instance.new("UICorner"))
	corner_node32.CornerRadius = UDim.new(0, 0)
	corner_node32.Parent = node32
	node32.Parent = flow_node29
	table.insert(responsiveBindings, {
		parent = flow_node29,
		target = node32,
		update = function(parentSize)
			node32.Size = UDim2.new(231 / parentSize.X, 0, 120 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node32,
		target = corner_node32,
		update = function(parentSize)
			corner_node32.CornerRadius = UDim.new(0, 18)
		end,
	})

	local node33 = Runtime.managed(Instance.new("Frame"))
	node33.Name = "pageShop"
	node33.Visible = false
	CollectionService:AddTag(node33, "LumlBase")
	CollectionService:AddTag(node33, "page")
	local flow_node33 = Runtime.managed(Instance.new("Frame"))
	flow_node33.Name = "__MochiFlow_node33"
	flow_node33.BackgroundTransparency = 1
	flow_node33.BorderSizePixel = 0
	flow_node33.Position = UDim2.new(0, 0, 0, 0)
	flow_node33.Size = UDim2.new(1, 0, 1, 0)
	flow_node33.Parent = node33
	local layout_node33 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node33.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node33.FillDirection = Enum.FillDirection.Vertical
	layout_node33.Wraps = false
	layout_node33.Padding = UDim.new(0, 0)
	layout_node33.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node33.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node33.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node33.Parent = flow_node33
	node33.Parent = node21
	table.insert(responsiveBindings, {
		parent = node21,
		target = node33,
		update = function(parentSize)
			node33.Size = UDim2.new(718 / parentSize.X, 0, 364 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node33,
		target = layout_node33,
		update = function(parentSize)
			layout_node33.Padding = UDim.new(12 / parentSize.Y, 0)
		end,
	})

	local node34 = Runtime.managed(Instance.new("TextLabel"))
	node34.Name = "text_34"
	node34.Text = "Featured Shop"
	CollectionService:AddTag(node34, "LumlBase")
	CollectionService:AddTag(node34, "heading")
	node34.LayoutOrder = 1
	node34.Parent = flow_node33
	table.insert(responsiveBindings, {
		parent = flow_node33,
		target = node34,
		update = function(parentSize)
			node34.Size = UDim2.new(718 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})

	local node35 = Runtime.managed(Instance.new("Frame"))
	node35.Name = "shopRow"
	CollectionService:AddTag(node35, "LumlBase")
	CollectionService:AddTag(node35, "row")
	CollectionService:AddTag(node35, "shopRow")
	local flow_node35 = Runtime.managed(Instance.new("Frame"))
	flow_node35.Name = "__MochiFlow_node35"
	flow_node35.BackgroundTransparency = 1
	flow_node35.BorderSizePixel = 0
	flow_node35.Position = UDim2.new(0, 0, 0, 0)
	flow_node35.Size = UDim2.new(1, 0, 1, 0)
	flow_node35.Parent = node35
	local layout_node35 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node35.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node35.FillDirection = Enum.FillDirection.Horizontal
	layout_node35.Wraps = false
	layout_node35.Padding = UDim.new(0, 0)
	layout_node35.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node35.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node35.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node35.Parent = flow_node35
	node35.LayoutOrder = 2
	node35.Parent = flow_node33
	table.insert(responsiveBindings, {
		parent = flow_node33,
		target = node35,
		update = function(parentSize)
			node35.Size = UDim2.new(718 / parentSize.X, 0, 312 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node35,
		target = layout_node35,
		update = function(parentSize)
			layout_node35.Padding = UDim.new(14 / parentSize.X, 0)
		end,
	})

	local node36 = Runtime.managed(Instance.new("Frame"))
	node36.Name = "pagePets"
	node36.Visible = false
	CollectionService:AddTag(node36, "LumlBase")
	CollectionService:AddTag(node36, "page")
	local flow_node36 = Runtime.managed(Instance.new("Frame"))
	flow_node36.Name = "__MochiFlow_node36"
	flow_node36.BackgroundTransparency = 1
	flow_node36.BorderSizePixel = 0
	flow_node36.Position = UDim2.new(0, 0, 0, 0)
	flow_node36.Size = UDim2.new(1, 0, 1, 0)
	flow_node36.Parent = node36
	local layout_node36 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node36.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node36.FillDirection = Enum.FillDirection.Vertical
	layout_node36.Wraps = false
	layout_node36.Padding = UDim.new(0, 0)
	layout_node36.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node36.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node36.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node36.Parent = flow_node36
	node36.Parent = node21
	table.insert(responsiveBindings, {
		parent = node21,
		target = node36,
		update = function(parentSize)
			node36.Size = UDim2.new(718 / parentSize.X, 0, 364 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node36,
		target = layout_node36,
		update = function(parentSize)
			layout_node36.Padding = UDim.new(12 / parentSize.Y, 0)
		end,
	})

	local node37 = Runtime.managed(Instance.new("TextLabel"))
	node37.Name = "petHeading"
	node37.Text = "Your Pets"
	CollectionService:AddTag(node37, "LumlBase")
	CollectionService:AddTag(node37, "heading")
	node37.LayoutOrder = 1
	node37.Parent = flow_node36
	table.insert(responsiveBindings, {
		parent = flow_node36,
		target = node37,
		update = function(parentSize)
			node37.Size = UDim2.new(718 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})

	local node38 = Runtime.managed(Instance.new("Frame"))
	node38.Name = "petTop"
	CollectionService:AddTag(node38, "LumlBase")
	CollectionService:AddTag(node38, "row")
	CollectionService:AddTag(node38, "petRow")
	local flow_node38 = Runtime.managed(Instance.new("Frame"))
	flow_node38.Name = "__MochiFlow_node38"
	flow_node38.BackgroundTransparency = 1
	flow_node38.BorderSizePixel = 0
	flow_node38.Position = UDim2.new(0, 0, 0, 0)
	flow_node38.Size = UDim2.new(1, 0, 1, 0)
	flow_node38.Parent = node38
	local layout_node38 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node38.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node38.FillDirection = Enum.FillDirection.Horizontal
	layout_node38.Wraps = false
	layout_node38.Padding = UDim.new(0, 0)
	layout_node38.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node38.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node38.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node38.Parent = flow_node38
	node38.LayoutOrder = 2
	node38.Parent = flow_node36
	table.insert(responsiveBindings, {
		parent = flow_node36,
		target = node38,
		update = function(parentSize)
			node38.Size = UDim2.new(718 / parentSize.X, 0, 150 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node38,
		target = layout_node38,
		update = function(parentSize)
			layout_node38.Padding = UDim.new(14 / parentSize.X, 0)
		end,
	})

	local node39 = Runtime.managed(Instance.new("Frame"))
	node39.Name = "petBottom"
	CollectionService:AddTag(node39, "LumlBase")
	CollectionService:AddTag(node39, "row")
	CollectionService:AddTag(node39, "petRow")
	local flow_node39 = Runtime.managed(Instance.new("Frame"))
	flow_node39.Name = "__MochiFlow_node39"
	flow_node39.BackgroundTransparency = 1
	flow_node39.BorderSizePixel = 0
	flow_node39.Position = UDim2.new(0, 0, 0, 0)
	flow_node39.Size = UDim2.new(1, 0, 1, 0)
	flow_node39.Parent = node39
	local layout_node39 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node39.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node39.FillDirection = Enum.FillDirection.Horizontal
	layout_node39.Wraps = false
	layout_node39.Padding = UDim.new(0, 0)
	layout_node39.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node39.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node39.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node39.Parent = flow_node39
	node39.LayoutOrder = 3
	node39.Parent = flow_node36
	table.insert(responsiveBindings, {
		parent = flow_node36,
		target = node39,
		update = function(parentSize)
			node39.Size = UDim2.new(718 / parentSize.X, 0, 150 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node39,
		target = layout_node39,
		update = function(parentSize)
			layout_node39.Padding = UDim.new(14 / parentSize.X, 0)
		end,
	})

	local node40 = Runtime.managed(Instance.new("Frame"))
	node40.Name = "pageRewards"
	node40.Visible = false
	CollectionService:AddTag(node40, "LumlBase")
	CollectionService:AddTag(node40, "page")
	local flow_node40 = Runtime.managed(Instance.new("Frame"))
	flow_node40.Name = "__MochiFlow_node40"
	flow_node40.BackgroundTransparency = 1
	flow_node40.BorderSizePixel = 0
	flow_node40.Position = UDim2.new(0, 0, 0, 0)
	flow_node40.Size = UDim2.new(1, 0, 1, 0)
	flow_node40.Parent = node40
	local layout_node40 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node40.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node40.FillDirection = Enum.FillDirection.Vertical
	layout_node40.Wraps = false
	layout_node40.Padding = UDim.new(0, 0)
	layout_node40.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node40.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout_node40.ItemLineAlignment = Enum.ItemLineAlignment.Center
	layout_node40.Parent = flow_node40
	node40.Parent = node21
	table.insert(responsiveBindings, {
		parent = node21,
		target = node40,
		update = function(parentSize)
			node40.Size = UDim2.new(718 / parentSize.X, 0, 364 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node40,
		target = layout_node40,
		update = function(parentSize)
			layout_node40.Padding = UDim.new(12 / parentSize.Y, 0)
		end,
	})

	local node41 = Runtime.managed(Instance.new("TextLabel"))
	node41.Name = "text_41"
	node41.Text = "Daily Rewards"
	CollectionService:AddTag(node41, "LumlBase")
	CollectionService:AddTag(node41, "heading")
	node41.LayoutOrder = 1
	node41.Parent = flow_node40
	table.insert(responsiveBindings, {
		parent = flow_node40,
		target = node41,
		update = function(parentSize)
			node41.Size = UDim2.new(718 / parentSize.X, 0, 40 / parentSize.Y, 0)
		end,
	})

	local node42 = Runtime.managed(Instance.new("Frame"))
	node42.Name = "days"
	CollectionService:AddTag(node42, "LumlBase")
	CollectionService:AddTag(node42, "row")
	CollectionService:AddTag(node42, "days")
	local flow_node42 = Runtime.managed(Instance.new("Frame"))
	flow_node42.Name = "__MochiFlow_node42"
	flow_node42.BackgroundTransparency = 1
	flow_node42.BorderSizePixel = 0
	flow_node42.Position = UDim2.new(0, 0, 0, 0)
	flow_node42.Size = UDim2.new(1, 0, 1, 0)
	flow_node42.Parent = node42
	local layout_node42 = Runtime.managed(Instance.new("UIListLayout"))
	layout_node42.SortOrder = Enum.SortOrder.LayoutOrder
	layout_node42.FillDirection = Enum.FillDirection.Horizontal
	layout_node42.Wraps = false
	layout_node42.Padding = UDim.new(0, 0)
	layout_node42.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout_node42.VerticalAlignment = Enum.VerticalAlignment.Top
	layout_node42.ItemLineAlignment = Enum.ItemLineAlignment.Stretch
	layout_node42.Parent = flow_node42
	node42.LayoutOrder = 2
	node42.Parent = flow_node40
	table.insert(responsiveBindings, {
		parent = flow_node40,
		target = node42,
		update = function(parentSize)
			node42.Size = UDim2.new(718 / parentSize.X, 0, 170 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = flow_node42,
		target = layout_node42,
		update = function(parentSize)
			layout_node42.Padding = UDim.new(10 / parentSize.X, 0)
		end,
	})

	local node43 = Runtime.managed(Instance.new("TextButton"))
	node43.Name = "claim"
	node43.Text = "CLAIM 500 COINS"
	CollectionService:AddTag(node43, "LumlBase")
	CollectionService:AddTag(node43, "claim")
	node43.LayoutOrder = 3
	local corner_node43 = Runtime.managed(Instance.new("UICorner"))
	corner_node43.CornerRadius = UDim.new(0, 0)
	corner_node43.Parent = node43
	node43.Parent = flow_node40
	table.insert(responsiveBindings, {
		parent = flow_node40,
		target = node43,
		update = function(parentSize)
			node43.Size = UDim2.new(300 / parentSize.X, 0, 62 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node43,
		target = corner_node43,
		update = function(parentSize)
			corner_node43.CornerRadius = UDim.new(0, 20)
		end,
	})

	local node44 = Runtime.managed(Instance.new("TextLabel"))
	node44.Name = "text_44"
	node44.Text = "Come back tomorrow to keep your streak."
	CollectionService:AddTag(node44, "LumlBase")
	CollectionService:AddTag(node44, "note")
	node44.LayoutOrder = 4
	node44.Parent = flow_node40
	table.insert(responsiveBindings, {
		parent = flow_node40,
		target = node44,
		update = function(parentSize)
			node44.Size = UDim2.new(718 / parentSize.X, 0, 22 / parentSize.Y, 0)
		end,
	})

	local node45 = Runtime.managed(Instance.new("Frame"))
	node45.Name = "toasts"
	node45.ZIndex = 20
	CollectionService:AddTag(node45, "LumlBase")
	CollectionService:AddTag(node45, "toasts")
	node45.Parent = node1
	table.insert(responsiveBindings, {
		parent = node1,
		target = node45,
		update = function(parentSize)
			node45.Size = UDim2.new(420 / parentSize.X, 0, 48 / parentSize.Y, 0)
		end,
	})
	table.insert(responsiveBindings, {
		parent = node1,
		target = node45,
		update = function(parentSize)
			node45.Position = UDim2.new(0.5, 0, 1 - 12 / parentSize.Y, 0)
		end,
	})

	local handle = Runtime.createHandle(screen, {
		["playerName"] = node7,
		["xpFill"] = node9,
		["coins"] = node12,
		["gems"] = node14,
		["tabLobby"] = node17,
		["tabShop"] = node18,
		["tabPets"] = node19,
		["tabRewards"] = node20,
		["pageLobby"] = node22,
		["status"] = node26,
		["play"] = node28,
		["modeSolo"] = node30,
		["modeSquad"] = node31,
		["modeBoss"] = node32,
		["pageShop"] = node33,
		["shopRow"] = node35,
		["pagePets"] = node36,
		["petHeading"] = node37,
		["petTop"] = node38,
		["petBottom"] = node39,
		["pageRewards"] = node40,
		["days"] = node42,
		["claim"] = node43,
		["toasts"] = node45,
	}, {}, function()
		if disconnectResponsive then disconnectResponsive() end
	end)
	handle.templates["ShopItem"] = function(templateParent, data)
		for _, child in if templateParent then templateParent:GetChildren() else {} do
			if string.sub(child.Name, 1, 12) == "__MochiFlow_" then templateParent = child break end
		end
		local node46 = Runtime.managed(Instance.new("Frame"))
		node46.Name = "frame_node46"
		CollectionService:AddTag(node46, "LumlBase")
		CollectionService:AddTag(node46, "ShopCard-card")
		local flow_node46 = Runtime.managed(Instance.new("Frame"))
		flow_node46.Name = "__MochiFlow_node46"
		flow_node46.BackgroundTransparency = 1
		flow_node46.BorderSizePixel = 0
		flow_node46.Position = UDim2.new(0, 0, 0, 0)
		flow_node46.Size = UDim2.new(1, 0, 1, 0)
		flow_node46.Parent = node46
		local layout_node46 = Runtime.managed(Instance.new("UIListLayout"))
		layout_node46.SortOrder = Enum.SortOrder.LayoutOrder
		layout_node46.FillDirection = Enum.FillDirection.Vertical
		layout_node46.Wraps = false
		layout_node46.Padding = UDim.new(0, 0)
		layout_node46.VerticalAlignment = Enum.VerticalAlignment.Top
		layout_node46.HorizontalAlignment = Enum.HorizontalAlignment.Center
		layout_node46.ItemLineAlignment = Enum.ItemLineAlignment.Center
		layout_node46.Parent = flow_node46
		local padding_node46 = Runtime.managed(Instance.new("UIPadding"))
		padding_node46.PaddingTop = UDim.new(0, 0)
		padding_node46.PaddingRight = UDim.new(0, 0)
		padding_node46.PaddingBottom = UDim.new(0, 0)
		padding_node46.PaddingLeft = UDim.new(0, 0)
		padding_node46.Parent = node46
		local corner_node46 = Runtime.managed(Instance.new("UICorner"))
		corner_node46.CornerRadius = UDim.new(0, 0)
		corner_node46.Parent = node46
		node46.Parent = templateParent
		table.insert(responsiveBindings, {
			parent = templateParent,
			target = node46,
			update = function(parentSize)
				node46.Size = UDim2.new(169 / parentSize.X, 0, 312 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = flow_node46,
			target = layout_node46,
			update = function(parentSize)
				layout_node46.Padding = UDim.new(8 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = node46,
			target = padding_node46,
			update = function(parentSize)
				padding_node46.PaddingTop = UDim.new(10 / parentSize.Y, 0)
				padding_node46.PaddingRight = UDim.new(10 / parentSize.X, 0)
				padding_node46.PaddingBottom = UDim.new(10 / parentSize.Y, 0)
				padding_node46.PaddingLeft = UDim.new(10 / parentSize.X, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = node46,
			target = corner_node46,
			update = function(parentSize)
				corner_node46.CornerRadius = UDim.new(0, 18)
			end,
		})
		local template_node46_frame_4_5 = Runtime.managed(Instance.new("Frame"))
		template_node46_frame_4_5.Name = "frame_template_node46_frame_4_5"
		CollectionService:AddTag(template_node46_frame_4_5, "LumlBase")
		CollectionService:AddTag(template_node46_frame_4_5, "ShopCard-art")
		CollectionService:AddTag(template_node46_frame_4_5, "ShopCard-art")
		local flow_template_node46_frame_4_5 = Runtime.managed(Instance.new("Frame"))
		flow_template_node46_frame_4_5.Name = "__MochiFlow_template_node46_frame_4_5"
		flow_template_node46_frame_4_5.BackgroundTransparency = 1
		flow_template_node46_frame_4_5.BorderSizePixel = 0
		flow_template_node46_frame_4_5.Position = UDim2.new(0, 0, 0, 0)
		flow_template_node46_frame_4_5.Size = UDim2.new(1, 0, 1, 0)
		flow_template_node46_frame_4_5.Parent = template_node46_frame_4_5
		local layout_template_node46_frame_4_5 = Runtime.managed(Instance.new("UIListLayout"))
		layout_template_node46_frame_4_5.SortOrder = Enum.SortOrder.LayoutOrder
		layout_template_node46_frame_4_5.FillDirection = Enum.FillDirection.Horizontal
		layout_template_node46_frame_4_5.Wraps = false
		layout_template_node46_frame_4_5.Padding = UDim.new(0, 0)
		layout_template_node46_frame_4_5.HorizontalAlignment = Enum.HorizontalAlignment.Center
		layout_template_node46_frame_4_5.VerticalAlignment = Enum.VerticalAlignment.Center
		layout_template_node46_frame_4_5.ItemLineAlignment = Enum.ItemLineAlignment.Center
		layout_template_node46_frame_4_5.Parent = flow_template_node46_frame_4_5
		template_node46_frame_4_5.LayoutOrder = 1
		local corner_template_node46_frame_4_5 = Runtime.managed(Instance.new("UICorner"))
		corner_template_node46_frame_4_5.CornerRadius = UDim.new(0, 0)
		corner_template_node46_frame_4_5.Parent = template_node46_frame_4_5
		template_node46_frame_4_5.Parent = flow_node46
		table.insert(responsiveBindings, {
			parent = flow_node46,
			target = template_node46_frame_4_5,
			update = function(parentSize)
				template_node46_frame_4_5.Size = UDim2.new(149 / parentSize.X, 0, 150 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = template_node46_frame_4_5,
			target = corner_template_node46_frame_4_5,
			update = function(parentSize)
				corner_template_node46_frame_4_5.CornerRadius = UDim.new(0, 14)
			end,
		})
		local template_template_node46_frame_4_5_text_5_7 = Runtime.managed(Instance.new("TextLabel"))
		template_template_node46_frame_4_5_text_5_7.Name = "text_template_template_node46_frame_4_5_text_5_7"
		template_template_node46_frame_4_5_text_5_7.Text = tostring(data["icon"])
		CollectionService:AddTag(template_template_node46_frame_4_5_text_5_7, "LumlBase")
		CollectionService:AddTag(template_template_node46_frame_4_5_text_5_7, "ShopCard-icon")
		template_template_node46_frame_4_5_text_5_7.LayoutOrder = 1
		template_template_node46_frame_4_5_text_5_7.Parent = flow_template_node46_frame_4_5
		table.insert(responsiveBindings, {
			parent = flow_template_node46_frame_4_5,
			target = template_template_node46_frame_4_5_text_5_7,
			update = function(parentSize)
				template_template_node46_frame_4_5_text_5_7.Size = UDim2.new(110 / parentSize.X, 0, 110 / parentSize.Y, 0)
			end,
		})
		local template_node46_text_7_5 = Runtime.managed(Instance.new("TextLabel"))
		template_node46_text_7_5.Name = "text_template_node46_text_7_5"
		template_node46_text_7_5.Text = tostring(data["title"])
		CollectionService:AddTag(template_node46_text_7_5, "LumlBase")
		CollectionService:AddTag(template_node46_text_7_5, "ShopCard-title")
		template_node46_text_7_5.LayoutOrder = 2
		template_node46_text_7_5.Parent = flow_node46
		table.insert(responsiveBindings, {
			parent = flow_node46,
			target = template_node46_text_7_5,
			update = function(parentSize)
				template_node46_text_7_5.Size = UDim2.new(149 / parentSize.X, 0, 26 / parentSize.Y, 0)
			end,
		})
		local template_node46_text_8_5 = Runtime.managed(Instance.new("TextLabel"))
		template_node46_text_8_5.Name = "text_template_node46_text_8_5"
		template_node46_text_8_5.Text = tostring(data["tag"])
		CollectionService:AddTag(template_node46_text_8_5, "LumlBase")
		CollectionService:AddTag(template_node46_text_8_5, "ShopCard-tag")
		template_node46_text_8_5.LayoutOrder = 3
		template_node46_text_8_5.Parent = flow_node46
		table.insert(responsiveBindings, {
			parent = flow_node46,
			target = template_node46_text_8_5,
			update = function(parentSize)
				template_node46_text_8_5.Size = UDim2.new(149 / parentSize.X, 0, 20 / parentSize.Y, 0)
			end,
		})
		local template_node46_button_9_5 = Runtime.managed(Instance.new("TextButton"))
		template_node46_button_9_5.Name = "button_template_node46_button_9_5"
		template_node46_button_9_5.Text = tostring(data["price"])
		CollectionService:AddTag(template_node46_button_9_5, "LumlBase")
		CollectionService:AddTag(template_node46_button_9_5, "ShopCard-buy")
		template_node46_button_9_5.LayoutOrder = 4
		local corner_template_node46_button_9_5 = Runtime.managed(Instance.new("UICorner"))
		corner_template_node46_button_9_5.CornerRadius = UDim.new(0, 0)
		corner_template_node46_button_9_5.Parent = template_node46_button_9_5
		template_node46_button_9_5.Parent = flow_node46
		table.insert(responsiveBindings, {
			parent = flow_node46,
			target = template_node46_button_9_5,
			update = function(parentSize)
				template_node46_button_9_5.Size = UDim2.new(149 / parentSize.X, 0, 46 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = template_node46_button_9_5,
			target = corner_template_node46_button_9_5,
			update = function(parentSize)
				corner_template_node46_button_9_5.CornerRadius = UDim.new(0, 14)
			end,
		})
		if refreshResponsive then refreshResponsive() end
		return node46
	end
	handle.templates["Pet"] = function(templateParent, data)
		for _, child in if templateParent then templateParent:GetChildren() else {} do
			if string.sub(child.Name, 1, 12) == "__MochiFlow_" then templateParent = child break end
		end
		local node47 = Runtime.managed(Instance.new("TextButton"))
		node47.Name = "button_node47"
		node47.Text = ""
		CollectionService:AddTag(node47, "LumlBase")
		CollectionService:AddTag(node47, "PetCard-card")
		CollectionService:AddTag(node47, "PetCard-card")
		local flow_node47 = Runtime.managed(Instance.new("Frame"))
		flow_node47.Name = "__MochiFlow_node47"
		flow_node47.BackgroundTransparency = 1
		flow_node47.BorderSizePixel = 0
		flow_node47.Position = UDim2.new(0, 0, 0, 0)
		flow_node47.Size = UDim2.new(1, 0, 1, 0)
		flow_node47.Parent = node47
		local layout_node47 = Runtime.managed(Instance.new("UIListLayout"))
		layout_node47.SortOrder = Enum.SortOrder.LayoutOrder
		layout_node47.FillDirection = Enum.FillDirection.Vertical
		layout_node47.Wraps = false
		layout_node47.Padding = UDim.new(0, 0)
		layout_node47.VerticalAlignment = Enum.VerticalAlignment.Center
		layout_node47.HorizontalAlignment = Enum.HorizontalAlignment.Center
		layout_node47.ItemLineAlignment = Enum.ItemLineAlignment.Center
		layout_node47.Parent = flow_node47
		local corner_node47 = Runtime.managed(Instance.new("UICorner"))
		corner_node47.CornerRadius = UDim.new(0, 0)
		corner_node47.Parent = node47
		node47.Parent = templateParent
		table.insert(responsiveBindings, {
			parent = templateParent,
			target = node47,
			update = function(parentSize)
				node47.Size = UDim2.new(169 / parentSize.X, 0, 150 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = flow_node47,
			target = layout_node47,
			update = function(parentSize)
				layout_node47.Padding = UDim.new(4 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = node47,
			target = corner_node47,
			update = function(parentSize)
				corner_node47.CornerRadius = UDim.new(0, 16)
			end,
		})
		local template_node47_text_4_5 = Runtime.managed(Instance.new("TextLabel"))
		template_node47_text_4_5.Name = "text_template_node47_text_4_5"
		template_node47_text_4_5.Text = tostring(data["icon"])
		CollectionService:AddTag(template_node47_text_4_5, "LumlBase")
		CollectionService:AddTag(template_node47_text_4_5, "PetCard-icon")
		template_node47_text_4_5.LayoutOrder = 1
		template_node47_text_4_5.Parent = flow_node47
		table.insert(responsiveBindings, {
			parent = flow_node47,
			target = template_node47_text_4_5,
			update = function(parentSize)
				template_node47_text_4_5.Size = UDim2.new(80 / parentSize.X, 0, 74 / parentSize.Y, 0)
			end,
		})
		local template_node47_text_5_5 = Runtime.managed(Instance.new("TextLabel"))
		template_node47_text_5_5.Name = "text_template_node47_text_5_5"
		template_node47_text_5_5.Text = tostring(data["title"])
		CollectionService:AddTag(template_node47_text_5_5, "LumlBase")
		CollectionService:AddTag(template_node47_text_5_5, "PetCard-title")
		template_node47_text_5_5.LayoutOrder = 2
		template_node47_text_5_5.Parent = flow_node47
		table.insert(responsiveBindings, {
			parent = flow_node47,
			target = template_node47_text_5_5,
			update = function(parentSize)
				template_node47_text_5_5.Size = UDim2.new(155 / parentSize.X, 0, 22 / parentSize.Y, 0)
			end,
		})
		local template_node47_text_6_5 = Runtime.managed(Instance.new("TextLabel"))
		template_node47_text_6_5.Name = "text_template_node47_text_6_5"
		template_node47_text_6_5.Text = tostring(data["label"])
		CollectionService:AddTag(template_node47_text_6_5, "LumlBase")
		CollectionService:AddTag(template_node47_text_6_5, "PetCard-label")
		template_node47_text_6_5.LayoutOrder = 3
		template_node47_text_6_5.Parent = flow_node47
		table.insert(responsiveBindings, {
			parent = flow_node47,
			target = template_node47_text_6_5,
			update = function(parentSize)
				template_node47_text_6_5.Size = UDim2.new(155 / parentSize.X, 0, 18 / parentSize.Y, 0)
			end,
		})
		if refreshResponsive then refreshResponsive() end
		return node47
	end
	handle.templates["Day"] = function(templateParent, data)
		for _, child in if templateParent then templateParent:GetChildren() else {} do
			if string.sub(child.Name, 1, 12) == "__MochiFlow_" then templateParent = child break end
		end
		local node48 = Runtime.managed(Instance.new("Frame"))
		node48.Name = "frame_node48"
		CollectionService:AddTag(node48, "LumlBase")
		CollectionService:AddTag(node48, "day")
		local flow_node48 = Runtime.managed(Instance.new("Frame"))
		flow_node48.Name = "__MochiFlow_node48"
		flow_node48.BackgroundTransparency = 1
		flow_node48.BorderSizePixel = 0
		flow_node48.Position = UDim2.new(0, 0, 0, 0)
		flow_node48.Size = UDim2.new(1, 0, 1, 0)
		flow_node48.Parent = node48
		local layout_node48 = Runtime.managed(Instance.new("UIListLayout"))
		layout_node48.SortOrder = Enum.SortOrder.LayoutOrder
		layout_node48.FillDirection = Enum.FillDirection.Vertical
		layout_node48.Wraps = false
		layout_node48.Padding = UDim.new(0, 0)
		layout_node48.VerticalAlignment = Enum.VerticalAlignment.Center
		layout_node48.HorizontalAlignment = Enum.HorizontalAlignment.Center
		layout_node48.ItemLineAlignment = Enum.ItemLineAlignment.Center
		layout_node48.Parent = flow_node48
		local corner_node48 = Runtime.managed(Instance.new("UICorner"))
		corner_node48.CornerRadius = UDim.new(0, 0)
		corner_node48.Parent = node48
		node48.Parent = templateParent
		table.insert(responsiveBindings, {
			parent = templateParent,
			target = node48,
			update = function(parentSize)
				node48.Size = UDim2.new(94 / parentSize.X, 0, 170 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = flow_node48,
			target = layout_node48,
			update = function(parentSize)
				layout_node48.Padding = UDim.new(10 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = node48,
			target = corner_node48,
			update = function(parentSize)
				corner_node48.CornerRadius = UDim.new(0, 16)
			end,
		})
		local template_node48_text_77_7 = Runtime.managed(Instance.new("TextLabel"))
		template_node48_text_77_7.Name = "text_template_node48_text_77_7"
		template_node48_text_77_7.Text = tostring(data["day"])
		CollectionService:AddTag(template_node48_text_77_7, "LumlBase")
		CollectionService:AddTag(template_node48_text_77_7, "dayName")
		template_node48_text_77_7.LayoutOrder = 1
		template_node48_text_77_7.Parent = flow_node48
		table.insert(responsiveBindings, {
			parent = flow_node48,
			target = template_node48_text_77_7,
			update = function(parentSize)
				template_node48_text_77_7.Size = UDim2.new(84 / parentSize.X, 0, 20 / parentSize.Y, 0)
			end,
		})
		local template_node48_text_78_7 = Runtime.managed(Instance.new("TextLabel"))
		template_node48_text_78_7.Name = "text_template_node48_text_78_7"
		template_node48_text_78_7.Text = tostring(data["icon"])
		CollectionService:AddTag(template_node48_text_78_7, "LumlBase")
		CollectionService:AddTag(template_node48_text_78_7, "prize")
		template_node48_text_78_7.LayoutOrder = 2
		template_node48_text_78_7.Parent = flow_node48
		table.insert(responsiveBindings, {
			parent = flow_node48,
			target = template_node48_text_78_7,
			update = function(parentSize)
				template_node48_text_78_7.Size = UDim2.new(60 / parentSize.X, 0, 60 / parentSize.Y, 0)
			end,
		})
		local template_node48_text_79_7 = Runtime.managed(Instance.new("TextLabel"))
		template_node48_text_79_7.Name = "text_template_node48_text_79_7"
		template_node48_text_79_7.Text = tostring(data["amount"])
		CollectionService:AddTag(template_node48_text_79_7, "LumlBase")
		CollectionService:AddTag(template_node48_text_79_7, "amount")
		template_node48_text_79_7.LayoutOrder = 3
		template_node48_text_79_7.Parent = flow_node48
		table.insert(responsiveBindings, {
			parent = flow_node48,
			target = template_node48_text_79_7,
			update = function(parentSize)
				template_node48_text_79_7.Size = UDim2.new(84 / parentSize.X, 0, 20 / parentSize.Y, 0)
			end,
		})
		if refreshResponsive then refreshResponsive() end
		return node48
	end
	handle.templates["Toast"] = function(templateParent, data)
		for _, child in if templateParent then templateParent:GetChildren() else {} do
			if string.sub(child.Name, 1, 12) == "__MochiFlow_" then templateParent = child break end
		end
		local node49 = Runtime.managed(Instance.new("TextLabel"))
		node49.Name = "text_node49"
		node49.Text = tostring(data["message"])
		CollectionService:AddTag(node49, "LumlBase")
		CollectionService:AddTag(node49, "toast")
		local corner_node49 = Runtime.managed(Instance.new("UICorner"))
		corner_node49.CornerRadius = UDim.new(0, 0)
		corner_node49.Parent = node49
		node49.Parent = templateParent
		table.insert(responsiveBindings, {
			parent = templateParent,
			target = node49,
			update = function(parentSize)
				node49.Size = UDim2.new(420 / parentSize.X, 0, 48 / parentSize.Y, 0)
			end,
		})
		table.insert(responsiveBindings, {
			parent = node49,
			target = corner_node49,
			update = function(parentSize)
				corner_node49.CornerRadius = UDim.new(0, 16)
			end,
		})
		if refreshResponsive then refreshResponsive() end
		return node49
	end

	screen.Parent = parent
	refreshResponsive, disconnectResponsive = Runtime.bindResponsive(screen, responsiveBindings)
	Runtime.animate(screen, "avatar", { { at = 0, values = { scale = 0.7 } }, { at = 1, values = { scale = 1 } } }, { duration = 0.5, style = Enum.EasingStyle.Back, direction = Enum.EasingDirection.Out, count = 1, alternate = false })
	Runtime.animate(screen, "pill", { { at = 0, values = { scale = 0.7 } }, { at = 1, values = { scale = 1 } } }, { duration = 0.5, style = Enum.EasingStyle.Back, direction = Enum.EasingDirection.Out, count = 1, alternate = false })
	Runtime.animate(screen, "playWrap", { { at = 0, values = { scale = 1 } }, { at = 0.5, values = { scale = 1.07 } }, { at = 1, values = { scale = 1 } } }, { duration = 1.4, style = Enum.EasingStyle.Sine, direction = Enum.EasingDirection.InOut, count = -1, alternate = false })
	Runtime.animate(screen, "tab", { { at = 0, values = { background = Color3.fromHex("2d2559"), scale = 1.05 } } }, { duration = 0.15, style = Enum.EasingStyle.Back, direction = Enum.EasingDirection.Out, count = 1, alternate = false, trigger = "hover" })
	Runtime.animate(screen, "play", { { at = 0, values = { background = Color3.fromHex("4ae695"), scale = 1.05 } } }, { duration = 0.12, style = Enum.EasingStyle.Back, direction = Enum.EasingDirection.Out, count = 1, alternate = false, trigger = "hover" })
	Runtime.animate(screen, "play", { { at = 0, values = { background = Color3.fromHex("27ab66"), scale = 0.94 } } }, { duration = 0.12, style = Enum.EasingStyle.Back, direction = Enum.EasingDirection.Out, count = 1, alternate = false, trigger = "active" })
	Runtime.animate(screen, "mode", { { at = 0, values = { scale = 1.05 } } }, { duration = 0.15, style = Enum.EasingStyle.Back, direction = Enum.EasingDirection.Out, count = 1, alternate = false, trigger = "hover" })
	Runtime.animate(screen, "claim", { { at = 0, values = { background = Color3.fromHex("ffb347"), scale = 1.05 } } }, { duration = 0.12, style = Enum.EasingStyle.Back, direction = Enum.EasingDirection.Out, count = 1, alternate = false, trigger = "hover" })
	Runtime.animate(screen, "claim", { { at = 0, values = { scale = 0.95 } } }, { duration = 0.12, style = Enum.EasingStyle.Back, direction = Enum.EasingDirection.Out, count = 1, alternate = false, trigger = "active" })
	Runtime.animate(screen, "ShopCard-card", { { at = 0, values = { scale = 1.04 } } }, { duration = 0.18, style = Enum.EasingStyle.Back, direction = Enum.EasingDirection.Out, count = 1, alternate = false, trigger = "hover" })
	Runtime.animate(screen, "PetCard-card", { { at = 0, values = { scale = 1.06 } } }, { duration = 0.15, style = Enum.EasingStyle.Back, direction = Enum.EasingDirection.Out, count = 1, alternate = false, trigger = "hover" })
	Runtime.animate(screen, "PetCard-card", { { at = 0, values = { scale = 0.95 } } }, { duration = 0.15, style = Enum.EasingStyle.Back, direction = Enum.EasingDirection.Out, count = 1, alternate = false, trigger = "active" })
	return handle
end

return Showcase