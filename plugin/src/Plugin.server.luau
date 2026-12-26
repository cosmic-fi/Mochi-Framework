local ChangeHistoryService = game:GetService("ChangeHistoryService")
local HttpService = game:GetService("HttpService")

local PROTOCOL = 2
local MAX_SCRIPT_SOURCE_LENGTH = 199999
local SERVER_URL = "http://localhost:34900/v2/sync"
local MANAGED_ATTRIBUTE = "MochiManaged"
local PROJECT_ID_ATTRIBUTE = "MochiProjectId"
local MANAGED_PROPERTIES_ATTRIBUTE = "MochiManagedProperties"

local toolbar = plugin:CreateToolbar("Mochi")
local TOOLBAR_ICON = "rbxassetid://140467371397819"
local toolbarButton = toolbar:CreateButton("Mochi Sync", "Connect to the Mochi project sync server", TOOLBAR_ICON)
local previewToolbarButton = toolbar:CreateButton("Mochi Preview", "Preview compiled Mochi UIs", TOOLBAR_ICON)
local widget = plugin:CreateDockWidgetPluginGuiAsync(
	"MochiSyncWidget",
	DockWidgetPluginGuiInfo.new(Enum.InitialDockState.Right, false, false, 410, 560, 340, 440)
)
widget.Title = "Mochi Sync"
local previewWidget = plugin:CreateDockWidgetPluginGuiAsync(
	"MochiPreviewWidget",
	DockWidgetPluginGuiInfo.new(Enum.InitialDockState.Right, false, false, 680, 720, 440, 360)
)
previewWidget.Title = "Mochi Preview"

local PREVIEW_SIDEBAR_WIDTH = 200
local PREVIEW_HEADER_HEIGHT = 42

local previewPanel = Instance.new("Frame")
previewPanel.Name = "PreviewPanel"
previewPanel.BackgroundColor3 = settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.MainBackground)
previewPanel.BorderSizePixel = 0
previewPanel.Size = UDim2.fromScale(1, 1)
previewPanel.Parent = previewWidget

local previewHeader = Instance.new("Frame")
previewHeader.Name = "PreviewHeader"
previewHeader.BackgroundTransparency = 1
previewHeader.Position = UDim2.fromOffset(12, 5)
previewHeader.Size = UDim2.new(1, -24, 0, 32)
previewHeader.Parent = previewPanel

local previewModuleLabel = Instance.new("TextLabel")
previewModuleLabel.Name = "ModuleLabel"
previewModuleLabel.BackgroundTransparency = 1
previewModuleLabel.Position = UDim2.fromOffset(0, 0)
previewModuleLabel.Size = UDim2.new(1, -292, 1, 0)
previewModuleLabel.Font = Enum.Font.GothamMedium
previewModuleLabel.Text = "No UI modules"
previewModuleLabel.TextColor3 = settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.MainText)
previewModuleLabel.TextSize = 14
previewModuleLabel.TextXAlignment = Enum.TextXAlignment.Left
previewModuleLabel.TextTruncate = Enum.TextTruncate.AtEnd
previewModuleLabel.Parent = previewHeader

local previewControls = Instance.new("Frame")
previewControls.Name = "PreviewControls"
previewControls.AnchorPoint = Vector2.new(1, 0)
previewControls.Position = UDim2.new(1, 0, 0, 0)
previewControls.Size = UDim2.new(0, 0, 1, 0)
previewControls.AutomaticSize = Enum.AutomaticSize.X
previewControls.BackgroundTransparency = 1
previewControls.Parent = previewHeader

local previewControlsLayout = Instance.new("UIListLayout")
previewControlsLayout.FillDirection = Enum.FillDirection.Horizontal
previewControlsLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
previewControlsLayout.VerticalAlignment = Enum.VerticalAlignment.Center
previewControlsLayout.Padding = UDim.new(0, 6)
previewControlsLayout.SortOrder = Enum.SortOrder.LayoutOrder
previewControlsLayout.Parent = previewControls

local previewControlOrder = 0
local function createPreviewControl(name, text, width, parent)
	previewControlOrder += 1
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(0, width, 1, 0)
	button.LayoutOrder = previewControlOrder
	button.BackgroundColor3 = settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.Button)
	button.BorderSizePixel = 0
	button.Font = Enum.Font.Gotham
	button.Text = text
	button.TextColor3 = settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.MainText)
	button.TextSize = 12
	button.Parent = parent
	return button
end

local previewZoomOutButton = createPreviewControl("ZoomOut", "-", 26, previewControls)
local previewZoomLabel = createPreviewControl("ZoomLevel", "100%", 44, previewControls)
previewZoomLabel.Active = false
previewZoomLabel.AutoButtonColor = false
local previewZoomInButton = createPreviewControl("ZoomIn", "+", 26, previewControls)
local previewZoomFitButton = createPreviewControl("ZoomFit", "Fit", 36, previewControls)
local previewSizeButton = createPreviewControl("ViewportSize", "Phone 390 x 844", 112, previewControls)

local previewSidebar = Instance.new("Frame")
previewSidebar.Name = "PreviewSidebar"
previewSidebar.Position = UDim2.fromOffset(0, PREVIEW_HEADER_HEIGHT)
previewSidebar.Size = UDim2.new(0, PREVIEW_SIDEBAR_WIDTH, 1, -PREVIEW_HEADER_HEIGHT)
previewSidebar.BackgroundColor3 = settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.MainBackground)
previewSidebar.BorderSizePixel = 0
previewSidebar.Parent = previewPanel

local previewSidebarTitle = Instance.new("TextLabel")
previewSidebarTitle.Name = "SidebarTitle"
previewSidebarTitle.Position = UDim2.fromOffset(12, 10)
previewSidebarTitle.Size = UDim2.new(1, -24, 0, 18)
previewSidebarTitle.BackgroundTransparency = 1
previewSidebarTitle.Font = Enum.Font.GothamMedium
previewSidebarTitle.Text = "UI FILES"
previewSidebarTitle.TextColor3 = settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.DimmedText)
previewSidebarTitle.TextSize = 10
previewSidebarTitle.TextXAlignment = Enum.TextXAlignment.Left
previewSidebarTitle.Parent = previewSidebar

local previewStatusLabel = Instance.new("TextLabel")
previewStatusLabel.Name = "PreviewStatus"
previewStatusLabel.Position = UDim2.fromOffset(12, 31)
previewStatusLabel.Size = UDim2.new(1, -24, 0, 38)
previewStatusLabel.BackgroundTransparency = 1
previewStatusLabel.Font = Enum.Font.Gotham
previewStatusLabel.Text = "Open Mochi Preview while mochi serve is running."
previewStatusLabel.TextColor3 = settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.SubText)
previewStatusLabel.TextSize = 11
previewStatusLabel.TextXAlignment = Enum.TextXAlignment.Left
previewStatusLabel.TextYAlignment = Enum.TextYAlignment.Top
previewStatusLabel.TextWrapped = true
previewStatusLabel.Parent = previewSidebar

local previewUiList = Instance.new("ScrollingFrame")
previewUiList.Name = "UIFileList"
previewUiList.Position = UDim2.fromOffset(0, 74)
previewUiList.Size = UDim2.new(1, 0, 1, -74)
previewUiList.BackgroundTransparency = 1
previewUiList.BorderSizePixel = 0
previewUiList.AutomaticCanvasSize = Enum.AutomaticSize.Y
previewUiList.CanvasSize = UDim2.new(0, 0, 0, 0)
previewUiList.ScrollBarThickness = 5
previewUiList.Parent = previewSidebar

local previewUiListPadding = Instance.new("UIPadding")
previewUiListPadding.PaddingTop = UDim.new(0, 4)
previewUiListPadding.PaddingBottom = UDim.new(0, 8)
previewUiListPadding.PaddingLeft = UDim.new(0, 8)
previewUiListPadding.PaddingRight = UDim.new(0, 8)
previewUiListPadding.Parent = previewUiList

local previewUiListLayout = Instance.new("UIListLayout")
previewUiListLayout.FillDirection = Enum.FillDirection.Vertical
previewUiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
previewUiListLayout.Padding = UDim.new(0, 4)
previewUiListLayout.Parent = previewUiList

local previewSidebarSeparator = Instance.new("Frame")
previewSidebarSeparator.Name = "SidebarSeparator"
previewSidebarSeparator.Position = UDim2.new(0, PREVIEW_SIDEBAR_WIDTH - 1, 0, PREVIEW_HEADER_HEIGHT)
previewSidebarSeparator.Size = UDim2.new(0, 1, 1, -PREVIEW_HEADER_HEIGHT)
previewSidebarSeparator.BackgroundColor3 = settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.Border)
previewSidebarSeparator.BorderSizePixel = 0
previewSidebarSeparator.Parent = previewPanel

local previewViewport = Instance.new("Frame")
previewViewport.Name = "PreviewViewport"
previewViewport.Position = UDim2.new(0, PREVIEW_SIDEBAR_WIDTH, 0, PREVIEW_HEADER_HEIGHT)
previewViewport.Size = UDim2.new(1, -PREVIEW_SIDEBAR_WIDTH, 1, -PREVIEW_HEADER_HEIGHT)
previewViewport.BackgroundColor3 = settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.MainBackground)
previewViewport.BorderSizePixel = 0
previewViewport.ClipsDescendants = true
previewViewport.Parent = previewPanel

local previewGrid = Instance.new("Frame")
previewGrid.Name = "PreviewGrid"
previewGrid.BackgroundTransparency = 1
previewGrid.BorderSizePixel = 0
previewGrid.Size = UDim2.fromScale(1, 1)
previewGrid.Visible = true
previewGrid.ZIndex = 1
previewGrid.Parent = previewViewport

local previewDiagnosticsLabel = Instance.new("TextLabel")
previewDiagnosticsLabel.Name = "PreviewDiagnostics"
previewDiagnosticsLabel.Position = UDim2.new(0, PREVIEW_SIDEBAR_WIDTH + 8, 1, -50)
previewDiagnosticsLabel.Size = UDim2.new(1, -PREVIEW_SIDEBAR_WIDTH - 16, 0, 42)
previewDiagnosticsLabel.BackgroundColor3 = settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.Button)
previewDiagnosticsLabel.BackgroundTransparency = 0.08
previewDiagnosticsLabel.BorderSizePixel = 0
previewDiagnosticsLabel.Font = Enum.Font.Code
previewDiagnosticsLabel.Text = ""
previewDiagnosticsLabel.TextColor3 = settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.DimmedText)
previewDiagnosticsLabel.TextSize = 11
previewDiagnosticsLabel.TextXAlignment = Enum.TextXAlignment.Left
previewDiagnosticsLabel.TextYAlignment = Enum.TextYAlignment.Top
previewDiagnosticsLabel.TextWrapped = true
previewDiagnosticsLabel.Visible = false
previewDiagnosticsLabel.ZIndex = 10
previewDiagnosticsLabel.Parent = previewPanel

