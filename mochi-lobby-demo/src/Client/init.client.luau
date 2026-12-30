local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")

local modules = ReplicatedStorage:WaitForChild("MochiUI")
local function mount(name)
	return require(modules:WaitForChild(name)).mount()
end

local NpcBars = require(script:WaitForChild("NpcBars"))
print(NpcBars)
NpcBars.start(workspace:WaitForChild("NPCs"))

local hud = mount("Hud")
hud.screen.DisplayOrder = 10
local bag, shop, daily, settings = mount("Bag"), mount("Shop"), mount("Daily"), mount("Settings")

task.spawn(require(script:WaitForChild("LoadingScreen")).play) 
require(script:WaitForChild("Outlines")).start()
for _, kind in { Enum.CoreGuiType.Health, Enum.CoreGuiType.Backpack, Enum.CoreGuiType.PlayerList } do
	pcall(StarterGui.SetCoreGuiEnabled, StarterGui, kind, false)
end

for _, handle in { hud, bag, shop, daily, settings } do
	for _, object in handle.screen:GetDescendants() do
		for _, tag in CollectionService:GetTags(object) do
			if string.match(tag, "outline$") then
				local stroke = Instance.new("UIStroke")
				stroke.Color = Color3.fromHex("161b2e")
				stroke.Thickness = 2.5
				stroke.Parent = object
			end
		end
	end
end

