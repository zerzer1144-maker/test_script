-- [[ AUTO DUNGEON V40 - ALL BUGS FIXED ]] --
getgenv().AutoDungeonID = game:GetService("HttpService"):GenerateGUID(false)
local ThisScriptID = getgenv().AutoDungeonID

-- Services
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

-- Cleanup
pcall(function() CoreGui:FindFirstChild("DungeonUI_V40"):Destroy() end)

-- Settings
local Settings = {
    Loop = false, Attack = false, Walk = false, MiniGame = true, AutoClick = true, AntiAFK = true,
    Range = 150, KeepDist = 15, Delay = 0.03, Prediction = 0.12,
    BrewMultiplier = 4.0, -- ตัวคูณ Brew Minigame
    ClickDelay = 0.05,
    CurrentState = "LOBBY",
}

-- Cache
local Cache = { Target = nil, TargetRoot = nil, LastTargetScan = 0, LastAttack = 0 }

-- Remote
local RemoteEvent = nil
pcall(function()
    RemoteEvent = ReplicatedStorage.Modules.Utility.Network.Events.RemoteEvent
end)

-- ==========================================
-- ANTI AFK
-- ==========================================
local VirtualUser = game:GetService("VirtualUser")
LocalPlayer.Idled:Connect(function()
    if Settings.AntiAFK then
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end
end)

-- ==========================================
-- CORE FUNCTIONS
-- ==========================================
local function CheckScript() return getgenv().AutoDungeonID == ThisScriptID end

local function IsAlive()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChild("Humanoid")
    return hum and hum.Health > 0
end

local function GetMyRoot()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

-- ==========================================
-- DEATH DETECTION (SIMPLE & RELIABLE)
-- ==========================================
local function IsDeathScreenShowing()
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
    if not PlayerGui then return false end
    local gameGui = PlayerGui:FindFirstChild("Game")
    if not gameGui then return false end
    local deathScreen = gameGui:FindFirstChild("DeathScreen")
    if not deathScreen then return false end
    
    -- เช็คเฉพาะ Visible property เท่านั้น
    return deathScreen.Visible == true
end

-- ออกจากเกม
local function LeaveDeathGame()
    if not RemoteEvent then return false end
    local success = pcall(function()
        RemoteEvent:FireServer("LeaveDeathGame", nil, tick())
    end)
    return success
end

-- ==========================================
-- TARGET SYSTEM
-- ==========================================
local function GetTarget()
    local myRoot = GetMyRoot()
    if not myRoot then return nil, nil end
    local myPos = myRoot.Position
    local now = tick()
    
    -- Sticky target
    if Cache.Target and Cache.Target.Parent then
        local hum = Cache.Target:FindFirstChild("Humanoid")
        if hum and hum.Health > 0 then
            local tRoot = Cache.Target:FindFirstChild("HumanoidRootPart") or Cache.Target:FindFirstChild("Torso")
            if tRoot and (myPos - tRoot.Position).Magnitude <= Settings.Range * 1.3 then
                Cache.TargetRoot = tRoot
                return Cache.Target, tRoot
            end
        end
    end
    
    -- Throttle
    if now - Cache.LastTargetScan < 0.1 then return Cache.Target, Cache.TargetRoot end
    Cache.LastTargetScan = now
    Cache.Target, Cache.TargetRoot = nil, nil
    
    local closest, closestRoot, minDist = nil, nil, Settings.Range
    local world = Workspace:FindFirstChild("World")
    if not world then return nil, nil end
    
    for _, folderName in pairs({"Enemies", "RenderedEnemies"}) do
        local folder = world:FindFirstChild(folderName)
        if folder then
            for _, v in pairs(folder:GetChildren()) do
                if v:IsA("Model") then
                    local hum = v:FindFirstChild("Humanoid")
                    local root = v:FindFirstChild("HumanoidRootPart") or v:FindFirstChild("Torso")
                    if hum and root and hum.Health > 0 then
                        local dist = (myPos - root.Position).Magnitude
                        if dist < minDist then
                            minDist, closest, closestRoot = dist, v, root
                        end
                    end
                end
            end
        end
    end
    
    Cache.Target, Cache.TargetRoot = closest, closestRoot
    return closest, closestRoot
