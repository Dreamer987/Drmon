local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/sigmaboyozz/Traianhsang/refs/heads/main/Orion_Red.lua"))()

-- === TẠO CỬA SỔ ===
local Window = OrionLib:MakeWindow({
    Name = "Dragon Blox Full 2 V1.11",
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "TeleportConfig"
})

local Tab = Window:MakeTab({
    Name = "Smart+Anti Band",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})
local Tab1 = Window:MakeTab({
    Name = "Auto Farm👑",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})
local Tab2 = Window:MakeTab({
    Name = "Dungeon",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})
local Tab3 = Window:MakeTab({
    Name = "Auto Skill",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})
local Tab4 = Window:MakeTab({
    Name = "Anti lag",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})


-- =========================================================
-- AUTO SET BOSS - STABLE / AUTO RESTART / AUTO SAVE
-- =========================================================

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")

local Player = Players.LocalPlayer
local BossFolder = workspace:WaitForChild("World Mobs"):WaitForChild("Boss Mobs")

local TweenSpeed = 200

local AutoMeta = false
local AutoPainsHurts = false
local AutoZero = false

local MetaTween = nil
local PainsHurtsTween = nil
local ZeroTween = nil

local MetaRunId = 0
local PainsHurtsRunId = 0
local ZeroRunId = 0

-- =========================================================
-- NÚT Ở TRÊN
-- =========================================================

Tab1:AddToggle({
    Name = "Auto set Meta",
    Default = false,
    Save = true,
    Flag = "AutoMeta",
    Callback = function(Value)
        AutoMeta = Value
        MetaRunId += 1

        if not Value and MetaTween then
            pcall(function()
                MetaTween:Cancel()
            end)
            MetaTween = nil
        end

        if Value then
            local MyRun = MetaRunId

            task.spawn(function()
                while AutoMeta and MyRun == MetaRunId do
                    local Success, Err = pcall(function()
                        -- META CHROMEST -> META COOLEST -> META AMYTHEST
                        local BossData = {
                            {
                                Name = "Meta Chromest",
                                Position = CFrame.new(
                                    -2949.98657, 44.359993, 113.719284,
                                    1, 0, 0, 0, 1, 0, 0, 0, 1
                                )
                            },
                            {
                                Name = "Meta Coolest",
                                Position = CFrame.new(
                                    -1997.33386, 80.0019531, -2640.44287,
                                    1, 0, 0, 0, 1, 0, 0, 0, 1
                                )
                            },
                            {
                                Name = "Meta Amythest",
                                Position = CFrame.new(
                                    1344.54321, 75.0019531, -2866.45361,
                                    1, 0, 0, 0, 1, 0, 0, 0, 1
                                )
                            }
                        }

                        local CurrentIndex = 1

                        local function GetAliveRoot()
                            while AutoMeta and MyRun == MetaRunId do
                                local Character = Player.Character
                                local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
                                local Root = Character and Character:FindFirstChild("HumanoidRootPart")

                                if Humanoid and Root and Humanoid.Health > 0 and Root.Parent then
                                    return Root
                                end

                                task.wait(0.5)
                            end
                        end

                        local function MoveTo(Target)
                            while AutoMeta and MyRun == MetaRunId do
                                local Root = GetAliveRoot()
                                if not Root then return false end

                                local Distance = (Root.Position - Target.Position).Magnitude
                                if Distance <= 3 then
                                    return true
                                end

                                local Tween = TweenService:Create(
                                    Root,
                                    TweenInfo.new(
                                        math.max(Distance / TweenSpeed, 0.05),
                                        Enum.EasingStyle.Linear
                                    ),
                                    {CFrame = Target}
                                )

                                MetaTween = Tween
                                Tween:Play()

                                while AutoMeta
                                    and MyRun == MetaRunId
                                    and Root.Parent
                                    and Player.Character == Root.Parent
                                    and Tween.PlaybackState == Enum.PlaybackState.Playing do
                                    task.wait(0.1)
                                end

                                pcall(function()
                                    Tween:Cancel()
                                end)

                                if not AutoMeta or MyRun ~= MetaRunId then
                                    return false
                                end

                                -- reset hoặc bị hủy tween thì tự lấy Root mới và tween lại
                                task.wait(0.2)
                            end

                            return false
                        end

                        while AutoMeta and MyRun == MetaRunId do
                            local Data = BossData[CurrentIndex]

                            if not MoveTo(Data.Position) then
                                break
                            end

                            -- Chờ boss spawn và chết, không bao giờ tự dừng
                            local BossWasAlive = false

                            while AutoMeta and MyRun == MetaRunId do
                                local Boss = BossFolder:FindFirstChild(Data.Name)
                                local Humanoid = Boss and Boss:FindFirstChildOfClass("Humanoid")

                                if Boss and Humanoid then
                                    if Humanoid.Health > 0 then
                                        BossWasAlive = true
                                    elseif BossWasAlive or Humanoid.Health <= 0 then
                                        break
                                    end
                                end

                                task.wait(0.3)
                            end

                            if not AutoMeta or MyRun ~= MetaRunId then
                                break
                            end

                            task.wait(2)

                            if AutoMeta and MyRun == MetaRunId then
                                CurrentIndex += 1
                                if CurrentIndex > #BossData then
                                    CurrentIndex = 1
                                end
                            end
                        end
                    end)

                    if not Success then
                        warn("Auto Meta restarted:", Err)
                    end

                    if AutoMeta and MyRun == MetaRunId then
                        task.wait(1)
                    end
                end
            end)
        end
    end
})

