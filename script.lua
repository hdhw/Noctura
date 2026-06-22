local selectedLuckyBlock

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/UI-Libraries/main/Vynixius/Source.lua"))()

-- Get game name and check if supported
local gameName = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
local supportedGames = {
	"Surf for Lucky Blocks"
}

local isSupported = false
for _, game_name in ipairs(supportedGames) do
	if gameName == game_name then
		isSupported = true
		break
	end
end

local Window = Library:AddWindow({
	title = {"🌑 Noctura", gameName},
	theme = {
		Accent = Color3.fromRGB(145, 57, 227)
	},
	key = Enum.KeyCode.RightControl,
	default = true
})

local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- ========== ABOUT TAB ==========

local Tab = Window:AddTab("About", {default = true})
local AboutSection = Tab:AddSection("Noctura")

local player = game.Players.LocalPlayer
AboutSection:AddLabel("Welcome " .. player.Name .. "!")
AboutSection:AddLabel("Your Display Name is  " .. player.DisplayName .. "!")
AboutSection:AddLabel("")

if isSupported then
	AboutSection:AddLabel("Game: " .. gameName)
	AboutSection:AddLabel("")
	AboutSection:AddLabel("Fun Fact:")

	local funFacts = {
		"Roblox was founded in 2006!",
		"Lua was created in 1993 at PUC-Rio University in Brazil!",
		"Roblox uses Lua as its scripting language!",
		"Over 200 million users play Roblox monthly!",
		"The first game on Roblox was launched in 2005!",
		"Lua is used in many games like World of Warcraft!",
		"'Lua' means 'Moon' in Portuguese!",
		"Roblox Studio has millions of developers!",
		"Roblox Robux is the in-game currency!",
		"DevEx allows developers to cash out their Robux!",
		"Lua is a lightweight and fast scripting language!",
		"Roblox was created by David Baszucki and Erik Cassel!"
	}

	local randomFact = funFacts[math.random(1, #funFacts)]
	AboutSection:AddLabel("📌 " .. randomFact)
else
	AboutSection:AddLabel("Game: " .. gameName)
	AboutSection:AddLabel("")
	AboutSection:AddLabel("⚠️ This game is not supported yet!")
	AboutSection:AddLabel("")
	AboutSection:AddLabel("Supported Games:")
	for _, game_name in ipairs(supportedGames) do
		AboutSection:AddLabel("💕 " .. game_name)
	end
end

AboutSection:AddLabel("")
AboutSection:AddButton("Join the Discord", function()
    firesignal(ReplicatedStorage.SharedModules.Network.Remotes["Send Notification"].OnClientEvent, "Noctura doesnt have an Official Discord Yet!", "Divine", 6)
end)

-- ========== PLAYER TAB ==========
if isSupported then
	local PlayerTab = Window:AddTab("Player")
	local FlySection = PlayerTab:AddSection("Flight")
	
	local flyActive = false
	local flySpeed = 1000
	local flyConnection
	
	FlySection:AddToggle("Fly", {default = false}, function(v)
		flyActive = v
		
		if v then
			local player = game.Players.LocalPlayer
			local character = player.Character or player.CharacterAdded:Wait()
			local hrp = character:WaitForChild("HumanoidRootPart")
			local humanoid = character:WaitForChild("Humanoid")
			
			-- Create flying body parts
			local bodyVelocity = Instance.new("BodyVelocity")
			bodyVelocity.Velocity = Vector3.new(0, 0, 0)
			bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
			bodyVelocity.Parent = hrp
			
			local bodyGyro = Instance.new("BodyGyro")
			bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
			bodyGyro.D = 500
			bodyGyro.Parent = hrp
			
			-- Store for later
			_G.bodyVelocity = bodyVelocity
			_G.bodyGyro = bodyGyro
			
			local UserInputService = game:GetService("UserInputService")
			local camera = workspace.CurrentCamera
			
			local flyConnection
			flyConnection = game:GetService("RunService").RenderStepped:Connect(function()
				if not flyActive or not character.Parent then
					flyConnection:Disconnect()
					if bodyVelocity then bodyVelocity:Destroy() end
					if bodyGyro then bodyGyro:Destroy() end
					return
				end
				
				local moveDirection = Vector3.new(0, 0, 0)
				
				if UserInputService:IsKeyDown(Enum.KeyCode.W) then
					moveDirection = moveDirection + (camera.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit
				end
				if UserInputService:IsKeyDown(Enum.KeyCode.S) then
					moveDirection = moveDirection - (camera.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit
				end
				if UserInputService:IsKeyDown(Enum.KeyCode.A) then
					moveDirection = moveDirection - camera.CFrame.RightVector
				end
				if UserInputService:IsKeyDown(Enum.KeyCode.D) then
					moveDirection = moveDirection + camera.CFrame.RightVector
				end
				if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
					moveDirection = moveDirection + Vector3.new(0, 1, 0)
				end
				if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
					moveDirection = moveDirection - Vector3.new(0, 1, 0)
				end
				
				if moveDirection.Magnitude > 0 then
					moveDirection = moveDirection.Unit
				end
				
				bodyVelocity.Velocity = moveDirection * flySpeed
				bodyGyro.CFrame = camera.CFrame
			end)
			
			_G.flyConnection = flyConnection
		else
			if _G.flyConnection then
				_G.flyConnection:Disconnect()
			end
			if _G.bodyVelocity then
				_G.bodyVelocity:Destroy()
			end
			if _G.bodyGyro then
				_G.bodyGyro:Destroy()
			end
		end
	end)
	
	FlySection:AddLabel("Speed: " .. flySpeed)
	FlySection:AddLabel("Controls: WASD to move")
	FlySection:AddLabel("Space to go up, Ctrl to go down")

end

-- ========== MAIN TAB ==========
if isSupported then
	local Tab = Window:AddTab("Main")
	local FarmSection = Tab:AddSection("Auto Farm")

	-- ========== UTILITIES TAB ==========
	local UtilitiesTab = Window:AddTab("Utilities")
	local UtilitiesSection = UtilitiesTab:AddSection("Teleport")

	-- ========== UPGRADES TAB ==========
	local UpgradesTab = Window:AddTab("Upgrades")
	local FriendUpgradesSection = UpgradesTab:AddSection("Friend Upgrades")
	local SpeedUpgradesSection = UpgradesTab:AddSection("Speed Upgrades")
	local OtherUpgradesSection = UpgradesTab:AddSection("Other Upgrades")

	-- ========== ACTIONS TAB ==========
	local ActionsTab = Window:AddTab("Actions")
	local ActionsSection = ActionsTab:AddSection("Quick Actions")

	-- ========== MENU TAB ==========
	local MenuTab = Window:AddTab("Menu")
	local MenuSection = MenuTab:AddSection("Settings")

	local collectEvent = ReplicatedStorage.SharedModules.Network.Remotes["Collect Earnings"]
	local upgradeFriend = ReplicatedStorage.SharedModules.Network.Remotes["Upgrade Friend"]
	local upgradeSpeed = ReplicatedStorage.SharedModules.Network.Remotes["Upgrade Speed"]
	local upgradeSpeed5 = ReplicatedStorage.SharedModules.Network.Remotes["Upgrade Speed 5"]
	local sellAll = ReplicatedStorage.SharedModules.Network.Remotes["Sell All Friends"]
	local rebirthEvent = ReplicatedStorage.SharedModules.Network.Remotes.Rebirth
	local upgradeCarry = ReplicatedStorage.SharedModules.Network.Remotes["Upgrade Carry Limit"]
	local upgradeBoost = ReplicatedStorage.SharedModules.Network.Remotes["Upgrade Boost"]
	local buyBoard = ReplicatedStorage.SharedModules.Network.Remotes["Buy Board Upgrade"]

	local collecting = false
	local upgradingFriend = false
	local upgradingSpeed = false

	FarmSection:AddToggle("Burst Collect 1-100", {default = false}, function(v)
		collecting = v

		if v then
			task.spawn(function()
				local Event = ReplicatedStorage.SharedModules.Network.Remotes["Collect Earnings"]

				while collecting do
					for i = 1, 100 do
						task.spawn(function()
							if not collecting then return end
							Event:FireServer(tostring(i))
						end)
					end

					task.wait(0.2)
				end
			end)
		end
	end)

	FarmSection:AddButton("Collect Once (All)", function()
		for i = 1, 100 do
			collectEvent:FireServer(tostring(i))
			task.wait(0.01)
		end
	end)

	-- ========== UPGRADES TAB FEATURES ==========

	FriendUpgradesSection:AddToggle("Burst Upgrade Friend 1-100", {default = false}, function(v)
		upgradingFriend = v

		if v then
			task.spawn(function()
				while upgradingFriend do
					for i = 1, 100 do
						task.spawn(function()
							if not upgradingFriend then return end
							upgradeFriend:FireServer(tostring(i))
						end)
					end

					task.wait(0.2)
				end
			end)
		end
	end)

	FriendUpgradesSection:AddButton("Upgrade Friend Once (Plot 3)", function()
		upgradeFriend:FireServer("3")
	end)

	SpeedUpgradesSection:AddToggle("Auto Upgrade Speed", {default = false}, function(v)
		upgradingSpeed = v

		if v then
			task.spawn(function()
				while upgradingSpeed do
					upgradeSpeed:FireServer()
					task.wait(0.05)
				end
			end)
		end
	end)

	SpeedUpgradesSection:AddToggle("Auto Upgrade Speed 5x", {default = false}, function(v)
		upgradingSpeed = v

		if v then
			task.spawn(function()
				while upgradingSpeed do
					upgradeSpeed5:FireServer()
					task.wait(0.05)
				end
			end)
		end
	end)

	OtherUpgradesSection:AddToggle("Auto Upgrade Boost", {default = false}, function(v)
		upgradingSpeed = v

		if v then
			task.spawn(function()
				while upgradingSpeed do
					upgradeBoost:FireServer()
					task.wait(0.05)
				end
			end)
		end
	end)

	OtherUpgradesSection:AddToggle("Auto Upgrade Carry Limit", {default = false}, function(v)
		upgradingSpeed = v

		if v then
			task.spawn(function()
				while upgradingSpeed do
					upgradeCarry:FireServer()
					task.wait(0.05)
				end
			end)
		end
	end)


	SpeedUpgradesSection:AddButton("Upgrade Speed Once", function()
		upgradeSpeed:FireServer()
	end)

	SpeedUpgradesSection:AddButton("Upgrade Speed 5x Once", function()
		upgradeSpeed5:FireServer()
	end)

	OtherUpgradesSection:AddButton("Upgrade Carry Limit", function()
		upgradeCarry:FireServer()
	end)

	OtherUpgradesSection:AddButton("Upgrade Boost", function()
		upgradeBoost:FireServer()
	end)

	-- ========== ACTIONS TAB FEATURES ==========

	ActionsSection:AddLabel("You must require a Brainrot in your inventory to use Sell All.")
	ActionsSection:AddLabel("Also it is unrecommended to use Auto Sell All.")

	ActionsSection:AddToggle("Auto Sell All", {default = false}, function(v)
		upgradingSpeed = v

		if v then
			task.spawn(function()
				while upgradingSpeed do
					sellAll:FireServer()
					task.wait(0.05)
				end
			end)
		end
	end)

	ActionsSection:AddButton("Sell All Friends", function()
		sellAll:FireServer()
	end)

	ActionsSection:AddLabel("You must be able to have enough speed to Rebirth (Use Auto Upgrade Speed 5x)")


	ActionsSection:AddToggle("Auto Rebirth", {default = false}, function(v)
		upgradingSpeed = v

		if v then
			task.spawn(function()
				while upgradingSpeed do
					rebirthEvent:FireServer()
					task.wait(0.05)
				end
			end)
		end
	end)

	ActionsSection:AddButton("Rebirth", function()
		rebirthEvent:FireServer()
	end)

	-- ========== MENU TAB FEATURES ==========

	MenuSection:AddButton("Destroy GUI", function()
		if Window then
			pcall(function()
				Window:Destroy()
			end)
		end

		for _, v in ipairs(game:GetService("CoreGui"):GetChildren()) do
			if v.Name:lower():find("vynix") or v.Name:lower():find("hub") then
				v:Destroy()
			end
		end
	end)

	-- ========== UTILITIES TAB FEATURES ==========

	UtilitiesSection:AddButton("Teleport to Base", function()
		local player = game.Players.LocalPlayer
		local playerName = player.Name
		local workspace = game:GetService("Workspace")
		
		-- Check each BasePos
		for i = 1, 5 do
			local basePosName = "BasePos" .. i
			local basePos = workspace:FindFirstChild("Plots")
			
			if basePos then
				basePos = basePos:FindFirstChild(basePosName)
				
				if basePos then
					-- Try to get the owner value
					local owner = basePos:GetAttribute("owner") or (basePos:FindFirstChild("owner") and basePos.owner.Value)
					
					if owner == playerName then
						-- Found the player's base, teleport to it
						local base = basePos:FindFirstChild("Base")
						if base then
							player.Character:MoveTo(base.Position + Vector3.new(0, 3, 0))
							break
						end
					end
				end
			end
		end
	end)

	local selectedZone = "Transcendent"

	UtilitiesSection:AddDropdown("Select Zone", {"Brainrot God", "Common", "Divine", "Epic", "Legendary", "Mythic", "OG", "Rare", "Secret", "Transcendent"}, {default = 10}, function(zone)
		selectedZone = zone
	end)

	UtilitiesSection:AddButton("Teleport to Zone", function()
		local player = game:GetService("Players").LocalPlayer
		local character = player.Character or player.CharacterAdded:Wait()
		local hrp = character:WaitForChild("HumanoidRootPart")

		local target = workspace:WaitForChild("Map")
			:WaitForChild("GuardianSpawns")
			:WaitForChild(selectedZone)

		hrp.CFrame = target.CFrame + Vector3.new(0, 3, 0)
	end)

	local selectedLuckyBlock = nil

	-- Get all lucky blocks (removes duplicates)
	local function getLuckyBlocks()
		local blocks = {}
		local seenBlocks = {}
		local friendsFolder = workspace:FindFirstChild("Live")
		
		if friendsFolder then
			friendsFolder = friendsFolder:FindFirstChild("Friends")
			
			if friendsFolder then
				for _, model in ipairs(friendsFolder:GetChildren()) do
					if model:IsA("Model") and not seenBlocks[model.Name] then
						table.insert(blocks, model.Name)
						seenBlocks[model.Name] = true
					end
				end
			end
		end
		
		return blocks
	end

	-- Initial lucky blocks list
	local luckyBlocks = getLuckyBlocks()
	UtilitiesSection:AddDropdown("Select Lucky Block", luckyBlocks, {default = 1}, function(block)
		selectedLuckyBlock = block
	end)

	UtilitiesSection:AddButton("Refresh Lucky Blocks", function()
    print("Refreshing Lucky Blocks...")

    local blocks = getLuckyBlocks()

    if #blocks > 0 then
        selectedLuckyBlock = blocks[1]
    end

    print("Found: " .. table.concat(blocks, ", "))
end)

	UtilitiesSection:AddButton("Teleport to Lucky Block", function()
		-- Refresh the list to catch new/deleted blocks
		luckyBlocks = getLuckyBlocks()
		
		if not selectedLuckyBlock or selectedLuckyBlock == "" then 
			selectedLuckyBlock = luckyBlocks[1]
		end
		
		-- Check if selected block still exists
		local blockExists = false
		for _, block in ipairs(luckyBlocks) do
			if block == selectedLuckyBlock then
				blockExists = true
				break
			end
		end
		
		if not blockExists then
			print("Selected block no longer exists!")
			return
		end
		
		local player = game:GetService("Players").LocalPlayer
		local character = player.Character or player.CharacterAdded:Wait()
		local hrp = character:WaitForChild("HumanoidRootPart")
		
		local friendsFolder = workspace:FindFirstChild("Live")
		if friendsFolder then
			friendsFolder = friendsFolder:FindFirstChild("Friends")
			if friendsFolder then
				local block = friendsFolder:FindFirstChild(selectedLuckyBlock)
				if block then
					-- Get the CFrame from the model's PrimaryPart or first part
					local targetCFrame = block.PrimaryPart and block.PrimaryPart.CFrame or block:FindFirstChildOfClass("Part").CFrame
					hrp.CFrame = targetCFrame + Vector3.new(0, 3, 0)
				end
			end
		end
	end)

	-- Instant Proximity Prompts
	local instantPromptsActive = false

	local function makePromptsInstant()
		for _, prompt in ipairs(game:GetDescendants()) do
			if prompt:IsA("ProximityPrompt") then
				prompt.HoldDuration = 0
			end
		end
	end

	UtilitiesSection:AddToggle("Instant Proximity Prompts", {default = false}, function(v)
		instantPromptsActive = v
		
		if v then
			makePromptsInstant()
			
			-- Monitor for new prompts
			local connection
			connection = game.DescendantAdded:Connect(function(descendant)
				if instantPromptsActive and descendant:IsA("ProximityPrompt") then
					descendant.HoldDuration = 0
				end
			end)
			
			-- Store connection to disconnect later if needed
			_G.proximityConnection = connection
		else
			if _G.proximityConnection then
				_G.proximityConnection:Disconnect()
				_G.proximityConnection = nil
			end
		end
	end)

else
	local Tab = Window:AddTab("Main")
	local FarmSection = Tab:AddSection("Auto Farm")
	FarmSection:AddLabel("This game is not supported.")
	FarmSection:AddLabel("Check the About tab for supported games.")
	
	local UtilitiesTab = Window:AddTab("Utilities")
	local UtilitiesSection = UtilitiesTab:AddSection("Teleport")
	UtilitiesSection:AddLabel("This game is not supported.")
	
	local UpgradesTab = Window:AddTab("Upgrades")
	local FriendUpgradesSection = UpgradesTab:AddSection("Friend Upgrades")
	FriendUpgradesSection:AddLabel("This game is not supported.")
	local SpeedUpgradesSection = UpgradesTab:AddSection("Speed Upgrades")
	SpeedUpgradesSection:AddLabel("This game is not supported.")
	local OtherUpgradesSection = UpgradesTab:AddSection("Other Upgrades")
	OtherUpgradesSection:AddLabel("This game is not supported.")
	
	local ActionsTab = Window:AddTab("Actions")
	local ActionsSection = ActionsTab:AddSection("Quick Actions")
	ActionsSection:AddLabel("This game is not supported.")
	
	local MenuTab = Window:AddTab("Menu")
	local MenuSection = MenuTab:AddSection("Settings")
end