end

local function GetPredictedPos(root)
    return root and (root.Position + root.Velocity * Settings.Prediction) or nil
end

-- Auto Click วงกลมสีเขียว (เลื่อนเมาส์ผู้เล่นไปคลิก)
local LastClick = 0
local Mouse = LocalPlayer:GetMouse()

local function AutoClickCircle()
    if not Settings.AutoClick or not Settings.MiniGame then return end
    if tick() - LastClick < Settings.ClickDelay then return end
    
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
    if not PlayerGui then return end
    
    -- Path: PlayerGui.PotionMinigame.Frame.Bar.Circle
    local potionMini = PlayerGui:FindFirstChild("PotionMinigame")
    if not potionMini then return end
    
    local frame = potionMini:FindFirstChild("Frame")
    if not frame then return end
    
    local bar = frame:FindFirstChild("Bar")
    if not bar then return end
    
    local circle = bar:FindFirstChild("Circle")
    if not circle then return end
    
    -- เลื่อนเมาส์ผู้เล่นไปคลิกวงกลม
    LastClick = tick()
    local pos = circle.AbsolutePosition
    local size = circle.AbsoluteSize
    local centerX = pos.X + size.X / 2
    local centerY = pos.Y + size.Y / 2
    
    -- เลื่อนเมาส์
    Mouse.Move = Vector2.new(centerX, centerY)
    task.wait(0.01)
    
    -- คลิก
    local VIM = game:GetService("VirtualInputManager")
    VIM:SendMouseButtonEvent(centerX, centerY, 0, true, game, 1)
    task.wait(0.01)
    VIM:SendMouseButtonEvent(centerX, centerY, 0, false, game, 1)
end

-- ==========================================
-- UI SETUP
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DungeonUI_V40"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
MainFrame.Position = UDim2.new(0.5, -190, 0.5, -280)
MainFrame.Size = UDim2.new(0, 380, 0, 600)
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

local Header = Instance.new("Frame")
Header.Parent = MainFrame
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Color3.fromRGB(0, 180, 100)
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel")
Title.Parent = Header
Title.Text = "DUNGEON V49 ✓"
Title.Size = UDim2.new(1, -50, 1, 0)
Title.BackgroundTransparency = 1
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 15

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = Header
CloseBtn.Text = "X"
CloseBtn.Size = UDim2.new(0, 50, 1, 0)
CloseBtn.Position = UDim2.new(1, -50, 0, 0)
CloseBtn.BackgroundTransparency = 1
CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 20
CloseBtn.MouseButton1Click:Connect(function() 
    ScreenGui:Destroy()
    getgenv().AutoDungeonID = "STOP" 
end)

local StatusFrame = Instance.new("Frame")
StatusFrame.Parent = MainFrame
StatusFrame.Position = UDim2.new(0, 15, 1, -70)
StatusFrame.Size = UDim2.new(1, -30, 0, 55)
StatusFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
Instance.new("UICorner", StatusFrame).CornerRadius = UDim.new(0, 8)

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Parent = StatusFrame
StatusLabel.Text = "Idle"
StatusLabel.Position = UDim2.new(0, 10, 0, 5)
StatusLabel.Size = UDim2.new(1, -20, 0, 22)
StatusLabel.BackgroundTransparency = 1
StatusLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
StatusLabel.Font = Enum.Font.GothamBold
StatusLabel.TextSize = 13
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left

local TargetLabel = Instance.new("TextLabel")
TargetLabel.Parent = StatusFrame
TargetLabel.Text = "Target: -"
TargetLabel.Position = UDim2.new(0, 10, 0, 28)
TargetLabel.Size = UDim2.new(1, -20, 0, 22)
TargetLabel.BackgroundTransparency = 1
TargetLabel.TextColor3 = Color3.fromRGB(100, 255, 150)
TargetLabel.Font = Enum.Font.GothamBold
TargetLabel.TextSize = 12
TargetLabel.TextXAlignment = Enum.TextXAlignment.Left

