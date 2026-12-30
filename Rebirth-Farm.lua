local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer

local function tpToCFrame(cf)
    local char = player.Character or player.CharacterAdded:Wait()
    local root = char:WaitForChild("HumanoidRootPart", 10)
    if root then
        root.CFrame = cf
    end
end

local codeRemote = ReplicatedStorage:WaitForChild("rEvents"):WaitForChild("codeRemote")
local promoCodes = {
    "mightygems2500",
    "ultimate250",
    "spacegems50",
    "megalift50",
    "speedy50",
    "epicreward500",
    "MillionWarriors",
    "frostgems10",
    "Musclestorm50",
    "Skyagility50",
    "galaxycrystal50",
    "supermuscle100",
    "superpunch100",
    "launch250",
    "bossstrike",
    "bossguard"
}

for _, code in ipairs(promoCodes) do
    pcall(function()
        codeRemote:InvokeServer(code)
    end)
    task.wait(0.5)
end

task.wait(5)

pcall(function()
    ReplicatedStorage.rEvents.changeSpeedSizeRemote:InvokeServer("changeSize", 2)
end)

tpToCFrame(CFrame.new(-33.5616, 10.4942, 1954.7833, -0.990278, -0.000000, 0.139100, -0.000000, 1.000000, 0.000000, -0.139100, 0.000000, -0.990278))

task.wait(1.5)

pcall(function()
    local Event = ReplicatedStorage.rEvents.openCrystalRemote
    Event:InvokeServer("openCrystal", "Blue Crystal")
end)

task.wait(4)

tpToCFrame(CFrame.new(-37.7414, 17.4647, 1840.7186, 0.998848, 0.000000, 0.047976, -0.000000, 1.000000, -0.000000, -0.047976, 0.000000, 0.998848))

task.wait(1.5)

pcall(function()
    local Event = ReplicatedStorage.rEvents.areaTravelRemote
    Event:InvokeServer("travelToArea", Workspace.areaCircles:GetChildren()[5])
end)

task.wait(2)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ZorVexAutoFarm"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local toggleBtn = Instance.new("ImageButton")
toggleBtn.Name = "ToggleButton"
toggleBtn.Size = UDim2.new(0, 50, 0, 50)
toggleBtn.Position = UDim2.new(0, 15, 0, 15)
toggleBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
toggleBtn.BackgroundTransparency = 0.1
toggleBtn.BorderSizePixel = 0
toggleBtn.AutoButtonColor = false
toggleBtn.Image = "rbxassetid://91981940230704"
toggleBtn.ImageColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.ScaleType = Enum.ScaleType.Fit
toggleBtn.Parent = screenGui

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 12)
toggleCorner.Parent = toggleBtn

for i = 3, 6 do
    local stroke = Instance.new("UIStroke")
    stroke.Thickness = i
    stroke.Transparency = 0.9
    stroke.Color = Color3.fromRGB(0, 0, 0)
    stroke.Parent = toggleBtn
end

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 390, 0, 225)
mainFrame.Position = UDim2.new(0.5, -210, 0.5, -112)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 16)
mainCorner.Parent = mainFrame

for i = 3, 6 do
    local stroke = Instance.new("UIStroke")
    stroke.Thickness = i
    stroke.Transparency = 0.9
    stroke.Color = Color3.fromRGB(0, 0, 0)
    stroke.Parent = mainFrame
end

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(0, 220, 0, 40)
titleLabel.Position = UDim2.new(0, 130, 0, 15)
titleLabel.BackgroundTransparency = 1
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Text = "Auto Farm ZorVex"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 20
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = mainFrame

local textGradient = Instance.new("UIGradient")
textGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(200, 200, 200)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(10, 10, 10)),
	ColorSequenceKeypoint.new(1, ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 200)).Value)
})
textGradient.Offset = Vector2.new(-1, 0)
textGradient.Parent = titleLabel

task.spawn(function()
	local offset = -1
	while true do
		offset = offset + 0.005
		if offset > 1 then offset = -1 end
		textGradient.Offset = Vector2.new(offset, 0)
		RunService.RenderStepped:Wait()
	end
end)