Tab1:AddToggle({
    Name = "Auto Pains + Hurts",
    Default = false,
    Save = true,
    Flag = "AutoPainsHurts",
    Callback = function(Value)
        AutoPainsHurts = Value
        PainsHurtsRunId += 1

        if not Value and PainsHurtsTween then
            pcall(function()
                PainsHurtsTween:Cancel()
            end)
            PainsHurtsTween = nil
        end

        if Value then
            local MyRun = PainsHurtsRunId

            task.spawn(function()
                while AutoPainsHurts and MyRun == PainsHurtsRunId do
                    local Success, Err = pcall(function()
                        local BossData = {
                            {
                                Name = "Pains",
                                Position = CFrame.new(
                                    5435.41064, 502.409637, 741.838013,
                                    1, 0, 0, 0, 1, 0, 0, 0, 1
                                )
                            },
                            {
                                Name = "Hurts",
                                Position = CFrame.new(
                                    2733.07642, 101.598831, 426.639465,
                                    1, 0, 0, 0, 1, 0, 0, 0, 1
                                )
                            }
                        }

                        local CurrentIndex = 1

                        local function GetAliveRoot()
                            while AutoPainsHurts and MyRun == PainsHurtsRunId do
                                local Character = Player.Character
                                local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
                                local Root = Character and Character:FindFirstChild("HumanoidRootPart")

                                if Humanoid and Root and Humanoid.Health > 0 and Root.Parent then
                                    return Root
                                end

                                task.wait(0.5)
                            end
                        end

                        local function MoveTo(Target)
                            while AutoPainsHurts and MyRun == PainsHurtsRunId do
                                local Root = GetAliveRoot()
                                if not Root then return false end

                                local Distance = (Root.Position - Target.Position).Magnitude
                                if Distance <= 3 then
                                    return true
                                end

                                local Tween = TweenService:Create(
                                    Root,
                                    TweenInfo.new(
                                        math.max(Distance / TweenSpeed, 0.05),
                                        Enum.EasingStyle.Linear
                                    ),
                                    {CFrame = Target}
                                )

                                PainsHurtsTween = Tween
                                Tween:Play()

                                while AutoPainsHurts
                                    and MyRun == PainsHurtsRunId
                                    and Root.Parent
                                    and Player.Character == Root.Parent
                                    and Tween.PlaybackState == Enum.PlaybackState.Playing do
                                    task.wait(0.1)
                                end

                                pcall(function()
                                    Tween:Cancel()
                                end)

                                if not AutoPainsHurts or MyRun ~= PainsHurtsRunId then
                                    return false
                                end

                                task.wait(0.2)
                            end

                            return false
                        end

                        while AutoPainsHurts and MyRun == PainsHurtsRunId do
                            local Data = BossData[CurrentIndex]

                            if not MoveTo(Data.Position) then
                                break
                            end

                            local BossWasAlive = false

                            while AutoPainsHurts and MyRun == PainsHurtsRunId do
                                local Boss = BossFolder:FindFirstChild(Data.Name)
                                local Humanoid = Boss and Boss:FindFirstChildOfClass("Humanoid")

                                if Boss and Humanoid then
                                    if Humanoid.Health > 0 then
                                        BossWasAlive = true
                                    elseif BossWasAlive or Humanoid.Health <= 0 then
                                        break
                                    end
                                end

                                task.wait(0.3)
                            end

                            if not AutoPainsHurts or MyRun ~= PainsHurtsRunId then
                                break
                            end

                            task.wait(2)

                            if AutoPainsHurts and MyRun == PainsHurtsRunId then
                                CurrentIndex += 1
                                if CurrentIndex > #BossData then
                                    CurrentIndex = 1
                                end
                            end
                        end
                    end)

                    if not Success then
                        warn("Auto Pains + Hurts restarted:", Err)
                    end

                    if AutoPainsHurts and MyRun == PainsHurtsRunId then
                        task.wait(1)
                    end
                end
            end)
        end
    end
})

