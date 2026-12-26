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

return Runtime