local logoPlaceholder = Instance.new("ImageLabel")
logoPlaceholder.Name = "Logo"
logoPlaceholder.Size = UDim2.new(0, 75, 0, 75)
logoPlaceholder.Position = UDim2.new(0, 35, 0, -2)
logoPlaceholder.BackgroundTransparency = 1
logoPlaceholder.Image = "rbxassetid://91981940230704"
logoPlaceholder.Parent = mainFrame

local logoCorner = Instance.new("UICorner")
logoCorner.CornerRadius = UDim.new(0, 8)
logoCorner.Parent = logoPlaceholder

local textBox = Instance.new("TextBox")
textBox.Name = "TargetRebirth"
textBox.Size = UDim2.new(0, 340, 0, 36)
textBox.Position = UDim2.new(0, 25, 0, 72)
textBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
textBox.BorderSizePixel = 0
textBox.Font = Enum.Font.Gotham
textBox.PlaceholderText = "Target Rebirth"
textBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
textBox.Text = ""
textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
textBox.TextSize = 15
textBox.Parent = mainFrame

local textCorner = Instance.new("UICorner")
textCorner.CornerRadius = UDim.new(0, 8)
textCorner.Parent = textBox

local strengthBox = Instance.new("TextBox")
strengthBox.Name = "TargetStrength"
strengthBox.Size = UDim2.new(0, 340, 0, 36)
strengthBox.Position = UDim2.new(0, 25, 0, 116)
strengthBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
strengthBox.BorderSizePixel = 0
strengthBox.Font = Enum.Font.Gotham
strengthBox.PlaceholderText = "Target Strength"
strengthBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
strengthBox.Text = ""
strengthBox.TextColor3 = Color3.fromRGB(255, 255, 255)
strengthBox.TextSize = 15
strengthBox.Parent = mainFrame

local strengthCorner = Instance.new("UICorner")
strengthCorner.CornerRadius = UDim.new(0, 8)
strengthCorner.Parent = strengthBox

local eatEggBtn = Instance.new("TextButton")
eatEggBtn.Name = "EatEggButton"
eatEggBtn.Size = UDim2.new(0, 145, 0, 40)
eatEggBtn.Position = UDim2.new(0, 25, 0, 166)
eatEggBtn.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
eatEggBtn.BorderSizePixel = 0
eatEggBtn.Font = Enum.Font.GothamBold
eatEggBtn.Text = "Eat Egg"
eatEggBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
eatEggBtn.TextSize = 16
eatEggBtn.Parent = mainFrame
Instance.new("UICorner", eatEggBtn).CornerRadius = UDim.new(0, 8)

local startBtn = Instance.new("TextButton")
startBtn.Name = "StartButton"
startBtn.Size = UDim2.new(0, 145, 0, 40)
startBtn.Position = UDim2.new(0, 220, 0, 166)
startBtn.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
startBtn.BorderSizePixel = 0
startBtn.Font = Enum.Font.GothamBold
startBtn.Text = "Start Farm"
startBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
startBtn.TextSize = 16
startBtn.Parent = mainFrame
Instance.new("UICorner", startBtn).CornerRadius = UDim.new(0, 8)

toggleBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = not mainFrame.Visible
end)

local suffixMultipliers = {
    k = 1e3,
    m = 1e6,
    b = 1e9,
    t = 1e12,
    qa = 1e15,
    qi = 1e18
}

local function parseFormattedNumber(raw)
    if type(raw) == "number" then
        return raw > 0 and raw or nil
    end
    if type(raw) ~= "string" then
        return nil
    end

    local cleaned = raw:gsub("%s+", ""):gsub(",", ""):lower()
    if cleaned == "" then
        return nil
    end

    local numPart, suffixPart = cleaned:match("^([+-]?%d*%.?%d+)([a-z]*)$")
    if not numPart then
        return nil
    end

    local baseNum = tonumber(numPart)
    if not baseNum or baseNum <= 0 then
        return nil
    end

    if suffixPart == "" then
        return baseNum
    end

    local mult = suffixMultipliers[suffixPart]
    if not mult then
        return nil
    end

    return baseNum * mult
end

local isRunning = false
local isEating = false
getgenv().AutoEatProtein = false