local studioSettings = settings().Studio
local studioTheme = studioSettings.Theme
local palette = {}
local surfaceFrames = {}
local borderStrokes = {}
local mainTextLabels = {}
local mutedTextLabels = {}
local currentStatusState = "offline"
local hasProjectDiagnostics = false
local BRAND_COLOR = Color3.fromRGB(244, 119, 152)
local STATUS_COLORS = {
	offline = Color3.fromRGB(135, 145, 160),
	connecting = Color3.fromRGB(224, 160, 66),
	connected = Color3.fromRGB(65, 174, 119),
	warning = Color3.fromRGB(224, 160, 66),
	error = Color3.fromRGB(220, 82, 91),
}
local STATUS_BADGES = {
	offline = "OFFLINE",
	connecting = "CONNECTING",
	connected = "CONNECTED",
	warning = "ATTENTION",
	error = "SYNC ISSUE",
}

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.BackgroundColor3 = studioTheme:GetColor(Enum.StudioStyleGuideColor.MainBackground)
panel.BorderSizePixel = 0
panel.Size = UDim2.fromScale(1, 1)
panel.Parent = widget

local contentScroll = Instance.new("ScrollingFrame")
contentScroll.Name = "Content"
contentScroll.BackgroundTransparency = 1
contentScroll.BorderSizePixel = 0
contentScroll.Size = UDim2.fromScale(1, 1)
contentScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
contentScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
contentScroll.ScrollBarThickness = 6
contentScroll.Parent = panel

local content = Instance.new("Frame")
content.Name = "ContentLayout"
content.BackgroundTransparency = 1
content.Position = UDim2.fromOffset(8, 0)
content.Size = UDim2.new(1, -16, 0, 0)
content.AutomaticSize = Enum.AutomaticSize.Y
content.Parent = contentScroll

local contentPadding = Instance.new("UIPadding")
contentPadding.PaddingTop = UDim.new(0, 16)
contentPadding.PaddingBottom = UDim.new(0, 16)
contentPadding.PaddingLeft = UDim.new(0, 8)
contentPadding.PaddingRight = UDim.new(0, 8)
contentPadding.Parent = content

local contentLayout = Instance.new("UIListLayout")
contentLayout.FillDirection = Enum.FillDirection.Vertical
contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
contentLayout.Padding = UDim.new(0, 12)
contentLayout.Parent = content

local function createLabel(name, text, textSize, parent, colorRole)
	local label = Instance.new("TextLabel")
	label.Name = name
	label.BackgroundTransparency = 1
	label.Size = UDim2.new(1, 0, 0, 0)
	label.AutomaticSize = Enum.AutomaticSize.Y
	label.Font = Enum.Font.Gotham
	label.Text = text
	label.TextSize = textSize
	label.TextWrapped = true
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextYAlignment = Enum.TextYAlignment.Top
	label.Parent = parent
	if colorRole == "main" then
		table.insert(mainTextLabels, label)
	else
		table.insert(mutedTextLabels, label)
	end
	return label
end

local function createCard(name, layoutOrder)
	local card = Instance.new("Frame")
	card.Name = name
	card.BackgroundColor3 = studioTheme:GetColor(Enum.StudioStyleGuideColor.Button)
	card.BorderSizePixel = 0
	card.Size = UDim2.new(1, 0, 0, 0)
	card.AutomaticSize = Enum.AutomaticSize.Y
	card.LayoutOrder = layoutOrder
	card.Parent = content
	table.insert(surfaceFrames, card)

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = card

	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 1
	stroke.Transparency = 0.5
	stroke.Color = studioTheme:GetColor(Enum.StudioStyleGuideColor.Border)
	stroke.Parent = card
	table.insert(borderStrokes, stroke)

	local padding = Instance.new("UIPadding")
	padding.PaddingTop = UDim.new(0, 14)
	padding.PaddingBottom = UDim.new(0, 14)
	padding.PaddingLeft = UDim.new(0, 14)
	padding.PaddingRight = UDim.new(0, 14)
	padding.Parent = card

	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Vertical
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 7)
	layout.Parent = card

	return card
end

local header = Instance.new("Frame")
header.Name = "Header"
header.BackgroundTransparency = 1
header.Size = UDim2.new(1, 0, 0, 52)
header.LayoutOrder = 1
header.Parent = content

local brandMark = Instance.new("ImageLabel")
brandMark.Name = "BrandMark"
brandMark.BackgroundColor3 = BRAND_COLOR
brandMark.BorderSizePixel = 0
brandMark.Position = UDim2.fromOffset(0, 5)
brandMark.Size = UDim2.fromOffset(40, 40)
brandMark.Image = TOOLBAR_ICON
brandMark.ScaleType = Enum.ScaleType.Fit
brandMark.Parent = header

local brandMarkCorner = Instance.new("UICorner")
brandMarkCorner.CornerRadius = UDim.new(0, 11)
brandMarkCorner.Parent = brandMark

local brandTitle = Instance.new("TextLabel")
brandTitle.Name = "BrandTitle"
brandTitle.BackgroundTransparency = 1
brandTitle.Position = UDim2.fromOffset(52, 5)
brandTitle.Size = UDim2.new(1, -52, 0, 25)
brandTitle.Font = Enum.Font.GothamBold
brandTitle.Text = "Mochi Sync"
brandTitle.TextSize = 18
brandTitle.TextXAlignment = Enum.TextXAlignment.Left
brandTitle.Parent = header
table.insert(mainTextLabels, brandTitle)

local brandSubtitle = Instance.new("TextLabel")
brandSubtitle.Name = "BrandSubtitle"
brandSubtitle.BackgroundTransparency = 1
brandSubtitle.Position = UDim2.fromOffset(53, 29)
brandSubtitle.Size = UDim2.new(1, -53, 0, 17)
brandSubtitle.Font = Enum.Font.GothamMedium
brandSubtitle.Text = "LOCAL STUDIO BRIDGE"
brandSubtitle.TextSize = 10
brandSubtitle.TextXAlignment = Enum.TextXAlignment.Left
brandSubtitle.Parent = header
table.insert(mutedTextLabels, brandSubtitle)

local connectionCard = createCard("ConnectionCard", 2)
local statusHeader = Instance.new("Frame")
statusHeader.Name = "StatusHeader"
statusHeader.BackgroundTransparency = 1
statusHeader.Size = UDim2.new(1, 0, 0, 22)
statusHeader.LayoutOrder = 1
statusHeader.Parent = connectionCard

local statusIndicator = Instance.new("Frame")
statusIndicator.Name = "StatusIndicator"
statusIndicator.BackgroundColor3 = STATUS_COLORS.offline
statusIndicator.BorderSizePixel = 0
statusIndicator.Position = UDim2.fromOffset(0, 6)
statusIndicator.Size = UDim2.fromOffset(10, 10)
statusIndicator.Parent = statusHeader

local statusIndicatorCorner = Instance.new("UICorner")
statusIndicatorCorner.CornerRadius = UDim.new(1, 0)
statusIndicatorCorner.Parent = statusIndicator

local statusTitle = Instance.new("TextLabel")
statusTitle.Name = "StatusTitle"
statusTitle.BackgroundTransparency = 1
statusTitle.Position = UDim2.fromOffset(18, 0)
statusTitle.Size = UDim2.new(1, -110, 1, 0)
statusTitle.Font = Enum.Font.GothamSemibold
statusTitle.Text = "Ready to connect"
statusTitle.TextSize = 14
statusTitle.TextTruncate = Enum.TextTruncate.AtEnd
statusTitle.TextXAlignment = Enum.TextXAlignment.Left
statusTitle.Parent = statusHeader
table.insert(mainTextLabels, statusTitle)

local statusBadge = Instance.new("TextLabel")
statusBadge.Name = "StatusBadge"
statusBadge.AnchorPoint = Vector2.new(1, 0)
statusBadge.BackgroundColor3 = STATUS_COLORS.offline
statusBadge.BackgroundTransparency = 0.82
statusBadge.BorderSizePixel = 0
statusBadge.Position = UDim2.new(1, 0, 0, 1)
statusBadge.Size = UDim2.fromOffset(88, 20)
statusBadge.Font = Enum.Font.GothamBold
statusBadge.Text = STATUS_BADGES.offline
statusBadge.TextColor3 = STATUS_COLORS.offline
statusBadge.TextSize = 9
statusBadge.Parent = statusHeader

local statusBadgeCorner = Instance.new("UICorner")
statusBadgeCorner.CornerRadius = UDim.new(1, 0)
statusBadgeCorner.Parent = statusBadge

local statusLabel = createLabel(
	"Status",
	"Start `mochi serve` in your project, then connect.",
	13,
	connectionCard,
	"muted"
)
statusLabel.LayoutOrder = 2

local actions = Instance.new("Frame")
actions.Name = "Actions"
actions.BackgroundTransparency = 1
actions.Size = UDim2.new(1, 0, 0, 42)
actions.LayoutOrder = 3
actions.Parent = content

local connectButton = Instance.new("TextButton")
connectButton.Name = "Connect"
connectButton.BackgroundColor3 = BRAND_COLOR
connectButton.BorderSizePixel = 0
connectButton.Size = UDim2.new(1, 0, 1, 0)
connectButton.Font = Enum.Font.GothamSemibold
connectButton.Text = "Connect to project"
connectButton.TextColor3 = Color3.new(1, 1, 1)
connectButton.TextSize = 14
connectButton.AutoButtonColor = true
connectButton.Parent = actions

local connectButtonCorner = Instance.new("UICorner")
connectButtonCorner.CornerRadius = UDim.new(0, 8)
connectButtonCorner.Parent = connectButton

local disconnectButton = Instance.new("TextButton")
disconnectButton.Name = "Disconnect"
disconnectButton.BackgroundColor3 = studioTheme:GetColor(Enum.StudioStyleGuideColor.Button)
disconnectButton.BorderSizePixel = 0
disconnectButton.Position = UDim2.new(0.63, 6, 0, 0)
disconnectButton.Size = UDim2.new(0.37, -6, 1, 0)
disconnectButton.Font = Enum.Font.GothamSemibold
disconnectButton.Text = "Disconnect"
disconnectButton.TextColor3 = studioTheme:GetColor(Enum.StudioStyleGuideColor.ButtonText)
disconnectButton.TextSize = 13
disconnectButton.AutoButtonColor = true
disconnectButton.Visible = false
disconnectButton.Parent = actions

local disconnectButtonCorner = Instance.new("UICorner")
disconnectButtonCorner.CornerRadius = UDim.new(0, 8)
disconnectButtonCorner.Parent = disconnectButton

local disconnectButtonStroke = Instance.new("UIStroke")
disconnectButtonStroke.Thickness = 1
disconnectButtonStroke.Transparency = 0.4
disconnectButtonStroke.Color = studioTheme:GetColor(Enum.StudioStyleGuideColor.Border)
disconnectButtonStroke.Parent = disconnectButton

local serverCard = createCard("ServerCard", 4)
local serverCaption = createLabel("ServerCaption", "SYNC SERVER", 10, serverCard, "muted")
serverCaption.Font = Enum.Font.GothamBold
serverCaption.LayoutOrder = 1

local serverAddress = createLabel("ServerAddress", "http://localhost:34900", 14, serverCard, "main")
serverAddress.Font = Enum.Font.Code
serverAddress.LayoutOrder = 2