Tab1:AddToggle({
    Name = "Auto set Zero",
    Default = false,
    Save = true,
    Flag = "AutoZero",
    Callback = function(Value)
        AutoZero = Value
        ZeroRunId += 1

        if not Value and ZeroTween then
            pcall(function()
                ZeroTween:Cancel()
            end)
            ZeroTween = nil
        end

        if Value then
            local MyRun = ZeroRunId

            task.spawn(function()
                while AutoZero and MyRun == ZeroRunId do
                    local Success, Err = pcall(function()
                        local TargetPosition = CFrame.new(
                            2204.00586, 45.5981483, -4348.96826,
                            1, 0, 0, 0, 1, 0, 0, 0, 1
                        )

                        while AutoZero and MyRun == ZeroRunId do
                            local Character = Player.Character
                            local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
                            local Root = Character and Character:FindFirstChild("HumanoidRootPart")

                            if not Humanoid or not Root or Humanoid.Health <= 0 or not Root.Parent then
                                task.wait(0.5)
                                continue
                            end

                            local Distance = (Root.Position - TargetPosition.Position).Magnitude

                            if Distance > 3 then
                                local Tween = TweenService:Create(
                                    Root,
                                    TweenInfo.new(
                                        math.max(Distance / TweenSpeed, 0.05),
                                        Enum.EasingStyle.Linear
                                    ),
                                    {CFrame = TargetPosition}
                                )

                                ZeroTween = Tween
                                Tween:Play()

                                while AutoZero
                                    and MyRun == ZeroRunId
                                    and Root.Parent
                                    and Player.Character == Root.Parent
                                    and Tween.PlaybackState == Enum.PlaybackState.Playing do
                                    task.wait(0.1)
                                end

                                pcall(function()
                                    Tween:Cancel()
                                end)
                            else
                                task.wait(0.5)
                            end
                        end
                    end)

                    if not Success then
                        warn("Auto Zero restarted:", Err)
                    end

                    if AutoZero and MyRun == ZeroRunId then
                        task.wait(1)
                    end
                end
            end)
        end
    end
})


local AutoPickup = false

Tab1:AddToggle({
    Name = "Auto pickup Support Farm full set",
    Default = false,
    Save = true,
    Callback = function(Value)
        AutoPickup = Value

        if Value then
            task.spawn(function()
                while AutoPickup do
                    local Player = game.Players.LocalPlayer
                    local Character = Player.Character
                    local Root = Character and Character:FindFirstChild("HumanoidRootPart")

                    if Root then
                        for _, v in ipairs(workspace:GetDescendants()) do
                            if not AutoPickup then
                                break
                            end

                            if v:IsA("ProximityPrompt") then
                                local Part = v.Parent

                                if Part and Part:IsA("BasePart") then
                                    if (Root.Position - Part.Position).Magnitude <= 100 then
                                        fireproximityprompt(v)
                                    end
                                end
                            end
                        end
                    end

                    task.wait(0.1)
                end
            end)
        end
    end
})

OrionLib:Init()


local Players = game:GetService("Players")
local RunService = game:GetService("RunService")


local Player = Players.LocalPlayer
local FloatEnabled = false
local FloatConnection
local BV