local Container = Instance.new("ScrollingFrame")
Container.Parent = MainFrame
Container.Position = UDim2.new(0, 15, 0, 65)
Container.Size = UDim2.new(1, -30, 1, -150)
Container.BackgroundTransparency = 1
Container.ScrollBarThickness = 4
Container.CanvasSize = UDim2.new(0, 0, 0, 520)
Instance.new("UIListLayout", Container).Padding = UDim.new(0, 6)

local function SetStatus(t) StatusLabel.Text = t end
local function SetTarget(n, d) TargetLabel.Text = n and string.format("Target: %s (%.0fm)", n, d or 0) or "Target: -" end

-- ==========================================
-- UI COMPONENTS
-- ==========================================
local function CreateBtn(text, flag)
    local B = Instance.new("TextButton")
    B.Parent = Container
    B.Size = UDim2.new(1, 0, 0, 42)
    B.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    B.Text = text .. " [OFF]"
    B.TextColor3 = Color3.fromRGB(180, 180, 180)
    B.Font = Enum.Font.GothamBold
    B.TextSize = 13
    Instance.new("UICorner", B).CornerRadius = UDim.new(0, 6)
    B.MouseButton1Click:Connect(function()
        Settings[flag] = not Settings[flag]
        B.Text = text .. (Settings[flag] and " [ON]" or " [OFF]")
        B.BackgroundColor3 = Settings[flag] and Color3.fromRGB(0, 140, 80) or Color3.fromRGB(35, 35, 45)
        if flag == "Loop" and Settings.Loop then Settings.CurrentState = "LOBBY" end
    end)
end

local function CreateSlider(text, var, step, min, max)
    local F = Instance.new("Frame")
    F.Parent = Container
    F.Size = UDim2.new(1, 0, 0, 45)
    F.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
    Instance.new("UICorner", F).CornerRadius = UDim.new(0, 6)
    
    local L = Instance.new("TextLabel")
    L.Parent = F
    L.Text = text .. ": " .. Settings[var]
    L.Size = UDim2.new(0.55, 0, 1, 0)
    L.Position = UDim2.new(0, 12, 0, 0)
    L.BackgroundTransparency = 1
    L.TextColor3 = Color3.new(1,1,1)
    L.Font = Enum.Font.GothamBold
    L.TextSize = 12
    L.TextXAlignment = Enum.TextXAlignment.Left
    
    local function Upd(v)
        Settings[var] = math.clamp(math.floor((Settings[var] + v) * 1000) / 1000, min, max)
        L.Text = text .. ": " .. Settings[var]
    end
    
    local M = Instance.new("TextButton")
    M.Parent = F; M.Text = "-"; M.Size = UDim2.new(0, 40, 0, 35)
    M.Position = UDim2.new(1, -90, 0.5, -17)
    M.BackgroundColor3 = Color3.fromRGB(70, 35, 35)
    M.TextColor3 = Color3.new(1,1,1); M.Font = Enum.Font.GothamBold; M.TextSize = 18
    Instance.new("UICorner", M).CornerRadius = UDim.new(0, 6)
    M.MouseButton1Click:Connect(function() Upd(-step) end)
    
    local P = Instance.new("TextButton")
    P.Parent = F; P.Text = "+"; P.Size = UDim2.new(0, 40, 0, 35)
    P.Position = UDim2.new(1, -45, 0.5, -17)
    P.BackgroundColor3 = Color3.fromRGB(35, 70, 35)
    P.TextColor3 = Color3.new(1,1,1); P.Font = Enum.Font.GothamBold; P.TextSize = 18
    Instance.new("UICorner", P).CornerRadius = UDim.new(0, 6)
    P.MouseButton1Click:Connect(function() Upd(step) end)
end

