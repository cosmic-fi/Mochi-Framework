local CollectionService = game:GetService("CollectionService")

local Runtime = {}

function Runtime.managed(instance)
	instance:SetAttribute("MochiRuntimeManaged", true)
	return instance
end

function Runtime.addStyleRule(styleSheet, selector, priority, properties)
	local rule = Instance.new("StyleRule")
	rule.Selector = selector
	rule.Priority = priority
	rule:SetProperties(properties)
	rule.Parent = styleSheet
	return rule
end

function Runtime.bindResponsive(screen, bindings)
	local Workspace = game:GetService("Workspace")
	local connections = {}
	local watchedParents = {}
	local camera
	local cameraConnection
	local disposed = false
	local refresh

	-- Lay out in a virtual design resolution, then scale the whole UI to fit.
	local DESIGN = Vector2.new(960, 500)
	local factor = 1
	local root, uiScale
	if screen:IsA("ScreenGui") then
		root = Instance.new("Frame")
		root.Name = "__MochiScaleRoot"
		root.BackgroundTransparency = 1
		root.BorderSizePixel = 0
		uiScale = Instance.new("UIScale")
		uiScale.Parent = root
		for _, child in screen:GetChildren() do
			if child:IsA("GuiObject") then
				child.Parent = root
			end
		end
		root.Parent = screen
		table.insert(connections, screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			refresh()
		end))
	end

	local function parentSize(parent)
		if parent:IsA("ScreenGui") then
			return screen.AbsoluteSize / factor
		elseif parent:IsA("SurfaceGui") then
			return parent.CanvasSize
		elseif parent:IsA("GuiBase2d") then
			local surface = parent.Parent
			while surface and not surface:IsA("SurfaceGui") do
				surface = surface.Parent
			end
			if surface then
				local surfaceSize = surface.AbsoluteSize
				if surfaceSize.X <= 0 or surfaceSize.Y <= 0 then
					return Vector2.zero
				end
				return Vector2.new(
					parent.AbsoluteSize.X * surface.CanvasSize.X / surfaceSize.X,
					parent.AbsoluteSize.Y * surface.CanvasSize.Y / surfaceSize.Y
				)
			end
			return parent.AbsoluteSize / factor
		end
		return camera and camera.ViewportSize or Vector2.new(0, 0)
	end

	local function watchParent(parent)
		if watchedParents[parent] then
			return
		end
		watchedParents[parent] = true
		if parent:IsA("SurfaceGui") then
			table.insert(connections, parent:GetPropertyChangedSignal("CanvasSize"):Connect(refresh))
		elseif parent:IsA("GuiBase2d") and not parent:IsA("ScreenGui") then
			table.insert(connections, parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(refresh))
		end
	end

	local function watchCamera()
		if cameraConnection then
			cameraConnection:Disconnect()
			cameraConnection = nil
		end
		camera = Workspace.CurrentCamera
		if camera then
			cameraConnection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(refresh)
		end
		refresh()
	end

	refresh = function()
		if disposed or not screen.Parent then
			return
		end
		local full = screen:IsA("ScreenGui") and screen.AbsoluteSize
		if full and full.X > 0 and full.Y > 0 then
			factor = math.min(full.X / DESIGN.X, full.Y / DESIGN.Y, 2.5)
			uiScale.Scale = factor
			root.Size = UDim2.fromScale(1 / factor, 1 / factor)
		end
		for _, binding in ipairs(bindings) do
			watchParent(binding.parent)
			if binding.target.Parent ~= nil then
				local size = parentSize(binding.parent)
				if size.X > 0 and size.Y > 0 then
					binding.update(size)
				end
			end
		end
	end

	table.insert(connections, Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watchCamera))
	watchCamera()

	return refresh, function()
		if disposed then
			return
		end
		disposed = true
		if cameraConnection then
			cameraConnection:Disconnect()
		end
		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end
		table.clear(connections)
		table.clear(watchedParents)
	end
end

function Runtime.createHandle(screen, ids, templates, cleanup)
	local handle = {
		screen = screen,
		templates = templates,
	}
	for id, instance in pairs(ids) do
		handle[id] = instance
	end

	function handle:getByClass(className)
		local matches = {}
		for _, instance in CollectionService:GetTagged(className) do
			if instance:IsDescendantOf(screen) then
				table.insert(matches, instance)
			end
		end
		return matches
	end

	function handle:destroy()
		if cleanup then
			cleanup()
			cleanup = nil
		end
		if screen:GetAttribute("MochiRuntimeManaged") == true and screen.Parent then
			screen:Destroy()
		end
	end

	return handle
end

local TweenService = game:GetService("TweenService")
local CollectionService = game:GetService("CollectionService")

