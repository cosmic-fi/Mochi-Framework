local ChangeHistoryService = game:GetService("ChangeHistoryService")
local HttpService = game:GetService("HttpService")

local PROTOCOL = 2
local MAX_SCRIPT_SOURCE_LENGTH = 199999
local SERVER_URL = "http://localhost:34900/v2/sync"
local MANAGED_ATTRIBUTE = "MochiManaged"
local PROJECT_ID_ATTRIBUTE = "MochiProjectId"
local MANAGED_PROPERTIES_ATTRIBUTE = "MochiManagedProperties"

local toolbar = plugin:CreateToolbar("Mochi")
local TOOLBAR_ICON = "rbxasset://textures/PluginManagement/Plugins.png"
local toolbarButton = toolbar:CreateButton("Mochi Sync", "Connect to the Mochi project sync server", TOOLBAR_ICON)
local widget = plugin:CreateDockWidgetPluginGuiAsync(
	"MochiSyncWidget",
	DockWidgetPluginGuiInfo.new(Enum.InitialDockState.Right, false, false, 410, 560, 340, 440)
)
widget.Title = "Mochi Sync"
local studioSettings = settings().Studio
local studioTheme = studioSettings.Theme
local palette = {}
local surfaceFrames = {}
local borderStrokes = {}
local mainTextLabels = {}
local mutedTextLabels = {}
local currentStatusState = "offline"
local hasProjectDiagnostics = false
local BRAND_COLOR = Color3.fromRGB(168, 214, 114)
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

local brandMark = Instance.new("TextLabel")
brandMark.Name = "BrandMark"
brandMark.BackgroundColor3 = BRAND_COLOR
brandMark.BorderSizePixel = 0
brandMark.Position = UDim2.fromOffset(0, 5)
brandMark.Size = UDim2.fromOffset(40, 40)
brandMark.Font = Enum.Font.GothamBold
brandMark.Text = "M"
brandMark.TextColor3 = Color3.fromRGB(22, 27, 46)
brandMark.TextSize = 19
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
connectButton.TextColor3 = Color3.fromRGB(22, 27, 46)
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

plugin.Unloading:Connect(function()
	connected = false
	clearOwnershipApproval()
	themeConnection:Disconnect()
end)