local serverHint = createLabel("ServerHint", "The plugin checks for changes once per second while connected.", 12, serverCard, "muted")
serverHint.LayoutOrder = 3

local projectCard = createCard("ProjectCard", 5)
local projectCaption = createLabel("ProjectCaption", "CURRENT PROJECT", 10, projectCard, "muted")
projectCaption.Font = Enum.Font.GothamBold
projectCaption.LayoutOrder = 1

local projectNameLabel = createLabel("ProjectName", "Nothing synced yet", 15, projectCard, "main")
projectNameLabel.Font = Enum.Font.GothamSemibold
projectNameLabel.LayoutOrder = 2

local revisionLabel = createLabel("Revision", "Connect to see revision and node details.", 12, projectCard, "muted")
revisionLabel.LayoutOrder = 3

local diagnosticCard = createCard("DiagnosticCard", 6)
local diagnosticCaption = createLabel("DiagnosticCaption", "DIAGNOSTICS", 10, diagnosticCard, "muted")
diagnosticCaption.Font = Enum.Font.GothamBold
diagnosticCaption.LayoutOrder = 1

local diagnosticsLabel = createLabel("DiagnosticText", "No project diagnostics.", 12, diagnosticCard, "muted")
diagnosticsLabel.Font = Enum.Font.Code
diagnosticsLabel.LayoutOrder = 2

local ownershipOverrideHint = createLabel("OwnershipOverrideHint", "", 11, diagnosticCard, "muted")
ownershipOverrideHint.LayoutOrder = 3
ownershipOverrideHint.Visible = false

local ownershipOverrideButton = Instance.new("TextButton")
ownershipOverrideButton.Name = "OwnershipOverrideButton"
ownershipOverrideButton.Size = UDim2.new(1, 0, 0, 34)
ownershipOverrideButton.BackgroundColor3 = Color3.fromRGB(190, 112, 38)
ownershipOverrideButton.BorderSizePixel = 0
ownershipOverrideButton.Font = Enum.Font.GothamSemibold
ownershipOverrideButton.Text = "Confirm override & sync"
ownershipOverrideButton.TextColor3 = Color3.new(1, 1, 1)
ownershipOverrideButton.TextSize = 12
ownershipOverrideButton.LayoutOrder = 4
ownershipOverrideButton.Visible = false
ownershipOverrideButton.Parent = diagnosticCard
local ownershipOverrideCorner = Instance.new("UICorner")
ownershipOverrideCorner.CornerRadius = UDim.new(0, 8)
ownershipOverrideCorner.Parent = ownershipOverrideButton

local function applyTheme()
	studioTheme = studioSettings.Theme
	palette = {
		background = studioTheme:GetColor(Enum.StudioStyleGuideColor.MainBackground),
		surface = studioTheme:GetColor(Enum.StudioStyleGuideColor.Button),
		text = studioTheme:GetColor(Enum.StudioStyleGuideColor.MainText),
		muted = studioTheme:GetColor(Enum.StudioStyleGuideColor.SubText),
		border = studioTheme:GetColor(Enum.StudioStyleGuideColor.Border),
		buttonText = studioTheme:GetColor(Enum.StudioStyleGuideColor.ButtonText),
	}
	panel.BackgroundColor3 = palette.background
	for _, frame in ipairs(surfaceFrames) do
		frame.BackgroundColor3 = palette.surface
	end
	for _, stroke in ipairs(borderStrokes) do
		stroke.Color = palette.border
	end
	disconnectButton.BackgroundColor3 = palette.surface
	disconnectButton.TextColor3 = palette.buttonText
	disconnectButtonStroke.Color = palette.border
	for _, label in ipairs(mainTextLabels) do
		label.TextColor3 = palette.text
	end
	for _, label in ipairs(mutedTextLabels) do
		label.TextColor3 = palette.muted
	end
	statusLabel.TextColor3 = palette.muted
	if currentStatusState == "error" then
		diagnosticsLabel.TextColor3 = STATUS_COLORS.error
	elseif hasProjectDiagnostics then
		diagnosticsLabel.TextColor3 = palette.text
	else
		diagnosticsLabel.TextColor3 = palette.muted
	end
end

local themeConnection = studioSettings.ThemeChanged:Connect(applyTheme)
applyTheme()

local connected = false
local requestInFlight = false
local revision = 0
local activeProjectId = nil
local activeProjectName = nil
local activeNodeCount = 0
local pendingOwnership = nil
local approvedProjectIds = {}
local approvedTargetProjectId = nil

local function clearOwnershipApproval()
	pendingOwnership = nil
	approvedProjectIds = {}
	approvedTargetProjectId = nil
	ownershipOverrideButton.Visible = false
	ownershipOverrideHint.Visible = false
end

local function parseOwnershipConflict(message)
	return string.match(
		message,
		"Target path (.-) belongs to another Mochi project %((.-)%), not active project (.-)%. No changes were applied"
	)
end

local function formatStatusDetail(message)
	local managedPath, ownerProjectId, activeProjectId = parseOwnershipConflict(message)
	if managedPath then
		return "Target path: "
			.. managedPath
			.. "\nThis instance belongs to Mochi project "
			.. ownerProjectId
			.. ", while the server is project "
			.. activeProjectId
			.. ". Restore the original mochi.project.json id to continue that project, or confirm the override to transfer ownership of these Mochi-managed instances."
	end
	local targetPath = string.match(message, "target name (.-)%. No changes were applied")
	if targetPath then
		return "Target path: "
			.. targetPath
			.. "\nMochi will not overwrite or adopt unmanaged instances. Rename or remove this instance in Explorer, or choose a different target in mochi.project.json."
	end
	return message
end

local function setStatus(state, title, detail)
	currentStatusState = state
	local stateColor = STATUS_COLORS[state] or STATUS_COLORS.offline
	statusIndicator.BackgroundColor3 = stateColor
	statusBadge.BackgroundColor3 = stateColor
	statusBadge.TextColor3 = stateColor
	statusBadge.Text = STATUS_BADGES[state] or STATUS_BADGES.offline
	statusTitle.Text = title
	statusLabel.Text = detail
	connectButton.Visible = not connected
	disconnectButton.Visible = connected
	ownershipOverrideButton.Visible = pendingOwnership ~= nil
	ownershipOverrideHint.Visible = pendingOwnership ~= nil
	if connected then
		connectButton.Size = UDim2.new(0.63, -6, 1, 0)
	else
		connectButton.Size = UDim2.new(1, 0, 1, 0)
	end
	if state == "error" then
		diagnosticsLabel.Text = formatStatusDetail(detail)
		diagnosticsLabel.TextColor3 = stateColor
	end
end

local function showDiagnostics(items)
	local lines = {}
	for _, diagnostic in ipairs(items) do
		local file = type(diagnostic.file) == "string" and diagnostic.file or "<unknown>"
		local line = type(diagnostic.line) == "number" and diagnostic.line or 1
		local column = type(diagnostic.column) == "number" and diagnostic.column or 1
		local message = type(diagnostic.message) == "string" and diagnostic.message or "Unknown project diagnostic."
		local suggestedFix = type(diagnostic.suggestedFix) == "string" and diagnostic.suggestedFix or ""
		table.insert(lines, string.format("%s:%d:%d %s", file, line, column, message))
		if suggestedFix ~= "" then
			table.insert(lines, "  Suggested fix: " .. suggestedFix)
		end
	end
	hasProjectDiagnostics = #lines > 0
	diagnosticsLabel.Text = #lines > 0 and table.concat(lines, "\n") or "No project diagnostics."
	diagnosticsLabel.TextColor3 = #lines > 0 and palette.text or palette.muted
end

local function setProjectSummary(name, revisionValue, nodeCount)
	if not name then
		projectNameLabel.Text = "Nothing synced yet"
		revisionLabel.Text = "Connect to see revision and node details."
		return
	end
	projectNameLabel.Text = name
	revisionLabel.Text = string.format("Revision %d  |  %d project nodes", revisionValue, nodeCount)
end

local function splitPath(value)
	if type(value) ~= "string" or value == "" or value:sub(1, 1) == "/"
		or value:sub(-1) == "/" or string.find(value, "\\", 1, true) then
		error("Project paths must be non-empty relative paths using forward slashes.")
	end
	local segments = {}
	for segment in string.gmatch(value, "[^/]+") do
		if segment == "." or segment == ".." or string.find(segment, "%c") then
			error("Project paths cannot contain dot segments or control characters.")
		end
		table.insert(segments, segment)
	end
	if #segments == 0 or table.concat(segments, "/") ~= value then
		error("Project paths must not contain empty segments.")
	end
	return segments
end

local function getServiceRoot(serviceName)
	local ok, service = pcall(function()
		return game:GetService(serviceName)
	end)
	if not ok then
		error("Invalid project service: " .. serviceName)
	end
	return service
end

local function getInstanceAtPath(segments)
	local current = getServiceRoot(segments[1])
	for index = 2, #segments do
		local parent = current
		local name = segments[index]
		local match = nil
		for _, child in ipairs(parent:GetChildren()) do
			if child.Name == name then
				if match then
					error("Multiple instances share target path segment " .. name .. ".")
				end
				match = child
			end
		end
		current = match
		if not current then
			return nil
		end
	end
	return current
end

local function getParentAtPath(segments)
	local parentSegments = {}
	for index = 1, #segments - 1 do
		table.insert(parentSegments, segments[index])
	end
	return getInstanceAtPath(parentSegments)
end

local function pathForInstance(instance)
	local segments = {}
	local current = instance
	while current and current ~= game do
		table.insert(segments, 1, current.Name)
		current = current.Parent
	end
	if current ~= game then
		return nil
	end
	return table.concat(segments, "/")
end

local function isSameProjectManaged(instance, projectId)
	return instance:GetAttribute(MANAGED_ATTRIBUTE) == true
		and instance:GetAttribute(PROJECT_ID_ATTRIBUTE) == projectId
end

local function isManagedForCurrentOrApprovedProject(instance, projectId, approvedIds)
	if instance:GetAttribute(MANAGED_ATTRIBUTE) ~= true then
		return false
	end
	local ownerProjectId = instance:GetAttribute(PROJECT_ID_ATTRIBUTE)
	return ownerProjectId == projectId
		or (type(ownerProjectId) == "string" and approvedIds[ownerProjectId] == true)
end

local function isProjectId(value)
	return type(value) == "string"
		and string.match(value, "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") ~= nil
end

local function hasExactKeys(value, expected)
	if type(value) ~= "table" then
		return false
	end
	local allowed = {}
	for _, key in ipairs(expected) do
		allowed[key] = true
	end
	local count = 0
	for key in pairs(value) do
		if type(key) ~= "string" or not allowed[key] then
			return false
		end
		count += 1
	end
	return count == #expected
end

local function validateArray(value, label)
	if type(value) ~= "table" then
		error(label .. " must be a contiguous array.")
	end
	local count = 0
	local maximumIndex = 0
	for key in pairs(value) do
		if type(key) ~= "number" or key ~= key or key == math.huge or key == -math.huge
			or key < 1 or key % 1 ~= 0 then
			error(label .. " must be a contiguous array.")
		end
		count += 1
		maximumIndex = math.max(maximumIndex, key)
	end
	if count ~= maximumIndex then
		error(label .. " must be a contiguous array.")
	end
	return count