local function removeFloat()
    if FloatConnection then
        FloatConnection:Disconnect()
        FloatConnection = nil
    end

    if BV then
        BV:Destroy()
        BV = nil
    end
end

local function setupFloat(Character)
    removeFloat()

    local Root = Character:WaitForChild("HumanoidRootPart", 5)
    if not Root then return end

    BV = Instance.new("BodyVelocity")
    BV.Name = "ContinuousFloat"
    BV.MaxForce = Vector3.new(0, math.huge, 0)
    BV.Velocity = Vector3.zero
    BV.Parent = Root

    FloatConnection = RunService.Heartbeat:Connect(function()
        if FloatEnabled and BV and BV.Parent and Root.Parent then
            BV.Velocity = Vector3.zero
        end
    end)
end

Tab1:AddToggle({
    Name = "Anti Fall Support Tween",
    Default = false,
    Save = true,
    Callback = function(Value)
        FloatEnabled = Value

        if Value then
            local Character = Player.Character
            if Character then
                setupFloat(Character)
            end
        else
            removeFloat()
        end
    end
})

Player.CharacterAdded:Connect(function(Character)
    task.wait(0.5)

    if FloatEnabled then
        setupFloat(Character)
    end
end)

OrionLib:Init()


local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")

local LP = Players.LocalPlayer




-- GUI chứa nút Skill
local Gui = Instance.new("ScreenGui")
Gui.Name = "Skill126Gui"
Gui.ResetOnSpawn = false
Gui.Enabled = false
Gui.Parent = LP:WaitForChild("PlayerGui")

local SkillButton = Instance.new("TextButton")
SkillButton.Name = "Skill126Button"
SkillButton.Size = UDim2.new(0, 150, 0, 50)
SkillButton.Position = UDim2.new(0.5, -75, 0.8, 0)
SkillButton.BackgroundTransparency = 0.1
SkillButton.Text = "Time stop"
SkillButton.TextSize = 18
SkillButton.TextColor3 = Color3.new(1, 1, 1)
SkillButton.Parent = Gui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 8)
Corner.Parent = SkillButton

-- Bấm nút Skill
SkillButton.MouseButton1Click:Connect(function()
	local args = {
		{
			Camera = CFrame.new(
				74.2727279663086, 251.0009002685547, -28.747745513916016,
				-0.9511321783065796, -0.044049736112356186, 0.3056260347366333,
				0, 0.9897724390029907, 0.14265543222427368,
				-0.308784157037735, 0.13568417727947235, -0.9414043426513672
			),

			SkillId = "126",
			Began = true,

			CFrame = CFrame.new(
				70.45240020751953, 247.81771850585938, -16.98019027709961,
				1, 0, 0,
				0, 1, 0,
				0, 0, 1
			),

			["Typ\208\181"] = 1,

			Aim = vector.create(
				70.45240020751953,
				247.81771850585938,
				-66.98019409179688
			)
		}
	}

	RS:WaitForChild("Remotes")
		:WaitForChild("SkillRemote")
		:FireServer(unpack(args))
end)

-- Toggle ON/OFF
Tab1:AddToggle({
	Name = "Time stop wis",
	Default = false,

	Callback = function(Value)
		Gui.Enabled = Value
	end
})

OrionLib:Init()
local AutoSkill = false

Tab:AddToggle({
    Name = "Auto M1",
    Default = false,
    Save = true,
    Callback = function(Value)
        AutoSkill = Value

        if Value then
            task.spawn(function()
                while AutoSkill do
                    local args = {
                        [1] = {
                            ["Camera"] = CFrame.new(
                                1436.56982421875,
                                610.5719604492188,
                                -2926.40576171875,
                                0.4276675879955292,
                                0.8082790374755859,
                                -0.404704213142395,
                                0,
                                0.44771331548690796,
                                0.8941771984100342,
                                0.9039360880851746,
                                -0.38241061568260193,
                                0.19147247076034546
                            ),

                            ["SkillId"] = "1",

                            ["Began"] = true,

                            ["CFrame"] = CFrame.new(
                                1441.628662109375,
                                597.61474609375,
                                -2928.799072265625,
                                0.4534393846988678,
                                -9.274389611846345e-08,
                                -0.891287088394165,
                                2.6512436690495633e-08,
                                1,
                                -9.056802241502737e-08,
                                0.891287088394165,
                                1.7436915911162032e-08,
                                0.4534393846988678
                            ),

                            ["Typ\208\181"] = 1,

                            ["Aim"] = Vector3.new(
                                1486.1929931640625,
                                597.61474609375,
                                -2951.470947265625
                            )
                        }
                    }

                    game:GetService("ReplicatedStorage")
                        :WaitForChild("Remotes")
                        :WaitForChild("SkillRemote")
                        :FireServer(unpack(args))

                    task.wait(0.151)
                end
            end)
        end
    end
})

