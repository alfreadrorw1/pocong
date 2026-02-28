--[[ 
    POCONG HUB V12 - SURVIVAL EDITION
    - Anti Void: Otomatis kembali ke atas jika jatuh.
    - God Mode: Hantu tidak bisa menyentuh/membunuhmu.
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")
local Lighting = game:GetService("Lighting")

local Player = Players.LocalPlayer
local FileName = "PocongHub_V12_Data.json"

-- DATABASE
local MyData = { CurrentStage = "Stage1", Stages = { Stage1 = {}, Stage2 = {}, Stage3 = {}, Coin = {} } }
local function Save() if writefile then pcall(function() writefile(FileName, HttpService:JSONEncode(MyData)) end) end end
pcall(function() if isfile(FileName) then MyData = HttpService:JSONDecode(readfile(FileName)) end end)

local DefaultClock, DefaultBright = Lighting.ClockTime, Lighting.Brightness
local PurpleMain = Color3.fromRGB(130, 80, 255)
local PurpleDark = Color3.fromRGB(25, 20, 35)
local White = Color3.fromRGB(255, 255, 255)
local ActiveGreen = Color3.fromRGB(0, 200, 100)

-- GUI ROOT
if Player.PlayerGui:FindFirstChild("PocongHub") then Player.PlayerGui.PocongHub:Destroy() end
local SG = Instance.new("ScreenGui", Player.PlayerGui)
SG.Name = "PocongHub"

local Logo = Instance.new("TextButton", SG)
Logo.Size = UDim2.new(0, 45, 0, 45)
Logo.Position = UDim2.new(0, 15, 0.5, -22)
Logo.BackgroundColor3 = PurpleMain
Logo.Text = "🔮"
Logo.TextColor3 = White
Logo.TextSize = 22
Instance.new("UICorner", Logo).CornerRadius = UDim.new(1,0)
Instance.new("UIStroke", Logo).Color = White

local Main = Instance.new("Frame", SG)
Main.Size = UDim2.new(0, 400, 0, 200)
Main.Position = UDim2.new(0.5, -200, 0.5, -100)
Main.BackgroundColor3 = PurpleDark
Main.Visible = false
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)
Instance.new("UIStroke", Main).Color = White

-- SIDEBAR & TABS
local LeftSide = Instance.new("Frame", Main)
LeftSide.Size = UDim2.new(0.45, 0, 1, -10)
LeftSide.Position = UDim2.new(0, 8, 0, 10)
LeftSide.BackgroundTransparency = 1

local TabF = Instance.new("Frame", LeftSide)
TabF.Size = UDim2.new(1, 0, 0, 25)

local Tabs = {}
local function MakeTab(n, x, st)
    local b = Instance.new("TextButton", TabF)
    b.Size = UDim2.new(0.23, 0, 1, 0)
    b.Position = UDim2.new(x, 0, 0, 0)
    b.Text = n b.TextSize = 9 b.TextColor3 = White b.Font = Enum.Font.GothamBold
    Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(function() MyData.CurrentStage = st _G.Refresh() end)
    Tabs[st] = b
end
MakeTab("ST 1", 0, "Stage1") MakeTab("ST 2", 0.25, "Stage2") MakeTab("ST 3", 0.50, "Stage3") MakeTab("COIN", 0.75, "Coin")

local Scroll = Instance.new("ScrollingFrame", LeftSide)
Scroll.Size = UDim2.new(1, 0, 1, -75)
Scroll.Position = UDim2.new(0, 0, 0, 35)
Scroll.BackgroundTransparency = 1
Scroll.CanvasSize = UDim2.new(0,0,0,0)
Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Scroll.ScrollBarThickness = 2
Instance.new("UIListLayout", Scroll).Padding = UDim.new(0, 4)

local Inp = Instance.new("TextBox", LeftSide)
Inp.Size = UDim2.new(0.7, -2, 0, 25)
Inp.Position = UDim2.new(0, 0, 1, -25)
Inp.PlaceholderText = "Manual..."
Inp.BackgroundColor3 = Color3.fromRGB(50, 45, 70)
Inp.TextColor3 = White
Instance.new("UICorner", Inp)

local SvB = Instance.new("TextButton", LeftSide)
SvB.Size = UDim2.new(0.3, -2, 0, 25)
SvB.Position = UDim2.new(0.7, 2, 1, -25)
SvB.Text = "ADD"
SvB.BackgroundColor3 = PurpleMain
SvB.TextColor3 = White
Instance.new("UICorner", SvB)

-- FEATURE PANEL
local RightSide = Instance.new("Frame", Main)
RightSide.Size = UDim2.new(0.5, 0, 1, -20)
RightSide.Position = UDim2.new(0.48, 0, 0, 10)
RightSide.BackgroundTransparency = 1
local GGrid = Instance.new("UIGridLayout", RightSide)
GGrid.CellSize = UDim2.new(0.48, 0, 0, 32) -- Ukuran tombol lebih kecil agar muat banyak

-- REFRESH LOGIC
_G.Refresh = function()
    for st, btn in pairs(Tabs) do btn.BackgroundColor3 = (MyData.CurrentStage == st) and ActiveGreen or Color3.fromRGB(60, 50, 80) end
    for _, v in pairs(Scroll:GetChildren()) do if v:IsA("Frame") then v:Destroy() end end
    local sortedNames = {}
    for n in pairs(MyData.Stages[MyData.CurrentStage]) do table.insert(sortedNames, n) end
    table.sort(sortedNames)
    for _, n in ipairs(sortedNames) do
        local p = MyData.Stages[MyData.CurrentStage][n]
        local F = Instance.new("Frame", Scroll)
        F.Size = UDim2.new(1, 0, 0, 28)
        F.BackgroundTransparency = 1
        local isCoinTab = (MyData.CurrentStage == "Coin")
        local B = Instance.new("TextButton", F)
        B.Size = isCoinTab and UDim2.new(1, 0, 1, 0) or UDim2.new(0.78, 0, 1, 0)
        B.Text = n B.BackgroundColor3 = Color3.fromRGB(70, 60, 100)
        B.TextColor3 = White B.TextSize = 10 Instance.new("UICorner", B)
        B.MouseButton1Click:Connect(function() Player.Character.HumanoidRootPart.CFrame = CFrame.new(p.x, p.y, p.z) end)
        if not isCoinTab then
            local D = Instance.new("TextButton", F)
            D.Size = UDim2.new(0.2, 0, 1, 0)
            D.Position = UDim2.new(0.8, 2, 0, 0)
            D.Text = "X" D.BackgroundColor3 = Color3.fromRGB(200, 80, 80)
            D.TextColor3 = White Instance.new("UICorner", D)
            D.MouseButton1Click:Connect(function() MyData.Stages[MyData.CurrentStage][n] = nil Save() _G.Refresh() end)
        end
    end
end

local States = { Speed = false, Noclip = false, ESP = false, Ghost = false, Bright = false, AntiVoid = false, GodMode = false }

local function AddF(name, key, func)
    local b = Instance.new("TextButton", RightSide)
    b.BackgroundColor3 = Color3.fromRGB(50, 45, 75)
    b.TextColor3 = White b.TextSize = 8 b.RichText = true Instance.new("UICorner", b)
    local function updateText()
        local status = States[key] and "[ON]" or "[OFF]"
        local col = States[key] and "0,255,150" or "255,100,100"
        b.Text = name .. "\n<font color='rgb("..col..")'>" .. status .. "</font>"
    end
    updateText()
    b.MouseButton1Click:Connect(function() States[key] = not States[key] updateText() func() end)
end

-- FITUR
AddF("🔍 SCAN COIN", "Scan", function()
    local c, foundPos = 0, {}
    MyData.Stages.Coin = {} 
    for _, v in pairs(Workspace:GetDescendants()) do
        if v:IsA("BasePart") and (v.Name:lower():find("coin") or v.Name:lower():find("koin")) then
            local pos = v.Position
            local isDuplicate = false
            for _, exist in pairs(foundPos) do if (pos - exist).Magnitude < 3 then isDuplicate = true break end end
            if not isDuplicate then
                c = c + 1 table.insert(foundPos, pos)
                MyData.Stages.Coin["Coin " .. string.format("%02d", c)] = {x = pos.X, y = pos.Y, z = pos.Z}
            end
        end
    end
    Save() _G.Refresh()
end)

AddF("🏃 SPEED", "Speed", function() end)
AddF("🧊 NOCLIP", "Noclip", function() end)
AddF("👻 ESP GHOST", "Ghost", function()
    for _, v in pairs(Workspace:GetDescendants()) do
        if v:IsA("Model") and (v.Name:lower():find("pocong") or v.Name:lower():find("hantu")) then
            local h = v:FindFirstChild("GhostESP") or Instance.new("Highlight", v)
            h.Enabled = States.Ghost h.FillColor = Color3.new(1,0,0)
        end
    end
end)

AddF("🔑 ESP ITEM", "ESP", function()
    for _, v in pairs(Workspace:GetDescendants()) do
        if v:IsA("BasePart") and (v.Name:lower():find("key") or v.Name:lower():find("kunci")) then
            local h = v:FindFirstChild("ItemESP") or Instance.new("Highlight", v)
            h.Enabled = States.ESP h.FillColor = Color3.new(0,1,1)
        end
    end
end)

AddF("☀️ BRIGHT", "Bright", function()
    if States.Bright then Lighting.ClockTime = 14 Lighting.Brightness = 2
    else Lighting.ClockTime = DefaultClock Lighting.Brightness = DefaultBright end
end)

-- FITUR BARU: ANTI VOID & GOD MODE
AddF("🛡️ ANTI VOID", "AntiVoid", function() end)
AddF("⚡ GOD MODE", "GodMode", function()
    if Player.Character then
        for _, v in pairs(Player.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.Transparency = States.GodMode and 0.5 or 0 end
        end
    end
end)

-- LOOP UTAMA
RunService.RenderStepped:Connect(function()
    if not Player.Character or not Player.Character:FindFirstChild("HumanoidRootPart") then return end
    local hrp = Player.Character.HumanoidRootPart
    
    -- Speed Logic
    if States.Speed and Player.Character:FindFirstChild("Humanoid") then
        local h = Player.Character.Humanoid
        if h.MoveDirection.Magnitude > 0 then Player.Character:TranslateBy(h.MoveDirection * 0.5) end
    end
    
    -- Anti Void Logic
    if States.AntiVoid and hrp.Position.Y < -50 then
        hrp.Velocity = Vector3.new(0,0,0)
        hrp.CFrame = hrp.CFrame + Vector3.new(0, 100, 0)
    end

    -- God Mode Logic (No Collision with Ghost)
    if States.GodMode then
        for _, v in pairs(Workspace:GetDescendants()) do
            if v:IsA("Model") and (v.Name:lower():find("pocong") or v.Name:lower():find("hantu")) then
                for _, part in pairs(v:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanTouch = false end
                end
            end
        end
    end
end)

RunService.Stepped:Connect(function()
    if States.Noclip and Player.Character then
        for _, v in pairs(Player.Character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide = false end end
    end
end)

SvB.MouseButton1Click:Connect(function()
    if Inp.Text ~= "" and Player.Character then
        local pos = Player.Character.HumanoidRootPart.Position
        MyData.Stages[MyData.CurrentStage][Inp.Text] = {x = pos.X, y = pos.Y, z = pos.Z}
        Save() _G.Refresh() Inp.Text = ""
    end
end)

Logo.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)
_G.Refresh()