end

local function isFiniteNumber(value)
	return type(value) == "number" and value == value
		and value ~= math.huge and value ~= -math.huge
end

local function requireFinite(value, label)
	if not isFiniteNumber(value) then
		error(label .. " must be a finite number.")
	end
	return value
end

local function decodeUDim(value, label)
	if not hasExactKeys(value, { "scale", "offset" }) then
		error(label .. " must contain exactly scale and offset.")
	end
	return requireFinite(value.scale, label .. ".scale"), requireFinite(value.offset, label .. ".offset")
end

local function decodePropertyValue(value)
	local valueType = type(value)
	if valueType == "string" or valueType == "boolean" then
		return value
	elseif valueType == "number" then
		return requireFinite(value, "Property value")
	elseif valueType ~= "table" or type(value["$type"]) ~= "string" then
		error("Property values must be primitives or supported tagged Roblox values.")
	end

	if value["$type"] == "Color3" then
		if not hasExactKeys(value, { "$type", "r", "g", "b" }) then
			error("Color3 values must contain exactly r, g, and b.")
		end
		return Color3.new(
			requireFinite(value.r, "Color3.r"),
			requireFinite(value.g, "Color3.g"),
			requireFinite(value.b, "Color3.b")
		)
	elseif value["$type"] == "Vector2" then
		if not hasExactKeys(value, { "$type", "x", "y" }) then
			error("Vector2 values must contain exactly x and y.")
		end
		return Vector2.new(requireFinite(value.x, "Vector2.x"), requireFinite(value.y, "Vector2.y"))
	elseif value["$type"] == "Vector3" then
		if not hasExactKeys(value, { "$type", "x", "y", "z" }) then
			error("Vector3 values must contain exactly x, y, and z.")
		end
		return Vector3.new(
			requireFinite(value.x, "Vector3.x"),
			requireFinite(value.y, "Vector3.y"),
			requireFinite(value.z, "Vector3.z")
		)
	elseif value["$type"] == "UDim" then
		if not hasExactKeys(value, { "$type", "scale", "offset" }) then
			error("UDim values must contain exactly scale and offset.")
		end
		return UDim.new(requireFinite(value.scale, "UDim.scale"), requireFinite(value.offset, "UDim.offset"))
	elseif value["$type"] == "UDim2" then
		if not hasExactKeys(value, { "$type", "x", "y" }) then
			error("UDim2 values must contain exactly x and y.")
		end
		local xScale, xOffset = decodeUDim(value.x, "UDim2.x")
		local yScale, yOffset = decodeUDim(value.y, "UDim2.y")
		return UDim2.new(xScale, xOffset, yScale, yOffset)
	elseif value["$type"] == "EnumItem" then
		if not hasExactKeys(value, { "$type", "enumType", "name" })
			or type(value.enumType) ~= "string" or value.enumType == ""
			or type(value.name) ~= "string" or value.name == "" then
			error("EnumItem values must contain exactly non-empty enumType and name strings.")
		end
		local ok, enumItem = pcall(function()
			return Enum[value.enumType][value.name]
		end)
		if not ok or typeof(enumItem) ~= "EnumItem" then
			error("Unknown EnumItem " .. value.enumType .. "." .. value.name .. ".")
		end
		return enumItem
	end
	error("Unsupported tagged Roblox property type " .. value["$type"] .. ".")
end

local SCRIPT_CLASSES = {
	Script = true,
	LocalScript = true,
	ModuleScript = true,
}

local NATIVE_CONTAINER_CLASSES = {
	["StarterPlayer/StarterPlayerScripts"] = "StarterPlayerScripts",
	["StarterPlayer/StarterCharacterScripts"] = "StarterCharacterScripts",
}

local RESERVED_PROPERTIES = {
	ClassName = true,
	Name = true,
	Parent = true,
	Source = true,
}

local function validateNodeInstance(node)
	local ok, probeOrError = pcall(function()
		return Instance.new(node.className)
	end)
	if not ok then
		error("Invalid Roblox class " .. node.className .. ": " .. tostring(probeOrError))
	end
	local probe = probeOrError
	local decodedProperties = {}
	local propertiesOk, propertiesError = pcall(function()
		for propertyName, encodedValue in pairs(node.properties) do
			if type(propertyName) ~= "string" or propertyName == "" or RESERVED_PROPERTIES[propertyName] then
				error("Property " .. tostring(propertyName) .. " is controlled by Mochi and cannot be set.")
			end
			local decodedValue = decodePropertyValue(encodedValue)
			local assigned, assignError = pcall(function()
				probe[propertyName] = decodedValue
			end)
			if not assigned then
				error("Invalid property " .. propertyName .. " on " .. node.className .. ": " .. tostring(assignError))
			end
			decodedProperties[propertyName] = decodedValue
		end
		if node.source ~= nil then
			if #node.source > MAX_SCRIPT_SOURCE_LENGTH then
				error(string.format(
					"Script source for %s is %d characters; Roblox supports at most %d. Split this UI into smaller .luml files or reduce the generated source.",
					node.path,
					#node.source,
					MAX_SCRIPT_SOURCE_LENGTH
				))
			end
			probe.Source = node.source
		end
	end)
	probe:Destroy()
	if not propertiesOk then
		error(tostring(propertiesError))
	end
	return decodedProperties
end