local farmingSpots = {
    CFrame.new(1611.48, 41.23, 830.83),
    CFrame.new(2230.88, 33.93, 306.76),
    CFrame.new(2701.58, 41.23, 298.63),
    CFrame.new(3168.06, 33.93, 868.71),
    CFrame.new(3216.18, 41.23, 1340.75),
    CFrame.new(2697.27, 33.93, 1756.73)
}

local function isSpotOccupied(cf)
    for _, otherPlayer in pairs(Players:GetPlayers()) do
        if otherPlayer ~= player and otherPlayer.Character and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local distance = (otherPlayer.Character.HumanoidRootPart.Position - cf.Position).Magnitude
            if distance < 15 then
                return true
            end
        end
    end
    return false
end

local ultimateOptions = {
    "+1 Daily Spin", "+1 Pet Slot", "+10 Item Capacity", "+5% Rep Speed",
    "Demon Damage", "Galaxy Gains", "Golden Rebirth", "Jungle Swift",
    "Muscle Mind", "x2 Chest Rewards", "Infernal Health", "x2 Quest Rewards"
}

local blockedAnimations = {
    ["rbxassetid://3638729053"] = true, 
    ["rbxassetid://3638767427"] = true
}
local animBlockConnection = nil
local animMonitorConnection = nil

local function setupAnimationBlocking()
    local char = player.Character
    local humanoid = char and char:FindFirstChild("Humanoid")
    if not humanoid or humanoid.Health <= 0 then return end
    
    for _, track in pairs(humanoid:GetPlayingAnimationTracks()) do
        local anim = track.Animation
        local name = track.Name:lower()
        if anim and (blockedAnimations[anim.AnimationId] or name:match("punch") or name:match("attack") or name:match("right")) then
            track:Stop()
        end
    end
    
    if not animBlockConnection then
        animBlockConnection = humanoid.AnimationPlayed:Connect(function(track)
            local anim = track.Animation
            local name = track.Name:lower()
            if anim and (blockedAnimations[anim.AnimationId] or name:match("punch") or name:match("attack") or name:match("right")) then
                track:Stop()
            end
        end)
    end
end

local function stopAnimationBlocking()
    if animBlockConnection then
        animBlockConnection:Disconnect()
        animBlockConnection = nil
    end
end

if not animMonitorConnection then
    animMonitorConnection = RunService.Heartbeat:Connect(function()
        if not isRunning then return end
        local char = player.Character
        local humanoid = char and char:FindFirstChild("Humanoid")
        
        if not humanoid or humanoid.Health <= 0 then
            stopAnimationBlocking()
            return
        end
        
        setupAnimationBlocking()
        
        if tick() % 0.5 < 0.01 then
            for _, track in pairs(humanoid:GetPlayingAnimationTracks()) do
                local anim = track.Animation
                local name = track.Name:lower()
                if anim and (blockedAnimations[anim.AnimationId] or name:match("punch") or name:match("attack") or name:match("right")) then
                    track:Stop()
                end
            end
        end
    end)
end

local function equipTool(toolName)
    local char = player.Character
    local backpack = player:FindFirstChild("Backpack")
    if char and backpack then
        local tool = backpack:FindFirstChild(toolName) or char:FindFirstChild(toolName)
        if tool and tool.Parent == backpack then
            char.Humanoid:EquipTool(tool)
        end
    end
end

local function punch()
    local bp = player:FindFirstChild("Backpack")
    local char = player.Character
    local punchTool = bp and (bp:FindFirstChild("Punch") or char:FindFirstChild("Punch"))
    if punchTool then
        if punchTool.Parent == bp then char.Humanoid:EquipTool(punchTool) end
        local at = punchTool:FindFirstChild("attackTime")
        if at then at.Value = 0.0001 end
        if player:FindFirstChild("muscleEvent") then
            player.muscleEvent:FireServer("punch", "rightHand")
            player.muscleEvent:FireServer("punch", "leftHand")
        end
        punchTool:Activate()
    end
end

