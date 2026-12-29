-- Health bars for the NPCs in one folder. Call NpcBars.start(folder) once from a LocalScript.
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local modules = ReplicatedStorage:WaitForChild("MochiUI")
local EnemyBar = require(modules:WaitForChild("EnemyBar"))
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

local NpcBars = {}
local npcFolder

local function decorate(gui, radius)
	for _, object in gui:GetDescendants() do
		if object:IsA("UICorner") then
			object.CornerRadius = UDim.new(0, radius)
		end
		if CollectionService:HasTag(object, "outline") then
			local stroke = Instance.new("UIStroke")
			stroke.Color = Color3.fromHex("161b2e")
			stroke.Thickness = 2.5
			stroke.Parent = object
		end
	end
end

local tracked = {}

local function addEnemyBar(humanoid)
	local model = humanoid.Parent
	if tracked[humanoid] or not model then
		return
	end
	tracked[humanoid] = true

	local head = model:WaitForChild("Head", 5) or model:WaitForChild("HumanoidRootPart", 5)
	if not head or not humanoid:IsDescendantOf(npcFolder) then
		tracked[humanoid] = nil
		return
	end

	humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None

	local ui = EnemyBar.mount()
	local bar = ui.bar
	bar.Name = "EnemyBar"
	bar.Adornee = head
	bar.Size = UDim2.fromScale(4.5, 1.4) -- in studs
	bar.StudsOffsetWorldSpace = Vector3.new(0, 3, 0)
	bar.MaxDistance = 60
	bar.LightInfluence = 0
	bar.ResetOnSpawn = false
	bar.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	bar.Parent = playerGui
	decorate(bar, 16)
	ui.enemyName.Text = model.Name

	local function show(health)
		local max = math.max(humanoid.MaxHealth, 1)
		local ratio = math.clamp(health / max, 0, 1)
		local size = UDim2.fromScale(ratio, 1)
		ui.fill.Size = size
		ui.fill.Visible = ratio > 0
		TweenService:Create(ui.ghost, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Size = size }):Play()
		ui.amount.Text = math.ceil(health) .. " / " .. math.ceil(max)
	end

	local connections = {}
	local function remove()
		for _, connection in connections do
			connection:Disconnect()
		end
		tracked[humanoid] = nil
		bar:Destroy()
		ui.screen:Destroy()
	end

	table.insert(connections, humanoid.AncestryChanged:Connect(function()
		if not humanoid:IsDescendantOf(npcFolder) then
			remove()
		end
	end))

	if model:GetAttribute("AutoDamage") then
		task.spawn(function()
			local health = humanoid.MaxHealth
			while bar.Parent do
				show(health)
				task.wait(1)
				health = if health > 0 then math.max(0, health - 10) else humanoid.MaxHealth
			end
		end)
	else
		local function update()
			show(humanoid.Health)
			bar.Enabled = humanoid.Health > 0
		end
		table.insert(connections, humanoid.HealthChanged:Connect(update))
		table.insert(connections, humanoid:GetPropertyChangedSignal("MaxHealth"):Connect(update))
		update()
	end
end

local function watch(object)
	if object:IsA("Humanoid") then
		task.spawn(addEnemyBar, object)
	end
end

function NpcBars.start(folder)
	npcFolder = folder
	folder.DescendantAdded:Connect(watch)
	for _, object in folder:GetDescendants() do
		watch(object)
	end
end

return NpcBars