local function isPress(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local function onClick(face, callback)
	local function set(down)
		face.Position = UDim2.fromOffset(0, if down then 4 else 0)
	end
	face.InputBegan:Connect(function(input)
		if isPress(input) then set(true) end
	end)
	face.InputEnded:Connect(function(input)
		if isPress(input) then set(false) end
	end)
	face.MouseLeave:Connect(function() set(false) end)
	face.Activated:Connect(callback)
end

local toastId = 0
local function toast(message)
	toastId += 1
	local mine = toastId
	hud.toast.Text = message
	hud.toast.Visible = true
	task.delay(1.8, function()
		if mine == toastId then hud.toast.Visible = false end
	end)
end

local coins, hp, gems = 12450, 75, 7
local owned, claimed = false, false

local function setCoins(amount)
	coins = amount
	local text = tostring(coins)
	if coins >= 1000 then
		text = string.sub(text, 1, -4) .. "," .. string.sub(text, -3)
	end
	hud.coins.Text = text
end

local windows = { openBag = bag, openShop = shop, openDaily = daily, openSettings = settings }
for button, target in windows do
	onClick(hud[button .. "_face"], function()
		local open = not target.window.Visible
		for _, other in windows do
			other.window.Visible = false
		end
		target.window.Visible = open
	end)
	onClick(target.close_face, function()
		target.window.Visible = false
	end)
end

local function selectable(slots)
	local function choose(picked)
		for _, slot in slots do
			if slot == picked then
				CollectionService:AddTag(slot, "slotOn")
			else
				CollectionService:RemoveTag(slot, "slotOn")
			end
		end
	end
	for _, slot in slots do
		slot.Activated:Connect(function() choose(slot) end)
	end
	choose(slots[1])
	return choose
end

local hotbar = { hud.hot1, hud.hot2, hud.hot3 }
local chooseHot = selectable(hotbar)
selectable({ bag.s1, bag.s2, bag.s3, bag.s4, bag.s5, bag.s6, bag.s7, bag.s8 })

local keys = { [Enum.KeyCode.One] = 1, [Enum.KeyCode.Two] = 2, [Enum.KeyCode.Three] = 3 }
UserInputService.InputBegan:Connect(function(input, typing)
	local index = keys[input.KeyCode]
	if index and not typing then
		chooseHot(hotbar[index])
	end
end)

local tabs = { tabPets = "Your pets show up here.", tabHats = "Your hats show up here.", tabTrails = "Your trails show up here." }
for name, message in tabs do
	onClick(bag[name .. "_face"], function()
		for other in tabs do
			local face = bag[other .. "_face"]
			CollectionService:RemoveTag(face, if other == name then "Btn-gray" else "Btn-blue")
			CollectionService:AddTag(face, if other == name then "Btn-blue" else "Btn-gray")
		end
		bag.pane.Text = message
	end)
end

local function confirmPurchase(asking)
	shop.offer.Visible = not asking
	shop.confirm.Visible = asking
	shop.info.Text = if asking then "Buy it for 500 coins?" else "Baby dragon pet"
end
onClick(shop.buy_face, function()
	if owned then
		toast("You already own this")
	else
		confirmPurchase(true)
	end
end)
onClick(shop.no_face, function() confirmPurchase(false) end)
onClick(shop.yes_face, function()
	confirmPurchase(false)
	if coins >= 500 then
		owned = true
		setCoins(coins - 500)
		toast("Bought baby dragon")
	else
		toast("Not enough coins")
	end
end)

onClick(daily.claim_face, function()
	if claimed then
		toast("Come back tomorrow")
		return
	end
	claimed = true
	setCoins(coins + 500)
	daily.info.Text = "Claimed!"
	toast("+500 coins")
end)

onClick(hud.gem_face, function()
	if gems >= 10 then
		toast("Quest done")
		return
	end
	gems += 1
	hud.questFill.Size = UDim2.fromScale(gems / 10, 1)
	hud.questText.Text = gems .. " / 10"
	if gems == 10 then toast("Quest complete!") end
end)

onClick(settings.damage_face, function()
	hp = if hp > 0 then math.max(0, hp - 15) else 100
	hud.hpFill.Size = UDim2.fromScale(hp / 100, 1)
	hud.hpText.Text = hp .. " / 100"
end)
onClick(settings.locked_face, function() toast("Locked") end)

settings.code.Text = ""
settings.code.PlaceholderText = "Enter a code"
settings.code.FocusLost:Connect(function(enter)
	if enter and settings.code.Text ~= "" then
		toast("Code entered")
		settings.code.Text = ""
	end
end)

local function switch(button, knob, on)
	local function show()
		knob.Position = UDim2.fromOffset(if on then 34 else 4, 4)
		if on then
			CollectionService:AddTag(button, "switchOn")
		else
			CollectionService:RemoveTag(button, "switchOn")
		end
	end
	button.Activated:Connect(function()
		on = not on
		show()
	end)
	show()
end
switch(settings.music, settings.musicKnob, true)
switch(settings.sfx, settings.sfxKnob, false)

local dragging = false
local function slide(x)
	local track = settings.track
	local value = math.clamp((x - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
	settings.level.Size = UDim2.fromScale(value, 1)
	settings.volume.Text = "Volume " .. math.floor(value * 100 + 0.5) .. "%"
end
settings.track.InputBegan:Connect(function(input)
	if isPress(input) then
		dragging = true
		slide(input.Position.X)
	end
end)
UserInputService.InputChanged:Connect(function(input)
	local move = input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch
	if dragging and move then slide(input.Position.X) end
end)
UserInputService.InputEnded:Connect(function(input)
	if isPress(input) then dragging = false end
end)

---------------------------------------------------------------------------
-- World UI: a board on the face of WallPart, a floating sign above AnchorPart
---------------------------------------------------------------------------
local playerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local BOARD_FACE = Enum.NormalId.Right
local WELCOME_BOARD_FACE = Enum.NormalId.Left 

local function place(gui, partName)
	gui.Adornee = workspace:FindFirstChild(partName, true)
	gui.ResetOnSpawn = false
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	gui.Parent = playerGui
end

local function decorate(gui, radius)
	for _, object in gui:GetDescendants() do
		if object:IsA("UICorner") then
			object.CornerRadius = UDim.new(0, radius)
		end
		for _, tag in CollectionService:GetTags(object) do
			if tag == "outline" then
				local stroke = Instance.new("UIStroke")
				stroke.Color = Color3.fromHex("161b2e")
				stroke.Thickness = 2.5
				stroke.Parent = object
			end
		end
	end
end

local function onWorldClick(face, callback)
	face.MouseButton1Down:Connect(function()
		face.Position = UDim2.fromScale(0, 0.1)
	end)
	local function release()
		face.Position = UDim2.fromScale(0, 0)
	end
	face.MouseButton1Up:Connect(release)
	face.MouseLeave:Connect(release)
	face.Activated:Connect(callback)
end

task.spawn(function()
	local ui = require(modules:WaitForChild("Wall")).mount()
	local board = ui.board
	place(board, "WallPart")
	board.Face = BOARD_FACE
	board.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	board.CanvasSize = Vector2.new(800, 500)
	board.LightInfluence = 0
	decorate(board, 20)

	local popId = 0
	local function pop(message)
		popId += 1
		local mine = popId
		ui.toast.Text = message
		task.delay(1.8, function()
			if mine == popId then ui.toast.Text = " " end
		end)
	end

	for name, label in { blue = "Blue", red = "Red", gold = "Gold" } do
		onWorldClick(ui[name .. "_face"], function()
			ui.pressed.Text = "You pressed " .. label .. "!"
		end)
	end

	local progress = 20
	onWorldClick(ui.add_face, function()
		progress = if progress >= 100 then 0 else progress + 10
		ui.fill.Size = UDim2.fromScale(progress / 100, 1)
		ui.fill.Visible = progress > 0
		ui.percent.Text = "Progress " .. progress .. "%"
		if progress == 100 then pop("Full!") end
	end)

	onWorldClick(ui.pop_face, function() pop("Hello from Mochi!") end)

	local party = false
	ui.party.Activated:Connect(function()
		party = not party
		ui.partyDot.Position = UDim2.fromScale(if party then 0.54 else 0.06, 0.1)
		ui.party.BackgroundColor3 = Color3.fromHex(if party then "3ddc54" else "9aa3b8")
		pop(if party then "Party time! 🎉" else "Party over")
	end)

	-- the header cycles colours while party mode is on
	local header
	for _, object in board:GetDescendants() do
		if object:IsA("TextLabel") and string.find(object.Text, "PLAYGROUND") then
			header = object
		end
	end
	local hue = 0
	while true do
		hue = (hue + 0.05) % 1
		header.TextColor3 = if party then Color3.fromHSV(hue, 0.7, 1) else Color3.new(1, 1, 1)
		task.wait(0.1)
	end
end)

task.spawn(function()
	local ui = require(modules:WaitForChild("Welcome")).mount()
	local board = ui.board
	place(board, "WelcomeWall")
	board.Face = WELCOME_BOARD_FACE
	board.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	board.CanvasSize = Vector2.new(800, 500)
	board.LightInfluence = 0
	decorate(board, 20)
end)

task.spawn(function()
	local ui = require(modules:WaitForChild("About")).mount()
	local board = ui.board
	place(board, "AboutWall")
	board.Face = WELCOME_BOARD_FACE
	board.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	board.CanvasSize = Vector2.new(800, 500)
	board.LightInfluence = 0
	decorate(board, 20)
end)
task.spawn(function()
	local ui = require(modules:WaitForChild("Installation")).mount()
	local board = ui.board
	place(board, "InstallationWall")
	board.Face = WELCOME_BOARD_FACE
	board.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
	board.CanvasSize = Vector2.new(800, 500)
	board.LightInfluence = 0
	decorate(board, 20)
end)