CreateBtn("Auto Loop", "Loop")
CreateBtn("Attack", "Attack")
CreateBtn("Walk", "Walk")
CreateBtn("Mini-Game", "MiniGame")
CreateBtn("Auto Click", "AutoClick")
CreateBtn("Anti AFK", "AntiAFK")
CreateSlider("Brew Multi", "BrewMultiplier", 0.1, 0.1, 100.0)
CreateSlider("Click Delay", "ClickDelay", 0.01, 0.01, 0.5)
CreateSlider("Range", "Range", 15, 10, 500)
CreateSlider("Keep Dist", "KeepDist", 2, 0, 50)
CreateSlider("Delay", "Delay", 0.01, 0.01, 0.5)
CreateSlider("Prediction", "Prediction", 0.02, 0, 0.3)

-- ==========================================
-- STATE MACHINE (FIXED)
-- ==========================================
task.spawn(function()
    while CheckScript() do
        if Settings.Loop then
            if Settings.CurrentState == "LOBBY" then
                SetStatus("[LOBBY] Starting...")
                if RemoteEvent then
                    pcall(function()
                        RemoteEvent:FireServer("TeleportToPortals", {}, tick())
                        task.wait(0.2)
                        RemoteEvent:FireServer("ChangeDifficulty", {"Hard"}, tick())
                        task.wait(0.2)
                        RemoteEvent:FireServer("StartGame", nil, tick())
                    end)
                end
                task.wait(1.5)
                Settings.CurrentState = "STARTING"
                
            elseif Settings.CurrentState == "STARTING" then
                SetStatus("[STARTING] Waiting...")
                if IsAlive() then
                    Settings.CurrentState = "FIGHTING"
                    Cache.Target = nil
                end
                
            elseif Settings.CurrentState == "FIGHTING" then
                SetStatus("[FIGHTING]")
                -- เช็คตายเฉพาะเมื่อ DeathScreen.Visible = true
                if IsDeathScreenShowing() then
                    Settings.CurrentState = "LEAVING"
                end
                
            elseif Settings.CurrentState == "LEAVING" then
                SetStatus("[LEAVING] Exiting...")
                -- Fire remote หลายครั้งจนกว่าจะออก
                for i = 1, 5 do
                    LeaveDeathGame()
                    task.wait(0.3)
                    if not IsDeathScreenShowing() then
                        break
                    end
                end
                task.wait(0.5)
                -- กลับ lobby
                if not IsDeathScreenShowing() then
                    Settings.CurrentState = "LOBBY"
                end
            end
        else
            SetStatus("Idle")
        end
        task.wait(0.2)
    end
end)

-- ==========================================
-- COMBAT LOOP (FIXED - ไม่ขึ้นกับ Loop mode)
-- ==========================================
RunService.Heartbeat:Connect(function()
    if not CheckScript() then return end
    AutoClickCircle() -- Auto click วงกลมสีเขียว
    
    -- ถ้าตายหรือ DeathScreen โชว์ = หยุด
    if not IsAlive() or IsDeathScreenShowing() then
        SetTarget(nil)
        return
    end
    
    -- ถ้าเปิด Loop แต่ไม่ใช่ FIGHTING = หยุด
    if Settings.Loop and Settings.CurrentState ~= "FIGHTING" then
        SetTarget(nil)
        return
    end
    
    -- หาเป้า
    local target, tRoot = GetTarget()
    local myRoot = GetMyRoot()
    local myHum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
    
    if not target or not tRoot or not myRoot or not myHum then
        SetTarget(nil)
        return
    end
    
    local dist = (myRoot.Position - tRoot.Position).Magnitude
    SetTarget(target.Name, dist)
    
    -- WALK
    if Settings.Walk then
        local d = Settings.KeepDist
        if dist > d + 5 then
            myHum:MoveTo(tRoot.Position)
        elseif dist < d - 5 then
            myHum:MoveTo(tRoot.Position + (myRoot.Position - tRoot.Position).Unit * d)
        end
    end
    
    -- ATTACK
    if Settings.Attack then
        local now = tick()
        if now - Cache.LastAttack >= Settings.Delay then
            Cache.LastAttack = now
            local aim = CFrame.lookAt(myRoot.Position, GetPredictedPos(tRoot) or tRoot.Position)
            if RemoteEvent then
                pcall(function() RemoteEvent:FireServer("UseMove", {aim}, tick()) end)
            end
        end
    end
end)

print("✓ Dungeon V49 Loaded - Mouse Move Click")