local function touchTinyRock()
    local machines = Workspace:FindFirstChild("machinesFolder")
    if not machines then return end
    for _, v in pairs(machines:GetDescendants()) do
        if v.Name == "neededDurability" and v.Value == 0 then
            local rock = v.Parent:FindFirstChild("Rock")
            local rh, lh = player.Character:FindFirstChild("RightHand"), player.Character:FindFirstChild("LeftHand")
            if rock and rh and lh then
                firetouchinterest(rock, rh, 0); firetouchinterest(rock, rh, 1)
                firetouchinterest(rock, lh, 0); firetouchinterest(rock, lh, 1)
                punch()
            end
        end
    end
end

local function activateProteinEgg()
    local character = player.Character
    if not character then return end
    local tool = character:FindFirstChild("Protein Egg") or player.Backpack:FindFirstChild("Protein Egg")
    if tool and player and player:FindFirstChild("muscleEvent") then
        player.muscleEvent:FireServer("proteinEgg", tool)
    end
end

local function getStrengthValue()
    local leaderstats = player:FindFirstChild("leaderstats")
    local strength = leaderstats and leaderstats:FindFirstChild("Strength")
    if strength then
        return tonumber(strength.Value) or 0
    end
    for _, folderName in ipairs({"Data", "Stats"}) do
        local folder = player:FindFirstChild(folderName)
        if folder then
            local s = folder:FindFirstChild("Strength")
            if s then
                return tonumber(s.Value) or 0
            end
        end
    end
    return 0
end