-- Keeps scaling centred without fighting the layout code that sets Position.
local function centerAnchor(object)
	local applied
	local function apply()
		if object.Position == applied then
			return
		end
		local delta = Vector2.new(0.5, 0.5) - object.AnchorPoint
		local size, position = object.Size, object.Position
		applied = UDim2.new(
			position.X.Scale + size.X.Scale * delta.X, position.X.Offset + size.X.Offset * delta.X,
			position.Y.Scale + size.Y.Scale * delta.Y, position.Y.Offset + size.Y.Offset * delta.Y
		)
		object.AnchorPoint = Vector2.new(0.5, 0.5)
		object.Position = applied
	end
	object:GetPropertyChangedSignal("Position"):Connect(apply)
	apply()
end

function Runtime.animate(screen, className, frames, options)
	local function start(object)
		if not object:IsA("GuiObject") or not CollectionService:HasTag(object, className) then
			return
		end
		local uiScale
		local fades = {}
		for _, frame in frames do
			if frame.values.scale and not uiScale then
				centerAnchor(object)
				uiScale = object:FindFirstChildOfClass("UIScale") or Instance.new("UIScale")
				uiScale.Parent = object
			end
		end

		local function goals(values)
			local list = {}
			if values.scale then
				table.insert(list, { uiScale, { Scale = values.scale } })
			end
			local own = {}
			if values.rotate then
				own.Rotation = values.rotate
			end
			if values.background then
				own.BackgroundColor3 = values.background
			end
			if values.color and (object:IsA("TextLabel") or object:IsA("TextButton")) then
				own.TextColor3 = values.color
			end
			if values.opacity then
				for property, base in fades do
					own[property] = 1 - (1 - base) * values.opacity
				end
			end
			if values.width or values.height then
				own.Size = UDim2.new(values.width or object.Size.X, values.height or object.Size.Y)
			end
			if values.left or values.top then
				-- left and top describe the top-left corner, whatever the anchor is.
				local anchor, size = object.AnchorPoint, own.Size or object.Size
				own.Position = UDim2.new(
					if values.left then values.left + UDim.new(size.X.Scale * anchor.X, size.X.Offset * anchor.X) else object.Position.X,
					if values.top then values.top + UDim.new(size.Y.Scale * anchor.Y, size.Y.Offset * anchor.Y) else object.Position.Y
				)
			end
			if values.right or values.bottom then
				local anchor, size = object.AnchorPoint, own.Size or object.Size
				local position = own.Position or object.Position
				local function far(value, length, point)
					local rest = 1 - point
					return UDim.new(1 - value.Scale - length.Scale * rest, -value.Offset - length.Offset * rest)
				end
				own.Position = UDim2.new(
					if values.right then far(values.right, size.X, anchor.X) else position.X,
					if values.bottom then far(values.bottom, size.Y, anchor.Y) else position.Y
				)
			end
			if values.zIndex then
				own.ZIndex = values.zIndex
			end
			if values.order then
				own.LayoutOrder = values.order
			end
			if values.fontFamily and (object:IsA("TextLabel") or object:IsA("TextButton")) then
				own.Font = values.fontFamily
			end
			if values.fontSize and (object:IsA("TextLabel") or object:IsA("TextButton")) then
				own.TextSize = values.fontSize
			end
			local function child(class)
				local found = object:FindFirstChildOfClass(class) or Instance.new(class)
				found.Parent = object
				return found
			end
			if values.borderWidth or values.borderColor then
				local stroke = child("UIStroke")
				stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				table.insert(list, { stroke, { Thickness = values.borderWidth, Color = values.borderColor } })
			end
			if values.borderRadius then
				table.insert(list, { child("UICorner"), { CornerRadius = UDim.new(0, values.borderRadius) } })
			end
			local pad = {}
			for _, side in { "Top", "Right", "Bottom", "Left" } do
				local amount = values["padding" .. side] or values.padding
				if amount then
					pad["Padding" .. side] = UDim.new(0, amount)
				end
			end
			if next(pad) then
				table.insert(list, { child("UIPadding"), pad })
			end
			if values.gap then
				local layout = object:FindFirstChildWhichIsA("UIListLayout", true)
				if layout then
					table.insert(list, { layout, { Padding = UDim.new(0, values.gap) } })
				end
			end
			if values.minWidth or values.minHeight or values.maxWidth or values.maxHeight then
				local limit = child("UISizeConstraint")
				local low, high = limit.MinSize, limit.MaxSize
				table.insert(list, { limit, {
					MinSize = Vector2.new(values.minWidth or low.X, values.minHeight or low.Y),
					MaxSize = Vector2.new(values.maxWidth or high.X, values.maxHeight or high.Y),
				} })
			end
			table.insert(list, { object, own })
			return list
		end

		local run = 0
		local function play()
			run += 1
			local mine = run
			-- Read the styled transparency once, before the first fade.
			if next(fades) == nil then
				fades.BackgroundTransparency = object.BackgroundTransparency
				if object:IsA("TextLabel") or object:IsA("TextButton") then
					fades.TextTransparency = object.TextTransparency
				elseif object:IsA("ImageLabel") or object:IsA("ImageButton") then
					fades.ImageTransparency = object.ImageTransparency
				end
			end
			task.spawn(function()
				local cycle = 0
				while mine == run and object.Parent and (options.count < 0 or cycle < options.count) do
					local reverse = options.alternate and cycle % 2 == 1
					for step = 1, #frames do
						local frame = frames[if reverse then #frames - step + 1 else step]
						local previous = if step == 1 then nil else frames[if reverse then #frames - step + 2 else step - 1]
						local duration = if previous then math.abs(frame.at - previous.at) * options.duration else 0
						for _, goal in goals(frame.values) do
							for _, name in { "Font", "ZIndex", "LayoutOrder" } do
								if goal[2][name] ~= nil then
									goal[1][name] = goal[2][name]
									goal[2][name] = nil
								end
							end
							if duration > 0 then
								TweenService:Create(goal[1], TweenInfo.new(duration, options.style, options.direction), goal[2]):Play()
							else
								for property, value in goal[2] do
									goal[1][property] = value
								end
							end
						end
						if duration > 0 then
							task.wait(duration)
						end
						if mine ~= run then
							return
						end
					end
					cycle += 1
				end
			end)
		end

		if options.trigger then
			-- A transition remembers the current values, then tweens to the state and back.
			local previous
			local function set(active)
				if next(fades) == nil then
					fades.BackgroundTransparency = object.BackgroundTransparency
					if object:IsA("TextLabel") or object:IsA("TextButton") then
						fades.TextTransparency = object.TextTransparency
					end
				end
				local list = goals(frames[1].values)
				if not previous then
					previous = {}
					for _, goal in list do
						local old = {}
						for property in goal[2] do
							old[property] = goal[1][property]
						end
						table.insert(previous, { goal[1], old })
					end
				end
				for _, goal in if active then list else previous do
					local smooth = {}
					for property, value in goal[2] do
						if property == "Font" or property == "ZIndex" or property == "LayoutOrder" then
							goal[1][property] = value
						else
							smooth[property] = value
						end
					end
					TweenService:Create(goal[1], TweenInfo.new(options.duration, options.style, options.direction), smooth):Play()
				end
			end
			if options.trigger == "hover" then
				object.MouseEnter:Connect(function() set(true) end)
				object.MouseLeave:Connect(function() set(false) end)
			else
				local function pressed(input)
					return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
				end
				object.InputBegan:Connect(function(input) if pressed(input) then set(true) end end)
				object.InputEnded:Connect(function(input) if pressed(input) then set(false) end end)
			end
			return
		end

		object:GetPropertyChangedSignal("Visible"):Connect(function()
			if object.Visible then
				play()
			end
		end)
		play()
	end

	for _, object in screen:GetDescendants() do
		start(object)
	end
	screen.DescendantAdded:Connect(start)
end

function Runtime.backgroundImage(screen, className, options)
	local tags = game:GetService("CollectionService")
	local styleSheet = screen:FindFirstChildOfClass("StyleSheet")
	local connections = {}
	local watchedWorldGuis = {}
	local watchedAncestry = {}
	local applied = {}
	local cleanup

	-- Children must draw above their parent for the image to sit behind the content.
	if screen:IsA("ScreenGui") then
		screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	end

	local function connect(signal, callback)
		table.insert(connections, signal:Connect(callback))
	end

	local function disconnectConnection(connection)
		connection:Disconnect()
		local index = table.find(connections, connection)
		if index then
			table.remove(connections, index)
		end
	end

	local function disconnect()
		for _, connection in connections do
			connection:Disconnect()
		end
		table.clear(connections)
		for object in applied do
			cleanup(object)
		end
		table.clear(watchedAncestry)
		for worldGui, previousBehavior in watchedWorldGuis do
			if worldGui.Parent and worldGui.ZIndexBehavior == Enum.ZIndexBehavior.Sibling then
				worldGui.ZIndexBehavior = previousBehavior
			end
		end
		table.clear(watchedWorldGuis)
	end

	local function ownsWorldGui(worldGui)
		local styleLink = worldGui:FindFirstChildOfClass("StyleLink")
		return styleSheet ~= nil and styleLink ~= nil and styleLink.StyleSheet == styleSheet
	end

	local apply
	cleanup = function(object)
		local layers = applied[object]
		if not layers then
			return
		end
		for _, connection in layers.connections do
			connection:Disconnect()
		end
		if layers.label then
			layers.label:Destroy()
		end
		layers.image:Destroy()
		if layers.textTransparency ~= nil and object.Parent and object.TextTransparency == 1 then
			object.TextTransparency = layers.textTransparency
		end
		applied[object] = nil
	end

	local function unwatchAncestry(object)
		local watcher = watchedAncestry[object]
		if not watcher then
			return
		end
		watchedAncestry[object] = nil
		disconnectConnection(watcher.ancestry)
		disconnectConnection(watcher.destroying)
	end

	local function watchWorldGui(worldGui)
		if watchedWorldGuis[worldGui] or not ownsWorldGui(worldGui) then
			return
		end
		watchedWorldGuis[worldGui] = worldGui.ZIndexBehavior
		worldGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		connect(worldGui.DescendantAdded, apply)
		local styleLink = worldGui:FindFirstChildOfClass("StyleLink")
		if styleLink then
			connect(styleLink:GetPropertyChangedSignal("StyleSheet"), function()
				if not ownsWorldGui(worldGui) then
					for object in applied do
						if object:IsDescendantOf(worldGui) then
							cleanup(object)
						end
					end
				end
			end)
		end
		connect(worldGui.ChildRemoved, function(child)
			if child:IsA("StyleLink") and not ownsWorldGui(worldGui) then
				for object in applied do
					if object:IsDescendantOf(worldGui) then
						cleanup(object)
					end
				end
			end
		end)
	end

	local function findWorldGui(object)
		local ancestor = object.Parent
		while ancestor do
			if ancestor:IsA("SurfaceGui") or ancestor:IsA("BillboardGui") then
				return ancestor, ownsWorldGui(ancestor)
			end
			ancestor = ancestor.Parent
		end
	end

	local function watchAncestry(object)
		if watchedAncestry[object] then
			return
		end
		local watcher = {}
		watcher.ancestry = object.AncestryChanged:Connect(function()
			apply(object)
		end)
		watcher.destroying = object.Destroying:Connect(function()
			cleanup(object)
			unwatchAncestry(object)
		end)
		watchedAncestry[object] = watcher
		table.insert(connections, watcher.ancestry)
		table.insert(connections, watcher.destroying)
	end

	apply = function(object)
		if not object:IsA("GuiObject") then
			return
		end
		if not tags:HasTag(object, className) then
			cleanup(object)
			unwatchAncestry(object)
			return
		end
		watchAncestry(object)
		local worldGui, worldGuiOwned = findWorldGui(object)
		if worldGui and not worldGuiOwned then
			cleanup(object)
			return
		end
		if worldGui then
			watchWorldGui(worldGui)
		elseif not object:IsDescendantOf(screen) then
			cleanup(object)
			return
		end
		if applied[object] then
			return
		end

		local image = Instance.new("ImageLabel")
		image.Name = "__MochiBackground"
		image.Size = UDim2.fromScale(1, 1)
		image.BackgroundTransparency = 1
		image.Image = options.image
		image.ScaleType = options.scaleType
		if options.slice then
			image.ScaleType = Enum.ScaleType.Slice
			image.SliceCenter = options.slice
		end
		image.ZIndex = 0
		local corner = object:FindFirstChildOfClass("UICorner")
		if corner then
			local copy = corner:Clone()
			copy.Parent = image
		end
		local layers = { image = image, connections = {} }
		applied[object] = layers
		image.Parent = object

		if not (object:IsA("TextButton") or object:IsA("TextLabel")) then
			return
		end
		-- The image covers the button's own text, so mirror the text above it (buttons and text).
		layers.textTransparency = object.TextTransparency
		local label = Instance.new("TextLabel")
		label.Name = "__MochiLabel"
		label.Size = UDim2.fromScale(1, 1)
		label.BackgroundTransparency = 1
		label.Parent = object
		layers.label = label
		local properties = { "Text", "TextColor3", "TextSize", "FontFace", "TextScaled", "RichText" }
		local function sync()
			for _, property in properties do
				local ok, styled = pcall(object.GetStyled, object, property)
				label[property] = if ok and styled ~= nil then styled else object[property]
			end
		end
		for _, property in properties do
			table.insert(layers.connections, object:GetPropertyChangedSignal(property):Connect(sync))
		end
		table.insert(layers.connections, object:GetPropertyChangedSignal("GuiState"):Connect(function()
			task.defer(sync)
		end))
		object.TextTransparency = 1
		sync()
		task.defer(sync)
	end

	connect(screen.DescendantAdded, apply)
	connect(tags:GetInstanceAddedSignal(className), apply)
	connect(tags:GetInstanceRemovedSignal(className), function(object)
		cleanup(object)
		unwatchAncestry(object)
	end)
	connect(screen.Destroying, disconnect)

	for _, object in screen:GetDescendants() do
		apply(object)
	end
	for _, object in tags:GetTagged(className) do
		apply(object)
	end
end

return Runtime
