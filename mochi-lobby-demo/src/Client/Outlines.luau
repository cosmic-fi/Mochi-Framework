local INK = Color3.fromRGB(22, 27, 46)
local LINE_THICKNESS = 0.04 
local BOX_DISTANCE = 250 
local MAX_BOXES = 1500
local HIGHLIGHT_DISTANCE = 400
local MAX_HIGHLIGHTS = 200 
local MAX_PART_SIZE = 500 
local REFRESH = 0.5 

local Outlines = {}
local started = false

local function isOptedOut(instance)
	while instance and instance ~= workspace do
		if instance:GetAttribute("NoOutline") then
			return true
		end
		instance = instance.Parent
	end
	return false
end

local function characterOf(part)
	local model = part:FindFirstAncestorOfClass("Model")
	while model do
		if model:FindFirstChildOfClass("Humanoid") then
			return model
		end
		model = model:FindFirstAncestorOfClass("Model")
	end
	return nil
end

local function classify(part)
	local character = characterOf(part)
	if character then
		return "highlight", character
	end
	if part:IsA("Part") and part.Shape == Enum.PartType.Block and not part:FindFirstChildWhichIsA("DataModelMesh") then
		return "box", part
	end
	return "highlight", part:FindFirstAncestorOfClass("Model") or part
end

function Outlines.start()
	if started then
		return
	end
	started = true

	local folder = Instance.new("Folder")
	folder.Name = "Outlines"
	folder.Parent = workspace

	local parts = {}
	local boxes = {} 
	local highlights = {}

	local function track(instance)
		if instance:IsA("BasePart") and not instance:IsA("Terrain") then
			parts[instance] = true
		end
	end

	workspace.DescendantAdded:Connect(track)
	workspace.DescendantRemoving:Connect(function(instance)
		parts[instance] = nil
	end)
	for _, instance in workspace:GetDescendants() do
		track(instance)
	end

	local function newBox()
		local box = Instance.new("SelectionBox")
		box.Color3 = INK
		box.LineThickness = LINE_THICKNESS
		box.SurfaceTransparency = 1
		box.Parent = folder
		return box
	end

	local function newHighlight()
		local highlight = Instance.new("Highlight")
		highlight.OutlineColor = INK
		highlight.OutlineTransparency = 0
		highlight.FillTransparency = 1
		highlight.DepthMode = Enum.HighlightDepthMode.Occluded
		highlight.Parent = folder
		return highlight
	end

	local function nearest(distances, limit)
		local list = {}
		for target in distances do
			table.insert(list, target)
		end
		table.sort(list, function(a, b)
			return distances[a] < distances[b]
		end)
		local keep = {}
		for i = 1, math.min(#list, limit) do
			keep[list[i]] = true
		end
		return keep
	end

	local function refresh()
		local camera = workspace.CurrentCamera
		if not camera then
			return
		end
		local origin = camera.CFrame.Position
		local boxWanted, highlightWanted = {}, {}

		for part in parts do
			local size = part.Size
			if part.Transparency >= 0.95 or math.max(size.X, size.Y, size.Z) > MAX_PART_SIZE or isOptedOut(part) then
				continue
			end
			local distance = (part.Position - origin).Magnitude - size.Magnitude / 2
			local kind, target = classify(part)
			if kind == "box" then
				if distance <= BOX_DISTANCE then
					boxWanted[target] = distance
				end
			elseif distance <= HIGHLIGHT_DISTANCE then
				highlightWanted[target] = math.min(distance, highlightWanted[target] or math.huge)
			end
		end

		local keepBoxes = nearest(boxWanted, MAX_BOXES)
		for part, box in boxes do
			if not keepBoxes[part] then
				box:Destroy()
				boxes[part] = nil
			end
		end
		for part in keepBoxes do
			if not boxes[part] then
				local box = newBox()
				box.Adornee = part
				boxes[part] = box
			end
		end

		local keepHighlights = nearest(highlightWanted, MAX_HIGHLIGHTS)
		local spare = {}
		for target, highlight in highlights do
			if not keepHighlights[target] then
				highlights[target] = nil
				table.insert(spare, highlight)
			end
		end
		for target in keepHighlights do
			if not highlights[target] then
				local highlight = table.remove(spare) or newHighlight()
				highlight.Adornee = target
				highlights[target] = highlight
			end
		end
		for _, highlight in spare do
			highlight:Destroy()
		end
	end

	task.spawn(function()
		while true do
			refresh()
			task.wait(REFRESH)
		end
	end)
end

return Outlines