local function sendDiscordWebhook(targetStrengthVal)
    pcall(function()
        local url = "https://discord.com/api/webhooks/1536614688165593138/KL3Iyijmh5yfk1G0vughWn7IcRJN6knBV2toXFDuFPrXjLyqdYb-4zvY6vFeqXrnG3GR"
        local req = (syn and syn.request or http and http.request or http_request or fluxus and fluxus.request or request)
        if req then
            req({
                Url = url,
                Method = "POST",
                Headers = { ["Content-Type"] = "application/json" },
                Body = HttpService:JSONEncode({
                    ["embeds"] = {{
                        ["title"] = "🤖  **Target Tercapai - Farming Dihentikan (ZorVex)** 🤖",
                        ["color"] = 16777215,
                        ["thumbnail"] = { 
                            ["url"] = (function() 
                                local s, r = pcall(function() 
                                    return HttpService:JSONDecode(game:HttpGet("https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds="..Players.LocalPlayer.UserId.."&size=420x420&format=Png&isCircular=false")) 
                                end) 
                                return s and r.data and r.data[1] and r.data[1].imageUrl or "" 
                            end)() 
                        },
                        ["fields"] = {
                            {
                                ["name"] = "**ACCOUNT INFORMATION**", 
                                ["value"] = string.format("```Username    : %s\nDisplay     : %s\nAccount Age : %d Thn\nID Account  : %s```", Players.LocalPlayer.Name, Players.LocalPlayer.DisplayName, math.floor(Players.LocalPlayer.AccountAge/365), tostring(Players.LocalPlayer.UserId)), 
                                ["inline"] = false
                            },
                            {
                                ["name"] = "**PLAYER STATS**", 
                                ["value"] = (function()
                                    local p = Players.LocalPlayer
                                    local function fn(n) 
                                        n = tonumber(n) or 0 
                                        if n < 1000 then return tostring(math.floor(n)) end 
                                        local b = {"", "k", "M", "B", "T", "Qa", "Qi"} 
                                        local i = math.min(math.floor(math.log10(n) / 3), #b - 1) 
                                        return string.format("%.1f", math.floor((n / 10^(i * 3)) * 10) / 10):gsub("%.0$", "") .. b[i + 1] 
                                    end
                                    local function fs(plr, name) 
                                        if not plr then return nil end 
                                        for _, o in ipairs(plr:GetChildren()) do 
                                            if o.Name:lower() == name:lower() and (o:IsA("NumberValue") or o:IsA("IntValue")) then return o end 
                                        end 
                                        local ls = plr:FindFirstChild("leaderstats") 
                                        if ls then 
                                            for _, o in ipairs(ls:GetChildren()) do 
                                                if o.Name:lower() == name:lower() then return o end 
                                            end 
                                        end 
                                        local df = plr:FindFirstChild("Data") or plr:FindFirstChild("Stats") 
                                        if df then 
                                            for _, o in ipairs(df:GetChildren()) do 
                                                if o.Name:lower() == name:lower() then return o end 
                                            end 
                                        end 
                                        return nil 
                                    end
                                    local sp = {}
                                    for _, s in ipairs({
                                        {I = "Rebirths", D = "Rebirth"},
                                        {I = "Strength", D = "Strength"},
                                        {I = "Durability", D = "Durability"},
                                        {I = "Kills", D = "Kill"},
                                        {I = "evilKarma", D = "Evil Karma"},
                                        {I = "goodKarma", D = "Good Karma"},
                                        {I = "Agility", D = "Agility"},
                                        {I = "Brawl", D = "Brawl"}
                                    }) do
                                        local obj = fs(p, s.I)
                                        if not obj and s.I == "Brawl" then obj = fs(p, "Brawls") or fs(p, "BrawlStats") end
                                        table.insert(sp, s.D .. ": " .. fn(obj and obj.Value or 0))
                                    end
                                    if targetStrengthVal then
                                        table.insert(sp, "Target Strength: " .. fn(targetStrengthVal))
                                    end
                                    return "```" .. table.concat(sp, "\n") .. "```"
                                end)(), 
                                ["inline"] = false
                            }
                        },
                        ["footer"] = { ["text"] = "Akun Dibuat Oleh Bot ZorVex & XyLostr • " .. os.date("%Y-%m-%d %H:%M:%S") }
                    }}
                })
            })
        end
    end)
end

startBtn.MouseButton1Click:Connect(function()
    local hasRebirthInput = textBox.Text:gsub("%s+", "") ~= ""
    local hasStrengthInput = strengthBox.Text:gsub("%s+", "") ~= ""

    local targetRebirth = hasRebirthInput and tonumber(textBox.Text) or nil
    local targetStrength = hasStrengthInput and parseFormattedNumber(strengthBox.Text) or nil

    if not hasRebirthInput and not hasStrengthInput then
        startBtn.Text = "Enter Target!"
        task.wait(1.5)
        startBtn.Text = "Start Farm"
        return
    end

    if hasRebirthInput and (not targetRebirth or targetRebirth <= 0) then
        startBtn.Text = "Bad Rebirth!"
        task.wait(1.5)
        startBtn.Text = "Start Farm"
        return
    end

    if hasStrengthInput and not targetStrength then
        startBtn.Text = "Bad Strength!"
        task.wait(1.5)
        startBtn.Text = "Start Farm"
        return
    end

    isRunning = not isRunning
    if isRunning then
        startBtn.Text = "Stop Farm"
        local webhookSent = false

        local function getCurrentRebirths()
            local leaderstats = player:FindFirstChild("leaderstats")
            local rebirths = leaderstats and leaderstats:FindFirstChild("Rebirths")
            return rebirths and (tonumber(rebirths.Value) or 0) or 0
        end

        local function isRebirthDone()
            if not targetRebirth then
                return true
            end
            return getCurrentRebirths() >= targetRebirth
        end

        local function isStrengthDone()
            if not targetStrength then
                return true
            end
            return getStrengthValue() >= targetStrength
        end

        local function areTargetsMet()
            return isRebirthDone() and isStrengthDone()
        end

        local function stopFarmingAndNotify()
            if not isRunning then return end
            isRunning = false
            startBtn.Text = "Start Farm"
            if not webhookSent then
                webhookSent = true
                sendDiscordWebhook(targetStrength)
            end
        end

        task.spawn(function()
            while isRunning do
                if areTargetsMet() then
                    stopFarmingAndNotify()
                    break
                end
                task.wait(0.2)
            end
        end)

        task.spawn(function()
            while isRunning do
                if areTargetsMet() then
                    stopFarmingAndNotify()
                    break
                end

                if targetRebirth and not isRebirthDone() then
                    pcall(function()
                        ReplicatedStorage.rEvents.rebirthRemote:InvokeServer("rebirthRequest")
                    end)
                elseif targetStrength and not isStrengthDone() then
                    local currentStrength = getStrengthValue()
                    local char = player.Character
                    local humanoid = char and char:FindFirstChild("Humanoid")

                    if humanoid and humanoid.Health > 0 then
                        if currentStrength < 5000 then
                            if not char:FindFirstChild("Weight") then
                                equipTool("Weight")
                            end
                            if player:FindFirstChild("muscleEvent") then
                                player.muscleEvent:FireServer("rep")
                            end
                        else
                            if not char:FindFirstChild("Pushups") then
                                equipTool("Pushups")
                            end
                            if player:FindFirstChild("muscleEvent") then
                                player.muscleEvent:FireServer("rep")
                            end
                            touchTinyRock()
                        end
                    end
                end
                task.wait(0.1)
            end
        end)
        
        task.spawn(function()
            while isRunning do
                pcall(function()
                    ReplicatedStorage.rEvents.changeSpeedSizeRemote:InvokeServer("changeSize", 2)
                end)
                task.wait(0.1)
            end
        end)
        
        task.spawn(function()
            while isRunning do
                if areTargetsMet() then break end
                pcall(function()
                    local char = player.Character
                    if char then
                        local weight = char:FindFirstChild("Weight") or player.Backpack:FindFirstChild("Weight")
                        if weight then
                            if weight:FindFirstChild("repTime") then weight.repTime.Value = 0 end
                            if weight.Parent ~= char then char.Humanoid:EquipTool(weight) end
                        end
                    end
                    local event = player:FindFirstChild("muscleEvent") or ReplicatedStorage:FindFirstChild("muscleEvent")
                    if event then event:FireServer("rep") end
                end)
                task.wait(0.5)
            end
        end)
        
        task.spawn(function()
            while isRunning do
                local lockedSpot = nil
                local emptyStartTime = tick()
                
                while isRunning and not lockedSpot do
                    local selectedSpot = nil
                    
                    for _, spot in ipairs(farmingSpots) do
                        if not isSpotOccupied(spot) then
                            selectedSpot = spot
                            break
                        end
                    end
                    
                    local targetSpot = selectedSpot or farmingSpots[1]
                    
                    pcall(function()
                        local char = player.Character
                        local root = char and char:FindFirstChild("HumanoidRootPart")
                        if root then root.CFrame = targetSpot end
                    end)
                    
                    if not isSpotOccupied(targetSpot) then
                        if tick() - emptyStartTime >= 2 then
                            lockedSpot = targetSpot
                        end
                    else
                        emptyStartTime = tick()
                    end
                    
                    task.wait(0.01)
                end
                
                while isRunning and lockedSpot do
                    pcall(function()
                        local char = player.Character
                        local root = char and char:FindFirstChild("HumanoidRootPart")
                        if root then root.CFrame = lockedSpot end
                    end)
                    task.wait(0.01)
                end
            end
        end)
        
        task.spawn(function()
            while isRunning do
                if targetRebirth and not isRebirthDone() then
                    if targetRebirth < 7000 then
                        pcall(function()
                            ReplicatedStorage.rEvents.ultimatesRemote:InvokeServer("upgradeUltimate", "+1 Pet Slot")
                        end)
                    else
                        for _, ultimate in ipairs(ultimateOptions) do
                            if not isRunning then break end
                            pcall(function()
                                ReplicatedStorage.rEvents.ultimatesRemote:InvokeServer("upgradeUltimate", ultimate)
                            end)
                        end
                    end
                end
                task.wait(1)
            end
        end)
        
    else
        startBtn.Text = "Start Farm"
    end
end)

eatEggBtn.MouseButton1Click:Connect(function()
	isEating = not isEating
	getgenv().AutoEatProtein = isEating
	
	if isEating then
		eatEggBtn.Text = "Egg Active"
		
		task.spawn(function()
			while getgenv().AutoEatProtein do
				activateProteinEgg()
				task.wait(1800)
			end
		end)
	else
		eatEggBtn.Text = "Eat Egg"
	end
end)

local localPlayer = game:GetService("Players").LocalPlayer
local VirtualUser = game:GetService("VirtualUser")

pcall(function() 
    if getconnections then 
        for _, v in pairs(getconnections(localPlayer.Idled)) do 
            if v.Disable then v:Disable() elseif v.Disconnect then v:Disconnect() end 
        end 
    end 
end)

localPlayer.Idled:Connect(function() 
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new()) 
end)