OrionLib:Init()
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Player = Players.LocalPlayer
local WorldMobs = workspace:WaitForChild("World Mobs")
local SkillRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("SkillRemote")

local AuraEnabled = false

local function GetRandomMob()
    local Character = Player.Character
    local Root = Character and Character:FindFirstChild("HumanoidRootPart")

    if not Root then
        return nil
    end

    local Mobs = {}

    for _, Mob in ipairs(WorldMobs:GetDescendants()) do
        if Mob:IsA("Model") then
            local Humanoid = Mob:FindFirstChildOfClass("Humanoid")
            local MobRoot = Mob:FindFirstChild("HumanoidRootPart")
                or Mob.PrimaryPart
                or Mob:FindFirstChildWhichIsA("BasePart")

            if Humanoid and MobRoot and Humanoid.Health > 0 then
                local Distance = (Root.Position - MobRoot.Position).Magnitude

                if Distance <= 400 then
                    table.insert(Mobs, Mob)
                end
            end
        end
    end

    if #Mobs > 0 then
        return Mobs[math.random(1, #Mobs)]
    end

    return nil
end

Tab:AddToggle({
    Name = "Aura Kill Energy Blast V2",
    Default = false,
    Callback = function(Value)
        AuraEnabled = Value

        if AuraEnabled then
            task.spawn(function()
                while AuraEnabled do
                    task.wait(0.16)

                    local Character = Player.Character
                    local Root = Character and Character:FindFirstChild("HumanoidRootPart")

                    if Root then
                        local RandomMob = GetRandomMob()

                        if RandomMob then
                            local MobRoot = RandomMob:FindFirstChild("HumanoidRootPart")
                                or RandomMob.PrimaryPart
                                or RandomMob:FindFirstChildWhichIsA("BasePart")

                            if MobRoot then
                                local TargetPosition = MobRoot.Position

                                local SkillCFrame = CFrame.lookAt(
                                    Root.Position,
                                    Vector3.new(
                                        TargetPosition.X,
                                        Root.Position.Y,
                                        TargetPosition.Z
                                    )
                                )

                                local args = {
                                    [1] = {
                                        ["Camera"] = CFrame.lookAt(
                                            workspace.CurrentCamera.CFrame.Position,
                                            TargetPosition
                                        ),
                                        ["SkillId"] = "101",
                                        ["Began"] = true,
                                        ["CFrame"] = SkillCFrame,
                                        ["Typ\208\181"] = 1,
                                        ["Aim"] = TargetPosition
                                    }
                                }

                                SkillRemote:FireServer(unpack(args))
                            end
                        end
                    end
                end
            end)
        end
    end
})
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Player = Players.LocalPlayer

local WorldMobs = workspace:WaitForChild("World Mobs")

local LockedOnChanged = ReplicatedStorage
    :WaitForChild("Packages")
    :WaitForChild("_Index")
    :WaitForChild("sleitnick_knit@1.4.7")
    :WaitForChild("knit")
    :WaitForChild("Services")
    :WaitForChild("SkillManager")
    :WaitForChild("RE")
    :WaitForChild("LockedOnChanged")

local AutoLockRandomMob = false

local function GetRandomMob()
    local Character = Player.Character
    local Root = Character and Character:FindFirstChild("HumanoidRootPart")

    if not Root then
        return nil
    end

    local ValidMobs = {}

    for _, Mob in ipairs(WorldMobs:GetDescendants()) do
        if Mob:IsA("Model") then
            local Humanoid = Mob:FindFirstChildOfClass("Humanoid")

            local MobRoot = Mob:FindFirstChild("HumanoidRootPart")
                or Mob.PrimaryPart
                or Mob:FindFirstChildWhichIsA("BasePart")

            if Humanoid and MobRoot and Humanoid.Health > 0 then
                local Distance = (Root.Position - MobRoot.Position).Magnitude

                if Distance <= 400 then
                    table.insert(ValidMobs, Mob)
                end
            end
        end
    end

    if #ValidMobs > 0 then
        return ValidMobs[math.random(1, #ValidMobs)]
    end

    return nil
end

Tab:AddToggle({
    Name = "Auto Lock Random Mob",
    Default = false,
    Callback = function(Value)
        AutoLockRandomMob = Value

        if Value then
            task.spawn(function()
                while AutoLockRandomMob do
                    local RandomMob = GetRandomMob()

                    if RandomMob then
                        LockedOnChanged:FireServer(RandomMob)
                    end

                    task.wait(0.4)
                end
            end)
        end
    end
})
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer

local WorldMobs = workspace:WaitForChild("World Mobs")
local EventMobs = WorldMobs:WaitForChild("Event Mobs")

local SkillRemote = ReplicatedStorage
    :WaitForChild("Remotes")
    :WaitForChild("SkillRemote")

local LockedOnChanged = ReplicatedStorage
    :WaitForChild("Packages")
    :WaitForChild("_Index")
    :WaitForChild("sleitnick_knit@1.4.7")
    :WaitForChild("knit")
    :WaitForChild("Services")
    :WaitForChild("SkillManager")
    :WaitForChild("RE")
    :WaitForChild("LockedOnChanged")

local AutoZaja = false
local CurrentTween = nil

local function GetZaja()
    local Zaja = EventMobs:FindFirstChild("Zaja")

    if not Zaja then
        return nil
    end

    local Humanoid = Zaja:FindFirstChildOfClass("Humanoid")

    local Root = Zaja:FindFirstChild("HumanoidRootPart")
        or Zaja.PrimaryPart
        or Zaja:FindFirstChildWhichIsA("BasePart")

    if not Humanoid or not Root or Humanoid.Health <= 0 then
        return nil
    end

    return Zaja, Humanoid, Root
end

local function GetDistancePosition(PlayerRoot, ZajaRoot)
    local Direction = PlayerRoot.Position - ZajaRoot.Position

    if Direction.Magnitude <= 0.1 then
        Direction = Vector3.new(0, 0, 1)
    else
        Direction = Direction.Unit
    end

    local Position = ZajaRoot.Position + (Direction * 500)

    return CFrame.lookAt(
        Position,
        Vector3.new(
            ZajaRoot.Position.X,
            Position.Y,
            ZajaRoot.Position.Z
        )
    )
end

local function TweenToZaja(PlayerRoot, ZajaRoot)
    if CurrentTween then
        CurrentTween:Cancel()
        CurrentTween = nil
    end

    local TargetCFrame = GetDistancePosition(PlayerRoot, ZajaRoot)

    local Distance = (PlayerRoot.Position - TargetCFrame.Position).Magnitude
    local Time = Distance / 220

    CurrentTween = TweenService:Create(
        PlayerRoot,
        TweenInfo.new(
            math.max(Time, 0.05),
            Enum.EasingStyle.Linear
        ),
        {
            CFrame = TargetCFrame
        }
    )

    CurrentTween:Play()
end

Tab1:AddToggle({
    Name = "Auto kill Zaja",
    Default = false,
    Callback = function(Value)
        AutoZaja = Value

        if not Value then
            if CurrentTween then
                CurrentTween:Cancel()
                CurrentTween = nil
            end

            return
        end

        -- Luồng di chuyển
        task.spawn(function()
            while AutoZaja do
                local Character = Player.Character
                local PlayerRoot = Character
                    and Character:FindFirstChild("HumanoidRootPart")

                local Zaja, Humanoid, ZajaRoot = GetZaja()

                if PlayerRoot and Zaja and Humanoid.Health > 0 then
                    local Distance = (
                        PlayerRoot.Position - ZajaRoot.Position
                    ).Magnitude

                    -- Chỉ tween lại khi không giữ đúng khoảng cách
                    if math.abs(Distance - 500) > 25 then
                        TweenToZaja(PlayerRoot, ZajaRoot)
                    end
                else
                    if CurrentTween then
                        CurrentTween:Cancel()
                        CurrentTween = nil
                    end
                end

                task.wait(0.3)
            end
        end)

        -- Luồng LockOn
        task.spawn(function()
            while AutoZaja do
                local Zaja = GetZaja()

                if Zaja then
                    LockedOnChanged:FireServer(Zaja)
                end

                task.wait(0.2)
            end
        end)

        -- Luồng bắn Skill 101
        task.spawn(function()
            while AutoZaja do
                local Character = Player.Character
                local PlayerRoot = Character
                    and Character:FindFirstChild("HumanoidRootPart")

                local Zaja, Humanoid, ZajaRoot = GetZaja()

                if PlayerRoot and Zaja and ZajaRoot then
                    local TargetPosition = ZajaRoot.Position

                    local args = {
                        [1] = {
                            ["Camera"] = CFrame.lookAt(
                                workspace.CurrentCamera.CFrame.Position,
                                TargetPosition
                            ),

                            ["SkillId"] = "101",
                            ["Began"] = true,

                            ["CFrame"] = CFrame.lookAt(
                                PlayerRoot.Position,
                                Vector3.new(
                                    TargetPosition.X,
                                    PlayerRoot.Position.Y,
                                    TargetPosition.Z
                                )
                            ),

                            ["Typ\208\181"] = 1,

                            ["Aim"] = TargetPosition
                        }
                    }

                    SkillRemote:FireServer(unpack(args))
                end

                task.wait(0.18)
            end
        end)
    end
})

-- =========================================================
-- AUTO DUNGEON - PURE TWEEN / KHÔNG TÁC ĐỘNG BOSS
-- =========================================================
local DungeonPlayers = game:GetService("Players")
local DungeonReplicatedStorage = game:GetService("ReplicatedStorage")
local DungeonTweenService = game:GetService("TweenService")

local DungeonPlayer = DungeonPlayers.LocalPlayer
local DungeonSkillRemote = DungeonReplicatedStorage
    :WaitForChild("Remotes")
    :WaitForChild("SkillRemote")

local AutoDungeonPureTween = false
local DungeonTween = nil
local DungeonRunId = 0

local function GetDungeonPlayerRoot()
    local Character = DungeonPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local Root = Character and Character:FindFirstChild("HumanoidRootPart")

    if Character and Humanoid and Root and Humanoid.Health > 0 and Root.Parent then
        return Root
    end

    return nil
end

-- Chỉ đọc vị trí boss, tuyệt đối không Anchor / Velocity / CFrame / di chuyển boss.
local function GetDungeonBoss()
    local WorldMobs = workspace:FindFirstChild("World Mobs")
    if not WorldMobs then
        return nil, nil
    end

    local Folders = {
        WorldMobs:FindFirstChild("Boss Mobs"),
        WorldMobs:FindFirstChild("Event Mobs")
    }

    for _, Folder in ipairs(Folders) do
        if Folder then
            for _, Boss in ipairs(Folder:GetChildren()) do
                if Boss:IsA("Model") then
                    local Humanoid = Boss:FindFirstChildOfClass("Humanoid")
                    local Root = Boss:FindFirstChild("HumanoidRootPart")
                        or Boss.PrimaryPart
                        or Boss:FindFirstChildWhichIsA("BasePart")

                    if Humanoid and Root and Humanoid.Health > 0 then
                        return Boss, Root
                    end
                end
            end
        end
    end

    return nil, nil
end

local function IsSkill107Active()
    local Characters = workspace:FindFirstChild("Characters")
    local MyCharacterData = Characters and Characters:FindFirstChild(DungeonPlayer.Name)
    local Status = MyCharacterData and MyCharacterData:FindFirstChild("Status")
    local SkillAction = Status and Status:FindFirstChild("SkillAction")
    local Skill107 = SkillAction and SkillAction:FindFirstChild("107")

    if not Skill107 then
        return false
    end

    if Skill107:IsA("BoolValue") then
        return Skill107.Value == true
    end

    if Skill107:IsA("NumberValue") or Skill107:IsA("IntValue") then
        return Skill107.Value ~= 0
    end

    if Skill107:IsA("StringValue") then
        return Skill107.Value ~= ""
    end

    return true
end

local function FireSkill107()
    local args = {
        [1] = {
            ["Camera"] = CFrame.new(
                -423.306640625, 1356.8272705078125, -240.47903442382812,
                -0.9999999403953552, 0, 0,
                0, 0.9485761523246765, 0.31654876470565796,
                0, 0.31654873490333557, -0.9485762119293213
            ),
            ["SkillId"] = "107",
            ["Began"] = true,
            ["CFrame"] = CFrame.new(
                -423.306640625, 1351.370361328125, -228.621826171875,
                -1, 0, 0,
                0, 1, 0,
                0, 0, -1
            ),
            ["Typ\208\181"] = 1,
            ["Aim"] = Vector3.new(
                -423.306640625,
                1351.370361328125,
                -178.621826171875
            )
        }
    }

    DungeonSkillRemote:FireServer(unpack(args))
end

local function PureTweenAboveBoss(PlayerRoot, BossRoot, RunId)
    if DungeonTween then
        pcall(function()
            DungeonTween:Cancel()
        end)
        DungeonTween = nil
    end

    if not AutoDungeonPureTween or RunId ~= DungeonRunId then
        return false
    end

    -- Mục tiêu được tạo từ vị trí boss nhưng tween chỉ PlayerRoot.
    local TargetCFrame = BossRoot.CFrame * CFrame.new(0, 5.5, 0)
    local Distance = (PlayerRoot.Position - TargetCFrame.Position).Magnitude

    if Distance <= 2.5 then
        return true
    end

    local TweenTime = math.max(Distance / 220, 0.05)

    DungeonTween = DungeonTweenService:Create(
        PlayerRoot,
        TweenInfo.new(
            TweenTime,
            Enum.EasingStyle.Linear,
            Enum.EasingDirection.Out
        ),
        {
            CFrame = TargetCFrame
        }
    )

    DungeonTween:Play()

    while AutoDungeonPureTween
        and RunId == DungeonRunId
        and PlayerRoot.Parent
        and DungeonPlayer.Character == PlayerRoot.Parent
        and BossRoot.Parent
        and DungeonTween
        and DungeonTween.PlaybackState == Enum.PlaybackState.Playing do

        -- Nếu boss bị di chuyển/despawn thì dừng tween cũ,
        -- không chỉnh sửa boss, chỉ chuẩn bị tween lại PlayerRoot.
        if (BossRoot.Position - TargetCFrame.Position + Vector3.new(0, 5.5, 0)).Magnitude > 20 then
            break
        end

        task.wait(0.08)
    end

    if DungeonTween then
        pcall(function()
            DungeonTween:Cancel()
        end)
        DungeonTween = nil
    end

    return AutoDungeonPureTween and RunId == DungeonRunId
end

Tab2:AddToggle({
    Name = "Auto Dungeon Pure Tween + Skill 107",
    Default = false,
    Save = true,
    Flag = "AutoDungeonPureTween107",
    Callback = function(Value)
        AutoDungeonPureTween = Value
        DungeonRunId += 1

        if not Value then
            if DungeonTween then
                pcall(function()
                    DungeonTween:Cancel()
                end)
                DungeonTween = nil
            end
            return
        end

        local MyRun = DungeonRunId

        task.spawn(function()
            while AutoDungeonPureTween and MyRun == DungeonRunId do
                local PlayerRoot = GetDungeonPlayerRoot()
                local Boss, BossRoot = GetDungeonBoss()

                if PlayerRoot and Boss and BossRoot then
                    -- Chỉ dùng Skill 107 khi Status.SkillAction["107"] chưa active.
                    if not IsSkill107Active() then
                        FireSkill107()
                        task.wait(0.6)
                    end

                    if AutoDungeonPureTween
                        and MyRun == DungeonRunId
                        and Boss.Parent
                        and BossRoot.Parent then

                        -- Sau 0.6 giây mới tween PlayerRoot lên đầu boss.
                        PureTweenAboveBoss(PlayerRoot, BossRoot, MyRun)
                    end
                else
                    if DungeonTween then
                        pcall(function()
                            DungeonTween:Cancel()
                        end)
                        DungeonTween = nil
                    end

                    task.wait(0.25)
                end

                task.wait(0.15)
            end
        end)
    end
})