local function validateRevision(payload)
	if not isProjectId(payload.projectId) then
		error("The sync response has an invalid project id.")
	end
	if type(payload.projectName) ~= "string" or payload.projectName == "" then
		error("The sync response has an invalid project name.")
	end
	if type(payload.revision) ~= "number" or not isFiniteNumber(payload.revision)
		or payload.revision < 0 or payload.revision > 9007199254740991 or payload.revision % 1 ~= 0 then
		error("The sync response has an invalid revision.")
	end
	if payload.changed ~= true or type(payload.nodes) ~= "table" then
		error("A changed project revision must contain a complete node list.")
	end

	local nodeCount = validateArray(payload.nodes, "Node list")
	local nodesByPath = {}
	local nodes = {}
	for index = 1, nodeCount do
		local sourceNode = payload.nodes[index]
		if type(sourceNode) ~= "table" or type(sourceNode.path) ~= "string"
			or type(sourceNode.className) ~= "string" or sourceNode.className == ""
			or type(sourceNode.properties) ~= "table" then
			error("The sync response contains an invalid project node.")
		end
		local segments = splitPath(sourceNode.path)
		if nodesByPath[sourceNode.path] then
			error("The sync response contains duplicate project path " .. sourceNode.path .. ".")
		end
		local isService = #segments == 1
		if isService then
			if sourceNode.className ~= segments[1] or next(sourceNode.properties) ~= nil or sourceNode.source ~= nil then
				error("Project service root nodes cannot override their class, properties, or source.")
			end
			getServiceRoot(segments[1])
		elseif sourceNode.className == "DataModel" then
			error("DataModel cannot be created beneath a service.")
		end
		local hasSource = sourceNode.source ~= nil
		if hasSource and type(sourceNode.source) ~= "string" then
			error("Project node source must be a string.")
		end
		if SCRIPT_CLASSES[sourceNode.className] then
			if not hasSource then
				error("Script node " .. sourceNode.path .. " is missing its source.")
			end
		elseif hasSource then
			error("Only Script, LocalScript, and ModuleScript nodes may have source.")
		end

		local node = {
			path = sourceNode.path,
			segments = segments,
			className = sourceNode.className,
			source = sourceNode.source,
			isService = isService,
			properties = {},
		}
		if not isService then
			node.properties = validateNodeInstance(node)
		end
		nodesByPath[node.path] = node
		table.insert(nodes, node)
	end

	for _, node in ipairs(nodes) do
		if not node.isService then
			local parentPath = table.concat(node.segments, "/", 1, #node.segments - 1)
			if not nodesByPath[parentPath] and not NATIVE_CONTAINER_CLASSES[parentPath] then
				error("Project node " .. node.path .. " has no declared parent node " .. parentPath .. ".")
			end
		end
	end
	table.sort(nodes, function(left, right)
		if #left.segments == #right.segments then
			return left.path < right.path
		end
		return #left.segments < #right.segments
	end)
	return {
		projectId = payload.projectId,
		projectName = payload.projectName,
		revision = payload.revision,
		nodes = nodes,
		nodesByPath = nodesByPath,
	}
end

local function validateDiagnostics(diagnostics)
	local count = validateArray(diagnostics, "Diagnostics")
	for index = 1, count do
		local diagnostic = diagnostics[index]
		if type(diagnostic) ~= "table" or type(diagnostic.file) ~= "string"
			or type(diagnostic.line) ~= "number" or type(diagnostic.column) ~= "number"
			or type(diagnostic.message) ~= "string" or type(diagnostic.suggestedFix) ~= "string" then
			error("The sync response contains an invalid diagnostic.")
		end
	end
	return count
end

local function getManagedPropertyNames(instance)
	local encodedNames = instance:GetAttribute(MANAGED_PROPERTIES_ATTRIBUTE)
	if encodedNames == nil then
		return {}
	end
	if type(encodedNames) ~= "string" then
		error("Managed property metadata is invalid on " .. instance:GetFullName() .. ".")
	end
	local ok, propertyNames = pcall(function()
		return HttpService:JSONDecode(encodedNames)
	end)
	if not ok or type(propertyNames) ~= "table" then
		error("Managed property metadata is invalid on " .. instance:GetFullName() .. ".")
	end
	for _, propertyName in ipairs(propertyNames) do
		if type(propertyName) ~= "string" then
			error("Managed property metadata contains a non-string name on " .. instance:GetFullName() .. ".")
		end
	end
	return propertyNames
end

local function pathDepth(instance)
	local depth = 0
	local current = instance
	while current and current ~= game do
		depth += 1
		current = current.Parent
	end
	return depth
end

local function ensureDescendantsOwned(instance, projectId, approvedIds)
	for _, descendant in ipairs(instance:GetDescendants()) do
		if not isManagedForCurrentOrApprovedProject(descendant, projectId, approvedIds) then
			error(
				"Cannot remove stale managed parent "
					.. instance:GetFullName()
					.. " because it contains an unmanaged descendant "
					.. descendant:GetFullName()
					.. "."
			)
		end
	end
end

local function preflightRevision(revisionData, approvedIds)
	local projectId = revisionData.projectId
	for _, node in ipairs(revisionData.nodes) do
		if not node.isService then
			local parentPath = table.concat(node.segments, "/", 1, #node.segments - 1)
			local nativeContainerClass = NATIVE_CONTAINER_CLASSES[parentPath]
			if nativeContainerClass then
				local parent = getParentAtPath(node.segments)
				if not parent or parent.ClassName ~= nativeContainerClass then
					error("Roblox native container " .. parentPath .. " is missing or has an unexpected class. No changes were applied.")
				end
			end
			local existing = getInstanceAtPath(node.segments)
			if existing then
				if not isManagedForCurrentOrApprovedProject(existing, projectId, approvedIds) then
					local ownerProjectId = existing:GetAttribute(PROJECT_ID_ATTRIBUTE)
					if existing:GetAttribute(MANAGED_ATTRIBUTE) == true
						and type(ownerProjectId) == "string" and ownerProjectId ~= "" then
						error(
							"Target path "
								.. node.path
								.. " belongs to another Mochi project ("
								.. ownerProjectId
								.. "), not active project "
								.. projectId
								.. ". No changes were applied."
						)
					end
					error("An unmanaged instance already uses target name " .. node.path .. ". No changes were applied.")
				end
				getManagedPropertyNames(existing)
				if existing.ClassName ~= node.className then
					ensureDescendantsOwned(existing, projectId, approvedIds)
				end
			end
		end
	end

	local desiredPaths = revisionData.nodesByPath
	local staleInstances = {}
	for _, descendant in ipairs(game:GetDescendants()) do
		if isManagedForCurrentOrApprovedProject(descendant, projectId, approvedIds) then
			local descendantPath = pathForInstance(descendant)
			if descendantPath and not desiredPaths[descendantPath] then
				ensureDescendantsOwned(descendant, projectId, approvedIds)
				table.insert(staleInstances, descendant)
			end
		end
	end
	table.sort(staleInstances, function(left, right)
		return pathDepth(left) > pathDepth(right)
	end)
	return staleInstances
end

local function countManagedInstances(projectId)
	local count = 0
	for _, descendant in ipairs(game:GetDescendants()) do
		if isSameProjectManaged(descendant, projectId) then
			count += 1
		end
	end
	return count
end

local function verifyScriptInjectionPermission()
	local probe = Instance.new("ModuleScript")
	local ok = pcall(function()
		probe:SetAttribute(MANAGED_ATTRIBUTE, true)
		probe:SetAttribute(PROJECT_ID_ATTRIBUTE, "permission-check")
		probe.Source = "return true"
	end)
	probe:Destroy()
	if not ok then
		return false, "Studio blocked script injection. Enable the plugin's script-writing permission."
	end
	return true
end

local function applyProperties(instance, node)
	local previousNames = getManagedPropertyNames(instance)
	local defaults = Instance.new(node.className)
	for _, propertyName in ipairs(previousNames) do
		if node.properties[propertyName] == nil then
			local reset, resetError = pcall(function()
				instance[propertyName] = defaults[propertyName]
			end)
			if not reset then
				defaults:Destroy()
				error("Unable to reset removed property " .. propertyName .. ": " .. tostring(resetError))
			end
		end
	end
	defaults:Destroy()

	local propertyNames = {}
	for propertyName, propertyValue in pairs(node.properties) do
		instance[propertyName] = propertyValue
		table.insert(propertyNames, propertyName)
	end
	table.sort(propertyNames)
	instance:SetAttribute(MANAGED_PROPERTIES_ATTRIBUTE, HttpService:JSONEncode(propertyNames))
end

local function applyRevision(revisionData, approvedIds)
	local permissionCheckOk, permitted, permissionMessage = pcall(verifyScriptInjectionPermission)
	if not permissionCheckOk then
		return false, "Unable to check script-injection permission: " .. tostring(permitted)
	end
	if not permitted then
		return false, permissionMessage
	end

	local valid, revisionDataOrError = pcall(validateRevision, revisionData)
	if not valid then
		return false, "Invalid sync response: " .. tostring(revisionDataOrError)
	end
	local validated = revisionDataOrError
	local preflightOk, staleInstancesOrError = pcall(preflightRevision, validated, approvedIds)
	if not preflightOk then
		return false, tostring(staleInstancesOrError)
	end
	local staleInstances = staleInstancesOrError

	local recordingOk, recording = pcall(function()
		return ChangeHistoryService:TryBeginRecording(
			"MOCHI_SYNC",
			"Apply Mochi project revision " .. tostring(validated.revision)
		)
	end)
	if not recordingOk then
		return false, "Studio could not start an undo recording: " .. tostring(recording)
	end
	if not recording then
		return false, "Studio is busy with another change recording. Try syncing again."
	end

	local applied, applyError = pcall(function()
		for _, node in ipairs(validated.nodes) do
			if not node.isService then
				local parent = getParentAtPath(node.segments)
				if not parent then
					error("Project parent disappeared while applying " .. node.path .. ".")
				end
				local name = node.segments[#node.segments]
				local instance = parent:FindFirstChild(name)
				if instance and instance.ClassName ~= node.className then
					instance:Destroy()
					instance = nil
				end
				if not instance then
					instance = Instance.new(node.className)
					instance.Name = name
					applyProperties(instance, node)
					if node.source ~= nil then
						instance.Source = node.source
					end
					instance:SetAttribute(MANAGED_ATTRIBUTE, true)
					instance:SetAttribute(PROJECT_ID_ATTRIBUTE, validated.projectId)
					instance.Parent = parent
				else
					applyProperties(instance, node)
					if node.source ~= nil and instance.Source ~= node.source then
						instance.Source = node.source
					end
					instance:SetAttribute(MANAGED_ATTRIBUTE, true)
					instance:SetAttribute(PROJECT_ID_ATTRIBUTE, validated.projectId)
				end
			end
		end
		for _, instance in ipairs(staleInstances) do
			if instance.Parent
				and isManagedForCurrentOrApprovedProject(instance, validated.projectId, approvedIds) then
				instance:Destroy()
			end
		end
	end)

	local finishOperation = applied and Enum.FinishRecordingOperation.Commit or Enum.FinishRecordingOperation.Cancel
	local finished, finishError = pcall(function()
		ChangeHistoryService:FinishRecording(recording, finishOperation)
	end)
	if not finished then
		return false, "Studio could not finish the change recording: " .. tostring(finishError)
	end
	if not applied then
		return false, "Sync failed while applying the revision: " .. tostring(applyError)
	end
	return true
end

local PREVIEW_URL = "http://localhost:34900/v2/preview"
local MAX_PREVIEW_BYTES = 4 * 1024 * 1024
local MAX_PREVIEW_NODES = 4096
local MAX_PREVIEW_DEPTH = 64
local PREVIEW_CLASSES = {
	ScreenGui = true,
	Frame = true,
	ScrollingFrame = true,
	TextLabel = true,
	TextButton = true,
	TextBox = true,
	ImageLabel = true,
	ImageButton = true,
	CanvasGroup = true,
	ViewportFrame = true,
	VideoFrame = true,
	BillboardGui = true,
	SurfaceGui = true,
	UIGridLayout = true,
	UIListLayout = true,
	UITableLayout = true,
	UIPageLayout = true,
	UICorner = true,
	UIStroke = true,
	UIGradient = true,
	UIPadding = true,
	UIAspectRatioConstraint = true,
	UISizeConstraint = true,
	UITextSizeConstraint = true,
	UIFlexItem = true,
}
local PREVIEW_PROPERTIES = {
	Enabled = true, Visible = true, Active = true, Selectable = true, Interactable = true,
	AutoButtonColor = true,
	Size = true, Position = true, AnchorPoint = true, AutomaticSize = true, LayoutOrder = true,
	BackgroundColor3 = true, BackgroundTransparency = true, BorderColor3 = true, BorderSizePixel = true,
	ClipsDescendants = true, Rotation = true, ZIndex = true, Text = true, TextColor3 = true,
	TextTransparency = true, TextSize = true, Font = true, TextWrapped = true, TextScaled = true, RichText = true,
	TextXAlignment = true, TextYAlignment = true, TextTruncate = true, PlaceholderText = true,
	PlaceholderColor3 = true, ClearTextOnFocus = true, MultiLine = true, TextEditable = true,
	Image = true, ImageColor3 = true, ImageTransparency = true, ScaleType = true,
	ScrollBarThickness = true, ScrollingEnabled = true, CanvasSize = true, CanvasPosition = true,
	AutomaticCanvasSize = true, ScrollingDirection = true, ElasticBehavior = true,
	FillDirection = true, HorizontalAlignment = true, VerticalAlignment = true, SortOrder = true,
	Wraps = true, Padding = true, HorizontalFlex = true, VerticalFlex = true, ItemLineAlignment = true,
	FlexMode = true, GrowRatio = true, ShrinkRatio = true,
	CellPadding = true, CellSize = true, PaddingTop = true, PaddingBottom = true,
	PaddingLeft = true, PaddingRight = true, CornerRadius = true, Thickness = true,
	Transparency = true, Color = true, Offset = true, Rotation = true, AspectRatio = true,
	DominantAxis = true, MinSize = true, MaxSize = true, MinTextSize = true, MaxTextSize = true,
	Video = true, Looped = true, Playing = true, Volume = true, AlwaysOnTop = true,
	SizingMode = true, PixelsPerStud = true, ToolPunchThroughDistance = true, ZOffset = true,
	LightInfluence = true, Brightness = true, MaxDistance = true, DisplayOrder = true, IgnoreGuiInset = true,
	ResetOnSpawn = true, AutoLocalize = true, ZIndexBehavior = true,
}
local PREVIEW_VIEWPORTS = {
	{ name = "Phone", width = 390, height = 844 },
	{ name = "Tablet", width = 768, height = 1024 },
	{ name = "Desktop", width = 1365, height = 768 },
}
local previewUis = {}
local previewRevision = 0
local previewServerSessionId = ""
local previewUiIndex = 1
local previewViewportIndex = 1
local previewZoom = 1
local previewPanOffset = Vector2.zero
local previewRoot = nil
local previewInFlight = false
local previewEnabled = false

local function validatePreviewPayload(payload)
	if type(payload) ~= "table" then error("Preview response must be an object.") end
	local allowedFields = {
		previewProtocol = true, revision = true, changed = true, projectId = true,
		projectName = true, serverSessionId = true, uis = true, diagnostics = true,
	}
	for key in pairs(payload) do
		if type(key) ~= "string" or not allowedFields[key] then
			error("Preview response has unexpected fields.")
		end
	end
	for _, requiredField in ipairs({
		"previewProtocol", "revision", "changed", "serverSessionId", "uis", "diagnostics",
	}) do
		if payload[requiredField] == nil then error("Preview response is missing " .. requiredField .. ".") end
	end
	if payload.previewProtocol ~= 2 then
		error("Preview protocol mismatch. Update Mochi and the Studio plugin together.")
	end
	if not isFiniteNumber(payload.revision) or payload.revision < 0 or payload.revision % 1 ~= 0 then
		error("Preview revision must be a non-negative integer.")
	end
	if type(payload.changed) ~= "boolean" then error("Preview changed flag must be boolean.") end
	if payload.projectId ~= nil and type(payload.projectId) ~= "string" then
		error("Preview project ID must be a string or null.")
	end
	if payload.projectName ~= nil and type(payload.projectName) ~= "string" then
		error("Preview project name must be a string or null.")
	end
	if type(payload.serverSessionId) ~= "string"
		or #payload.serverSessionId ~= 36
		or not string.match(payload.serverSessionId,
			"^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") then
		error("Preview server session ID must be a UUID.")
	end

	local uiCount = validateArray(payload.uis, "Preview UI modules")
	if uiCount > 256 then error("Preview response contains too many UI modules.") end
	local diagnosticsCount = validateArray(payload.diagnostics, "Preview diagnostics")
	if diagnosticsCount > 1024 then error("Preview response contains too many diagnostics.") end
	for _, diagnostic in ipairs(payload.diagnostics) do
		if not hasExactKeys(diagnostic, { "file", "line", "column", "message", "suggestedFix" })
			or type(diagnostic.file) ~= "string"
			or #diagnostic.file > 1024
			or not isFiniteNumber(diagnostic.line)
			or not isFiniteNumber(diagnostic.column)
			or type(diagnostic.message) ~= "string"
			or #diagnostic.message > 4096
			or type(diagnostic.suggestedFix) ~= "string"
			or #diagnostic.suggestedFix > 4096 then
			error("Preview response contains an invalid diagnostic.")
		end
	end

	local nodeCount = 0
	local function validateLayout(layout)
		if type(layout) ~= "table" then error("Preview layout must be an object.") end
		local allowedLayoutFields = {
			direction = true, gap = true, justify = true, align = true,
			padding = true, grow = true, shrink = true, order = true,
		}
		for key in pairs(layout) do
			if type(key) ~= "string" or not allowedLayoutFields[key] then
				error("Preview layout contains an unexpected field.")
			end
		end
		if layout.direction ~= nil and layout.direction ~= "row" and layout.direction ~= "column" then
			error("Preview layout direction is invalid.")
		end
		if layout.gap ~= nil then
			if not hasExactKeys(layout.gap, { "scale", "offset" })
				or not isFiniteNumber(layout.gap.scale) or not isFiniteNumber(layout.gap.offset) then
				error("Preview layout gap must contain finite scale and offset values.")
			end
		end
		if layout.direction ~= nil and (layout.gap == nil or layout.justify == nil or layout.align == nil) then
			error("Preview flex containers require gap, justification, and alignment values.")
		end
		if layout.padding ~= nil then
			if not hasExactKeys(layout.padding, { "top", "right", "bottom", "left" }) then
				error("Preview layout padding must contain all four sides.")
			end
			for _, side in ipairs({ "top", "right", "bottom", "left" }) do
				local value = layout.padding[side]
				if not hasExactKeys(value, { "scale", "offset" })
					or not isFiniteNumber(value.scale) or not isFiniteNumber(value.offset) then
					error("Preview layout padding sides must contain finite scale and offset values.")
				end
			end
		end
		if layout.justify ~= nil and layout.justify ~= "start" and layout.justify ~= "center"
			and layout.justify ~= "end" and layout.justify ~= "space-between" then
			error("Preview layout justification is invalid.")
		end
		if layout.align ~= nil and layout.align ~= "start" and layout.align ~= "center"
			and layout.align ~= "end" and layout.align ~= "stretch" then
			error("Preview layout alignment is invalid.")
		end
		for _, propertyName in ipairs({ "grow", "shrink" }) do
			local value = layout[propertyName]
			if value ~= nil and (not isFiniteNumber(value) or value < 0) then
				error("Preview flex ratios must be finite non-negative numbers.")
			end
		end
		if layout.order ~= nil and (not isFiniteNumber(layout.order) or layout.order % 1 ~= 0) then
			error("Preview layout order must be an integer.")
		end
	end
	local function validateNode(node, depth, isRoot)
		nodeCount += 1
		if nodeCount > MAX_PREVIEW_NODES then error("Preview exceeds the 4096-node limit.") end
		if depth > MAX_PREVIEW_DEPTH then error("Preview exceeds the 64-level nesting limit.") end
		if type(node) ~= "table" then error("Preview node must be an object.") end
		local allowedNodeFields = {
			className = true, name = true, id = true, classes = true,
			properties = true, layout = true, children = true,
		}
		for key in pairs(node) do
			if type(key) ~= "string" or not allowedNodeFields[key] then
				error("Preview node has unexpected fields.")
			end
		end
		for _, requiredField in ipairs({ "className", "name", "classes", "properties", "children" }) do
			if node[requiredField] == nil then error("Preview node is missing " .. requiredField .. ".") end
		end
		if type(node.className) ~= "string" or not PREVIEW_CLASSES[node.className] then
			error("Preview contains unsupported GUI class " .. tostring(node.className) .. ".")
		end
		if isRoot and node.className ~= "ScreenGui" then error("Preview root must be a ScreenGui.") end
		if type(node.name) ~= "string" or #node.name == 0 or #node.name > 200 then
			error("Preview node name must contain 1 to 200 characters.")
		end
		if node.id ~= nil and (type(node.id) ~= "string" or #node.id > 200) then
			error("Preview node ID must be a string of at most 200 characters.")
		end
		local classCount = validateArray(node.classes, "Preview node classes")
		if classCount > 64 then error("Preview node has too many style classes.") end
		for _, className in ipairs(node.classes) do
			if type(className) ~= "string" or #className == 0 or #className > 100 then
				error("Preview node contains an invalid style class.")
			end
		end
		if type(node.properties) ~= "table" then error("Preview node properties must be an object.") end
		for propertyName, propertyValue in pairs(node.properties) do
			if type(propertyName) ~= "string" or not PREVIEW_PROPERTIES[propertyName] then
				error("Preview property is not allowed: " .. tostring(propertyName) .. ".")
			end
			local decodedValue = decodePropertyValue(propertyValue)
			if type(decodedValue) == "string" and #decodedValue > 8192 then
				error("Preview text property exceeds the 8192-character limit.")
			end
		end
		if node.layout ~= nil then validateLayout(node.layout) end
		local childCount = validateArray(node.children, "Preview node children")
		for _, child in ipairs(node.children) do validateNode(child, depth + 1, false) end
	end

	for _, ui in ipairs(payload.uis) do
		if not hasExactKeys(ui, { "name", "sourceFile", "root", "styleRules" })
			or type(ui.name) ~= "string"
			or #ui.name == 0
			or #ui.name > 200
			or type(ui.sourceFile) ~= "string"
			or #ui.sourceFile > 1024 then
			error("Preview contains an invalid UI module.")
		end
		validateNode(ui.root, 1, true)
		local styleCount = validateArray(ui.styleRules, "Preview style rules")
		if styleCount > 4096 then error("Preview contains too many style rules.") end
		for _, rule in ipairs(ui.styleRules) do
			if not hasExactKeys(rule, { "selector", "properties" })
				or type(rule.selector) ~= "string"
				or #rule.selector == 0
				or #rule.selector > 512
				or type(rule.properties) ~= "table" then
				error("Preview contains an invalid style rule.")
			end
			for propertyName, propertyValue in pairs(rule.properties) do
				if type(propertyName) ~= "string" or not PREVIEW_PROPERTIES[propertyName] then
					error("Preview style property is not allowed: " .. tostring(propertyName) .. ".")
				end
				local decodedValue = decodePropertyValue(propertyValue)
				if type(decodedValue) == "string" and #decodedValue > 8192 then
					error("Preview style value exceeds the 8192-character limit.")
				end
			end
		end
	end
end

local function setPreviewDiagnostics(diagnostics)
	if #diagnostics == 0 then
		previewDiagnosticsLabel.Visible = false
		return
	end
	local lines = {}
	for index, diagnostic in ipairs(diagnostics) do
		if index > 4 then
			table.insert(lines, string.format("and %d more diagnostic(s)", #diagnostics - 4))
			break
		end
		table.insert(lines, string.format("%s:%d:%d  %s  Fix: %s",
			diagnostic.file, diagnostic.line, diagnostic.column, diagnostic.message, diagnostic.suggestedFix))
	end
	previewDiagnosticsLabel.Text = table.concat(lines, "\n")
	previewDiagnosticsLabel.Visible = true
end

local function createPreviewTree(ui)
	local viewport = PREVIEW_VIEWPORTS[previewViewportIndex]
	local candidateRoot = Instance.new("Frame")
	candidateRoot.Name = "MochiPreviewRoot"
	candidateRoot.AnchorPoint = Vector2.new(0.5, 0.5)
	candidateRoot.Position = UDim2.fromScale(0.5, 0.5)
	candidateRoot.Size = UDim2.fromOffset(viewport.width, viewport.height)
	candidateRoot.BackgroundColor3 = Color3.fromRGB(31, 33, 39)
	candidateRoot.BorderSizePixel = 0
	candidateRoot.ClipsDescendants = true
	candidateRoot.ZIndex = 2
	local candidateScale = Instance.new("UIScale")
	candidateScale.Name = "ViewportScale"
	candidateScale.Parent = candidateRoot

	local function createNode(node, parent, isRoot, parentIsFlex, childOrder)
		local instance
		local childParent
		local isFlatWorldGui = node.className == "SurfaceGui" or node.className == "BillboardGui"
		local isContentPlaceholder = node.className == "ViewportFrame" or node.className == "VideoFrame"
			or isFlatWorldGui
		if isRoot then
			instance = candidateRoot
			childParent = instance
		elseif node.className == "ViewportFrame" or node.className == "VideoFrame" then
			instance = Instance.new("Frame")
			instance.BackgroundColor3 = Color3.fromRGB(24, 26, 31)
			instance.BorderSizePixel = 0
			local notice = Instance.new("TextLabel")
			notice.Name = "PreviewNotice"
			notice.BackgroundTransparency = 1
			notice.Size = UDim2.fromScale(1, 1)
			notice.Font = Enum.Font.Gotham
			notice.Text = node.className == "ViewportFrame"
				and "ViewportFrame · 3D content is not rendered in this preview"
				or "VideoFrame · video is not played in this preview"
			notice.TextColor3 = Color3.fromRGB(190, 194, 204)
			notice.TextSize = 12
			notice.TextWrapped = true
			notice.Parent = instance
			childParent = instance
		elseif isFlatWorldGui then
			instance = Instance.new("Frame")
			instance.BackgroundColor3 = Color3.fromRGB(24, 26, 31)
			instance.BorderSizePixel = 1
			local title = Instance.new("TextLabel")
			title.Name = "WorldGuiLabel"
			title.Size = UDim2.new(1, 0, 0, 22)
			title.BackgroundColor3 = Color3.fromRGB(46, 49, 58)
			title.BorderSizePixel = 0
			title.Font = Enum.Font.GothamMedium
			title.Text = node.className .. " · flat preview"
			title.TextColor3 = Color3.fromRGB(244, 119, 152)
			title.TextSize = 11
			title.Parent = instance
			local body = Instance.new("Frame")
			body.Name = "WorldGuiContent"
			body.Position = UDim2.fromOffset(0, 22)
			body.Size = UDim2.new(1, 0, 1, -22)
			body.BackgroundTransparency = 1
			body.Parent = instance
			childParent = body
		else
			instance = Instance.new(node.className)
			childParent = instance
		end
		instance.Name = isRoot and "MochiPreviewRoot" or node.name
		if not isRoot and not isContentPlaceholder and instance:IsA("GuiObject") then
			instance.BackgroundTransparency = 1
			instance.BorderSizePixel = 0
		end
		if not (node.className == "ViewportFrame" or node.className == "VideoFrame"
			or isFlatWorldGui) then
			for propertyName, propertyValue in pairs(node.properties) do
				if not (isRoot and (propertyName == "Enabled" or propertyName == "ResetOnSpawn"
					or propertyName == "IgnoreGuiInset" or propertyName == "DisplayOrder"
					or propertyName == "AutoLocalize" or propertyName == "ZIndexBehavior")) then
					instance[propertyName] = decodePropertyValue(propertyValue)
				end
			end
		end
		if not isRoot and instance:IsA("GuiObject") then
			instance.ZIndex = math.max(instance.ZIndex, candidateRoot.ZIndex + 1)
		end
		local flexLayout = node.layout
		if parentIsFlex and instance:IsA("GuiObject") then
			instance.LayoutOrder = flexLayout and flexLayout.order or childOrder
			if flexLayout and (flexLayout.grow ~= nil or flexLayout.shrink ~= nil) then
				local flexItem = Instance.new("UIFlexItem")
				flexItem.FlexMode = Enum.UIFlexMode.Custom
				flexItem.GrowRatio = flexLayout.grow or 0
				flexItem.ShrinkRatio = flexLayout.shrink or 1
				flexItem.Parent = instance
			end
		end
		for _, className in ipairs(node.classes) do
			game:GetService("CollectionService"):AddTag(instance, className)
		end
		if not isRoot then instance.Parent = parent end
		if flexLayout and flexLayout.padding and instance:IsA("GuiObject") then
			local padding = Instance.new("UIPadding")
			padding.Name = "MochiPreviewPadding"
			padding.PaddingTop = UDim.new(flexLayout.padding.top.scale, flexLayout.padding.top.offset)
			padding.PaddingRight = UDim.new(flexLayout.padding.right.scale, flexLayout.padding.right.offset)
			padding.PaddingBottom = UDim.new(flexLayout.padding.bottom.scale, flexLayout.padding.bottom.offset)
			padding.PaddingLeft = UDim.new(flexLayout.padding.left.scale, flexLayout.padding.left.offset)
			padding.Parent = instance
		end
		if flexLayout and flexLayout.direction then
			local listLayout = Instance.new("UIListLayout")
			listLayout.Name = "MochiPreviewLayout"
			listLayout.SortOrder = Enum.SortOrder.LayoutOrder
			listLayout.FillDirection = flexLayout.direction == "column"
				and Enum.FillDirection.Vertical or Enum.FillDirection.Horizontal
			listLayout.Wraps = false
			listLayout.Padding = UDim.new(flexLayout.gap.scale, flexLayout.gap.offset)
			listLayout.ItemLineAlignment = flexLayout.align == "center" and Enum.ItemLineAlignment.Center
				or flexLayout.align == "end" and Enum.ItemLineAlignment.End
				or flexLayout.align == "start" and Enum.ItemLineAlignment.Start
				or Enum.ItemLineAlignment.Stretch
			if flexLayout.direction == "row" then
				listLayout.HorizontalAlignment = flexLayout.justify == "center"
					and Enum.HorizontalAlignment.Center
					or flexLayout.justify == "end" and Enum.HorizontalAlignment.Right
					or Enum.HorizontalAlignment.Left
				listLayout.VerticalAlignment = Enum.VerticalAlignment.Top
				if flexLayout.justify == "space-between" then
					listLayout.HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween
				end
			else
				listLayout.VerticalAlignment = flexLayout.justify == "center"
					and Enum.VerticalAlignment.Center
					or flexLayout.justify == "end" and Enum.VerticalAlignment.Bottom
					or Enum.VerticalAlignment.Top
				listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
				if flexLayout.justify == "space-between" then
					listLayout.VerticalFlex = Enum.UIFlexAlignment.SpaceBetween
				end
			end
			listLayout.Parent = childParent
		end
		for index, child in ipairs(node.children) do
			createNode(child, childParent, false, flexLayout ~= nil and flexLayout.direction ~= nil, index)
		end
		return instance
	end

	local success, errorMessage = pcall(function()
		createNode(ui.root, candidateRoot, true, false, nil)
		local styleSheet = Instance.new("StyleSheet")
		for _, ruleData in ipairs(ui.styleRules) do
			local rule = Instance.new("StyleRule")
			rule.Selector = string.gsub(ruleData.selector, "^ScreenGui", "Frame#MochiPreviewRoot")
			local properties = {}
			for propertyName, propertyValue in pairs(ruleData.properties) do
				properties[propertyName] = decodePropertyValue(propertyValue)
			end
			rule:SetProperties(properties)
			rule.Parent = styleSheet
		end
		styleSheet.Parent = candidateRoot
		local styleLink = Instance.new("StyleLink")
		styleLink.StyleSheet = styleSheet
		styleLink.Parent = candidateRoot
	end)
	if not success then
		candidateRoot:Destroy()
		error("Unable to render preview tree: " .. tostring(errorMessage))
	end
	return candidateRoot
end

local displayPreviewUi
local updatePreviewViewport

local previewGridLines = {}
local function updatePreviewGrid()
	local available = previewViewport.AbsoluteSize
	if available.X <= 0 or available.Y <= 0 then return end

	local viewport = PREVIEW_VIEWPORTS[previewViewportIndex]
	local fitScale = math.min(available.X / viewport.width, available.Y / viewport.height)
	local spacing = math.max(16, 64 * fitScale * previewZoom)
	local origin = available / 2 + previewPanOffset
	local firstX = origin.X % spacing
	local firstY = origin.Y % spacing
	if firstX > 0 then firstX -= spacing end
	if firstY > 0 then firstY -= spacing end
	local verticalCount = math.ceil((available.X - firstX) / spacing)
	local horizontalCount = math.ceil((available.Y - firstY) / spacing)
	local requiredCount = verticalCount + horizontalCount

	while #previewGridLines < requiredCount do
		local line = Instance.new("Frame")
		line.Name = "GridLine"
		line.BackgroundColor3 = settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.Border)
		line.BackgroundTransparency = 0.72
		line.BorderSizePixel = 0
		line.ZIndex = 1
		line.Parent = previewGrid
		table.insert(previewGridLines, line)
	end

	for index, line in ipairs(previewGridLines) do
		if index <= verticalCount then
			line.Position = UDim2.fromOffset(firstX + (index - 1) * spacing, 0)
			line.Size = UDim2.new(0, 1, 1, 0)
			line.Visible = true
		elseif index <= requiredCount then
			line.Position = UDim2.fromOffset(0, firstY + (index - verticalCount - 1) * spacing)
			line.Size = UDim2.new(1, 0, 0, 1)
			line.Visible = true
		else
			line.Visible = false
		end
	end
end

local function renderPreviewUiList()
	for _, child in ipairs(previewUiList:GetChildren()) do
		if child:IsA("GuiButton") or child:IsA("TextLabel") then child:Destroy() end
	end
	if #previewUis == 0 then
		local empty = Instance.new("TextLabel")
		empty.Name = "EmptyList"
		empty.Size = UDim2.new(1, 0, 0, 44)
		empty.BackgroundTransparency = 1
		empty.Font = Enum.Font.Gotham
		empty.Text = "No compiled .luml files"
		empty.TextColor3 = settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.SubText)
		empty.TextSize = 11
		empty.TextWrapped = true
		empty.TextXAlignment = Enum.TextXAlignment.Left
		empty.LayoutOrder = 1
		empty.Parent = previewUiList
		return
	end
	for uiIndex, availableUi in ipairs(previewUis) do
		local selected = uiIndex == previewUiIndex
		local button = Instance.new("TextButton")
		button.Name = "UI_" .. tostring(uiIndex)
		button.Size = UDim2.new(1, 0, 0, 48)
		button.BackgroundColor3 = selected
			and Color3.fromRGB(244, 119, 152)
			or settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.Button)
		button.BorderSizePixel = 0
		button.Font = Enum.Font.Gotham
		button.Text = string.format("%s\n%s", availableUi.name, availableUi.sourceFile)
		button.TextColor3 = selected
			and Color3.fromRGB(31, 33, 39)
			or settings().Studio.Theme:GetColor(Enum.StudioStyleGuideColor.MainText)
		button.TextSize = 11
		button.TextWrapped = true
		button.TextXAlignment = Enum.TextXAlignment.Left
		button.LayoutOrder = uiIndex
		button.Parent = previewUiList
		button.Activated:Connect(function()
			local ok, errorMessage = pcall(displayPreviewUi, uiIndex)
			if not ok then previewStatusLabel.Text = tostring(errorMessage) end
		end)
	end
end

displayPreviewUi = function(index)
	if #previewUis == 0 then
		previewModuleLabel.Text = "No UI modules"
		previewStatusLabel.Text = "Waiting for compiled .luml files."
		if previewRoot then previewRoot:Destroy(); previewRoot = nil end
		renderPreviewUiList()
		return
	end
	previewUiIndex = ((index - 1) % #previewUis) + 1
	local ui = previewUis[previewUiIndex]
	local candidateRoot = createPreviewTree(ui)
	candidateRoot.Parent = previewViewport
	if previewRoot then previewRoot:Destroy() end
	previewRoot = candidateRoot
	previewModuleLabel.Text = ui.name
	previewStatusLabel.Text = string.format("%s · revision %d", ui.sourceFile, previewRevision)
	renderPreviewUiList()
	updatePreviewViewport()
end

updatePreviewViewport = function()
	local viewport = PREVIEW_VIEWPORTS[previewViewportIndex]
	previewSizeButton.Text = string.format("%s %d x %d", viewport.name, viewport.width, viewport.height)
	previewZoomLabel.Text = string.format("%d%%", math.floor(previewZoom * 100 + 0.5))
	local available = previewViewport.AbsoluteSize
	if previewRoot and available.X > 0 and available.Y > 0 then
		previewRoot.Size = UDim2.fromOffset(viewport.width, viewport.height)
		previewRoot.Position = UDim2.fromOffset(
			available.X / 2 + previewPanOffset.X,
			available.Y / 2 + previewPanOffset.Y
		)
		local scale = math.min(available.X / viewport.width, available.Y / viewport.height) * previewZoom
		local scaleObject = previewRoot:FindFirstChild("ViewportScale")
		if scaleObject then scaleObject.Scale = scale end
	end
	updatePreviewGrid()
end

local function pollPreview()
	if not previewWidget.Enabled then return end
	if previewInFlight then return end
	previewInFlight = true
	local ok, response = pcall(function()
		return HttpService:GetAsync(PREVIEW_URL .. "?revision=" .. tostring(previewRevision)
			.. "&serverSessionId=" .. previewServerSessionId, false)
	end)
	if not ok then
		previewStatusLabel.Text = "Preview request failed: " .. tostring(response)
		previewInFlight = false
		return
	end
	if #response > MAX_PREVIEW_BYTES then
		previewStatusLabel.Text = "Preview response exceeds the 4 MiB safety limit."
		previewInFlight = false
		return
	end
	local decoded, payload = pcall(function() return HttpService:JSONDecode(response) end)
	if not decoded then
		previewStatusLabel.Text = "Invalid preview JSON: " .. tostring(payload)
		previewInFlight = false
		return
	end
	local valid, validationError = pcall(validatePreviewPayload, payload)
	if not valid then
		previewStatusLabel.Text = "Invalid preview response: " .. tostring(validationError)
		previewInFlight = false
		return
	end
	setPreviewDiagnostics(payload.diagnostics)
	if payload.changed then
		local nextUis = payload.uis
		local nextIndex = math.min(previewUiIndex, math.max(#nextUis, 1))
		local candidateRoot = nil
		local renderError = nil
		if #nextUis > 0 then
			local built, result = pcall(createPreviewTree, nextUis[nextIndex])
			if built then candidateRoot = result else renderError = result end
		end
		if renderError then
			previewStatusLabel.Text = tostring(renderError)
			previewInFlight = false
			return
		end
		if candidateRoot then
			candidateRoot.Parent = previewViewport
			if previewRoot then previewRoot:Destroy() end
			previewRoot = candidateRoot
		elseif previewRoot then
			previewRoot:Destroy()
			previewRoot = nil
		end
		previewUis = nextUis
		previewUiIndex = nextIndex
		previewRevision = payload.revision
		previewServerSessionId = payload.serverSessionId
		renderPreviewUiList()
		if #previewUis > 0 then
			previewModuleLabel.Text = previewUis[previewUiIndex].name
			previewStatusLabel.Text = string.format("%s · revision %d",
				previewUis[previewUiIndex].sourceFile, previewRevision)
		else
			previewModuleLabel.Text = "No UI modules"
			previewStatusLabel.Text = string.format("%s · revision %d",
				payload.projectName or "Mochi project", previewRevision)
		end
		updatePreviewViewport()
	elseif #payload.diagnostics > 0 then
		previewStatusLabel.Text = string.format("Compile errors · keeping last valid preview (revision %d)", previewRevision)
	elseif previewRevision == 0 then
		previewStatusLabel.Text = "Waiting for the first compiled preview."
	end
	previewInFlight = false
end

local function poll()
	if not connected or requestInFlight then
		return
	end
	requestInFlight = true
	local requested, payloadOrError = pcall(function()
		local body = HttpService:GetAsync(SERVER_URL .. "?revision=" .. tostring(revision), false)
		return HttpService:JSONDecode(body)
	end)
	requestInFlight = false

	if not connected then
		return
	end
	if not requested then
		setStatus("error", "Connection failed", "HTTP request failed:\n" .. tostring(payloadOrError))
		return
	end
	local payload = payloadOrError
	if type(payload) ~= "table" then
		setStatus("error", "Invalid server response", "The sync server did not return a JSON object.")
		return
	end
	if payload.protocol ~= PROTOCOL then
		connected = false
		setStatus("error", "Protocol mismatch", string.format(
			"Protocol mismatch (server %s, plugin %d). Update the server or Mochi Studio plugin.",
			tostring(payload.protocol),
			PROTOCOL
		))
		return
	end
	if type(payload.revision) ~= "number" or not isFiniteNumber(payload.revision)
		or payload.revision < 0 or payload.revision > 9007199254740991 or payload.revision % 1 ~= 0 then
		setStatus("error", "Invalid server response", "The sync server returned an invalid revision number.")
		return
	end
	if type(payload.diagnostics) ~= "table" or type(payload.changed) ~= "boolean"
		or type(payload.nodes) ~= "table" then
		setStatus("error", "Invalid server response", "The sync server returned an invalid protocol-v2 response.")
		return
	end
	local diagnosticsOk, diagnosticCount = pcall(validateDiagnostics, payload.diagnostics)
	local nodesOk, nodeCount = pcall(validateArray, payload.nodes, "Node list")
	if not diagnosticsOk or not nodesOk then
		setStatus("error", "Invalid server response", "The sync server returned an invalid protocol-v2 response.")
		return
	end
	showDiagnostics(payload.diagnostics)
	if payload.projectId == nil and diagnosticCount > 0 then
		setStatus("warning", "Project needs attention", "The project has no valid snapshot yet. Review the diagnostics below.")
		return
	end
	if not isProjectId(payload.projectId) or type(payload.projectName) ~= "string" then
		setStatus("error", "Invalid project identity", "The sync server returned an invalid project identity.")
		return
	end
	if approvedTargetProjectId and approvedTargetProjectId ~= payload.projectId then
		clearOwnershipApproval()
	end
	if activeProjectId and activeProjectId ~= payload.projectId and not payload.changed then
		revision = 0
		setStatus("connecting", "Project changed", "Requesting a complete snapshot for " .. payload.projectName .. ".")
		return
	end
	if not payload.changed and nodeCount ~= 0 then
		setStatus("error", "Invalid server response", "The sync server returned nodes for an unchanged revision.")
		return
	end
	if payload.changed then
		local applied, message = applyRevision(payload, approvedProjectIds)
		if not applied then
			local targetPath, ownerProjectId, currentProjectId = parseOwnershipConflict(message)
			if targetPath and currentProjectId == payload.projectId then
				pendingOwnership = {
					targetPath = targetPath,
					ownerProjectId = ownerProjectId,
					projectId = currentProjectId,
				}
				local affectedCount = countManagedInstances(ownerProjectId)
				ownershipOverrideHint.Text = string.format(
					"This will adopt %d Mochi-managed instances with the old project ID. Old-ID instances absent from the current snapshot will be removed in one undoable sync.",
					affectedCount
				)
				diagnosticsLabel.Text = formatStatusDetail(message)
				diagnosticsLabel.TextColor3 = STATUS_COLORS.warning
				setStatus(
					"warning",
					"Ownership confirmation required",
					"Sync is paused. Review the project IDs and affected instance count before confirming."
				)
				return
			end
			clearOwnershipApproval()
			setStatus("error", "Sync blocked", message)
			return
		end
		revision = payload.revision
		activeProjectId = payload.projectId
		activeNodeCount = nodeCount
		clearOwnershipApproval()
	elseif approvedTargetProjectId then
		clearOwnershipApproval()
	end
	activeProjectId = payload.projectId
	activeProjectName = payload.projectName
	setProjectSummary(activeProjectName, revision, activeNodeCount)
	if diagnosticCount > 0 then
		setStatus("warning", "Connected with diagnostics", string.format(
			"%s is connected. %d project diagnostic(s) need attention.",
			activeProjectName,
			diagnosticCount
		))
	else
		setStatus("connected", "Project synced", string.format(
			"%s is connected. Revision %d is up to date.",
			activeProjectName,
			revision
		))
	end
end

connectButton.MouseButton1Click:Connect(function()
	if connected then
		return
	end
	connected = true
	setStatus("connecting", "Connecting to server", "Looking for a Mochi sync server at http://localhost:34900.")
	task.spawn(function()
		while connected do
			poll()
			task.wait(1)
		end
	end)
end)

disconnectButton.MouseButton1Click:Connect(function()
	connected = false
	clearOwnershipApproval()
	setStatus("offline", "Disconnected", "The project is no longer being watched for changes.")
end)

ownershipOverrideButton.MouseButton1Click:Connect(function()
	local pending = pendingOwnership
	if not connected or not pending then
		return
	end
	if approvedTargetProjectId ~= pending.projectId then
		approvedProjectIds = {}
	end
	approvedTargetProjectId = pending.projectId
	approvedProjectIds[pending.ownerProjectId] = true
	pendingOwnership = nil
	setStatus("connecting", "Override confirmed", "Rechecking the snapshot before transferring the approved Mochi ownership.")
end)

toolbarButton.Click:Connect(function()
	widget.Enabled = not widget.Enabled
end)

previewToolbarButton.Click:Connect(function()
	previewWidget.Enabled = not previewWidget.Enabled
	if previewWidget.Enabled then
		updatePreviewViewport()
		task.spawn(function()
			while previewWidget.Enabled do
				pollPreview()
				task.wait(1)
			end
		end)
	end
end)

previewZoomOutButton.Activated:Connect(function()
	previewZoom = math.max(0.5, previewZoom - 0.25)
	updatePreviewViewport()
end)

previewZoomInButton.Activated:Connect(function()
	previewZoom = math.min(3, previewZoom + 0.25)
	updatePreviewViewport()
end)

previewZoomFitButton.Activated:Connect(function()
	previewZoom = 1
	previewPanOffset = Vector2.zero
	updatePreviewViewport()
end)

previewSizeButton.Activated:Connect(function()
	previewViewportIndex = (previewViewportIndex % #PREVIEW_VIEWPORTS) + 1
	previewPanOffset = Vector2.zero
	updatePreviewViewport()
end)

local previewPanActive = false
local previewLastPanPosition = Vector2.zero
local function isInsidePreviewViewport(position)
	local viewportPosition = previewViewport.AbsolutePosition
	local viewportSize = previewViewport.AbsoluteSize
	return position.X >= viewportPosition.X
		and position.X <= viewportPosition.X + viewportSize.X
		and position.Y >= viewportPosition.Y
		and position.Y <= viewportPosition.Y + viewportSize.Y
end

local previewWheelConnection = previewViewport.InputChanged:Connect(function(input)
	if not previewWidget.Enabled or input.UserInputType ~= Enum.UserInputType.MouseWheel
		or input.Position.Z == 0 then
		return
	end
	local newZoom = math.clamp(previewZoom + input.Position.Z * 0.1, 0.5, 3)
	if newZoom == previewZoom then return end

	local available = previewViewport.AbsoluteSize
	if available.X <= 0 or available.Y <= 0 then return end
	local pointerPosition = Vector2.new(input.Position.X, input.Position.Y) - previewViewport.AbsolutePosition
	local artboardCenter = available / 2 + previewPanOffset
	local zoomRatio = newZoom / previewZoom
	previewPanOffset += (pointerPosition - artboardCenter) * (1 - zoomRatio)
	previewZoom = newZoom
	updatePreviewViewport()
end)

local previewInputBeganConnection = previewViewport.InputBegan:Connect(function(input)
	if not previewWidget.Enabled or input.UserInputType ~= Enum.UserInputType.MouseButton1 then
		return
	end
	local position = Vector2.new(input.Position.X, input.Position.Y)
	if not isInsidePreviewViewport(position) then return end
	if previewRoot then
		local rootPosition = previewRoot.AbsolutePosition
		local rootSize = previewRoot.AbsoluteSize
		if position.X >= rootPosition.X and position.X <= rootPosition.X + rootSize.X
			and position.Y >= rootPosition.Y and position.Y <= rootPosition.Y + rootSize.Y then
			return
		end
	end
	previewPanActive = true
	previewLastPanPosition = position
end)

local previewInputChangedConnection = previewPanel.InputChanged:Connect(function(input)
	if not previewWidget.Enabled then return end
	if previewPanActive and input.UserInputType == Enum.UserInputType.MouseMovement then
		local position = Vector2.new(input.Position.X, input.Position.Y)
		previewPanOffset += position - previewLastPanPosition
		previewLastPanPosition = position
		updatePreviewViewport()
	end
end)

local previewInputEndedConnection = previewPanel.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		previewPanActive = false
	end
end)

previewViewport:GetPropertyChangedSignal("AbsoluteSize"):Connect(updatePreviewViewport)

plugin.Unloading:Connect(function()
	connected = false
	previewWidget.Enabled = false
	previewInputBeganConnection:Disconnect()
	previewInputChangedConnection:Disconnect()
	previewInputEndedConnection:Disconnect()
	previewWheelConnection:Disconnect()
	clearOwnershipApproval()
	themeConnection:Disconnect()
end)
