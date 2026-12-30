local CollectionService = game:GetService("CollectionService")
local ContentProvider = game:GetService("ContentProvider")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local modules = ReplicatedStorage:WaitForChild("MochiUI")
local LoadingUI = require(modules:WaitForChild("LoadingUI"))

local MIN_SECONDS = 5
local TIPS = {
	"Tip: press 1, 2 or 3 to switch items",
	"Tip: claim your daily reward",
	"Tip: visit the Pet Shop",
	"Tip: Made with 😀 and 🧋",
}

local LoadingScreen = {}

function LoadingScreen.play()
	local ui = LoadingUI.mount()
	ReplicatedFirst:RemoveDefaultLoadingScreen()
	ui.backdrop.Active = true 

	for _, object in ui.screen:GetDescendants() do
		for _, tag in CollectionService:GetTags(object) do
			if string.match(tag, "outline$") then
				local stroke = Instance.new("UIStroke")
				stroke.Color = Color3.fromHex("161b2e")
				stroke.Thickness = 2.5
				stroke.Parent = object
			end
		end
	end

	ui.icon.Rotation = -12
	TweenService:Create(ui.icon, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Rotation = 12 }):Play()

	local skipped = false
	ui.skip_face.Activated:Connect(function()
		skipped = true
	end)

	local loaded = 0
	task.spawn(function()
		if not game:IsLoaded() then
			game.Loaded:Wait()
		end
		local assets = {}
		for _, object in workspace:GetDescendants() do
			if object:IsA("MeshPart") or object:IsA("Decal") or object:IsA("Sound") then
				table.insert(assets, object)
			end
		end
		for index, asset in assets do
			if skipped then
				return
			end
			ContentProvider:PreloadAsync({ asset })
			loaded = index / #assets
		end
		loaded = 1
	end)

	local start = os.clock()
	local progress = 0
	while progress < 1 and not skipped do
		local elapsed = os.clock() - start
		progress = math.min(loaded, elapsed / MIN_SECONDS, 1)
		ui.loadFill.Size = UDim2.fromScale(progress, 1)
		ui.percent.Text = math.floor(progress * 100) .. "%"
		ui.tip.Text = TIPS[math.floor(elapsed / 2) % #TIPS + 1]
		task.wait()
	end

	local slide = TweenService:Create(ui.backdrop, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.In), { Position = UDim2.fromScale(0, -1.2) })
	slide:Play()
	slide.Completed:Wait()
	ui.screen:Destroy()
end

return LoadingScreen
