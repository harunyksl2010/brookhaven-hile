-- Main.lua - Brookhaven Hile Loader (Tam ve Düzeltilmiş)
-- GitHub: https://raw.githubusercontent.com/harunyksl2010/brookhaven-hile/main/

local BASE_URL = "https://raw.githubusercontent.com/harunyksl2010/brookhaven-hile/main/modules/"

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local success, CoreGui = pcall(function() return game:GetService("CoreGui") end)
if not success or not CoreGui then CoreGui = LocalPlayer:WaitForChild("PlayerGui") end

-- Modül yükleyici (önbellekli)
local moduleCache = {}
local function loadModule(name)
    if moduleCache[name] then return moduleCache[name] end
    local url = BASE_URL .. name .. ".lua"
    local ok, code = pcall(function() return game:HttpGet(url) end)
    if not ok or not code then
        warn("[Brookhaven] Modül yüklenemedi: " .. name)
        return nil
    end
    local fn, err = loadstring(code)
    if not fn then
        warn("[Brookhaven] Modül derlenemedi: " .. name .. " - " .. tostring(err))
        return nil
    end
    local success, mod = pcall(fn)
    if not success then
        warn("[Brookhaven] Modül çalıştırılamadı: " .. name .. " - " .. tostring(mod))
        return nil
    end
    moduleCache[name] = mod
    return mod
end

-- // UI KURULUMU
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BrookhavenMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 420, 0, 600)
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -300)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)
Instance.new("UIStroke", MainFrame).Color = Color3.fromRGB(100, 50, 150)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -50, 0, 25)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Brookhaven Hile Menüsü"
Title.TextColor3 = Color3.fromRGB(200, 150, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainFrame

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Position = UDim2.new(1, -30, 0, 0)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.Parent = MainFrame
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 4)

CloseBtn.MouseButton1Click:Connect(function()
    if ScreenGui then ScreenGui:Destroy() end
end)

-- Sekmeler
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -20, 0, 30)
TabBar.Position = UDim2.new(0, 10, 0, 30)
TabBar.BackgroundTransparency = 1
TabBar.Parent = MainFrame

local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Size = UDim2.new(1, -20, 1, -70)
ContentFrame.Position = UDim2.new(0, 10, 0, 65)
ContentFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
ContentFrame.BorderSizePixel = 0
ContentFrame.ScrollBarThickness = 4
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentFrame.Parent = MainFrame
Instance.new("UICorner", ContentFrame).CornerRadius = UDim.new(0, 6)

local contentLayout = Instance.new("UIListLayout")
contentLayout.Padding = UDim.new(0, 6)
contentLayout.Parent = ContentFrame

local function clearContent()
    for _, obj in ipairs(ContentFrame:GetChildren()) do
        if obj ~= contentLayout then obj:Destroy() end
    end
end

-- // UI ELEMANLARI
local function createToggle(name, default, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, -10, 0, 30)
    holder.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    holder.Parent = ContentFrame
    Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 4)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -60, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = holder

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 40, 0, 20)
    btn.Position = UDim2.new(1, -45, 0.5, -10)
    btn.BackgroundColor3 = default and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(60, 60, 70)
    btn.Text = default and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.Parent = holder
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.Text = state and "ON" or "OFF"
        btn.BackgroundColor3 = state and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(60, 60, 70)
        callback(state)
    end)
    return holder
end

local function createSlider(name, min, max, default, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, -10, 0, 50)
    holder.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    holder.Parent = ContentFrame
    Instance.new("UICorner", holder).CornerRadius = UDim.new(0, 4)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 15)
    label.Position = UDim2.new(0, 10, 0, 5)
    label.BackgroundTransparency = 1
    label.Text = name .. ": " .. default
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = holder

    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, -20, 0, 6)
    bg.Position = UDim2.new(0, 10, 0, 30)
    bg.BackgroundColor3 = Color3.fromRGB(70, 70, 80)
    bg.Parent = holder
    Instance.new("UICorner", bg).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    local rel = (default - min) / (max - min)
    fill.Size = UDim2.new(rel, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(100, 150, 255)
    fill.Parent = bg
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("TextButton")
    knob.Size = UDim2.new(0, 12, 0, 12)
    knob.Position = UDim2.new(rel, -6, 0.5, -6)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.Text = ""
    knob.Parent = bg
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local dragging = false
    local function update(pos)
        local relX = math.clamp((pos.X - bg.AbsolutePosition.X) / bg.AbsoluteSize.X, 0, 1)
        fill.Size = UDim2.new(relX, 0, 1, 0)
        knob.Position = UDim2.new(relX, -6, 0.5, -6)
        local val = math.floor(min + (max - min) * relX)
        label.Text = name .. ": " .. val
        callback(val)
    end

    knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    bg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            update(input.Position)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input.Position)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    return holder
end

local function createButton(name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 30)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 12
    btn.Parent = ContentFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- // SEKME YÜKLEYİCİLER
local function loadFlyTab()
    clearContent()
    local flyMod = loadModule("fly")
    if flyMod then
        createToggle("Uçma (Fly)", false, function(v) flyMod.toggle(v) end)
        createButton("Tuş Ata (varsayılan E)", function() end)
    end
end

local function loadNoclipTab()
    clearContent()
    local noclipMod = loadModule("noclip")
    if noclipMod then
        createToggle("Noclip", false, function(v) noclipMod.toggle(v) end)
    end
end

local function loadSpeedJumpTab()
    clearContent()
    local speedMod = loadModule("speed")
    local jumpMod = loadModule("jump")
    if speedMod then
        createSlider("Hız", 16, 150, 16, function(v) speedMod.set(v) end)
    end
    if jumpMod then
        createSlider("Zıplama", 50, 150, 50, function(v) jumpMod.set(v) end)
    end
end

local function loadESPTab()
    clearContent()
    local espMod = loadModule("esp")
    if espMod then
        createToggle("ESP", false, function(v) espMod.toggle(v) end)
        createToggle("İsim Göster", true, function(v) espMod.setName(v) end)
        createSlider("İsim Boyutu", 1, 5, 1, function(v) espMod.setSize(v) end)
    end
end

local function loadTeleportTab()
    clearContent()
    local tpMod = loadModule("teleport")
    if tpMod then
        tpMod.listHouses(function(houseName)
            createButton(houseName, function() tpMod.teleport(houseName) end)
        end)
    end
end

local function loadFollowTab()
    clearContent()
    local followMod = loadModule("follow")
    if followMod then
        local playerNames = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then table.insert(playerNames, p.Name) end
        end
        for _, name in ipairs(playerNames) do
            createButton("Takip: " .. name, function() followMod.setTarget(name) end)
        end
        createToggle("Takip Başlat", false, function(v) followMod.toggle(v) end)
    end
end

local function loadAntiAFKTab()
    clearContent()
    local afkMod = loadModule("antiafk")
    if afkMod then
        createToggle("Anti-AFK", true, function(v) afkMod.toggle(v) end)
    end
end

local function loadFPSBoostTab()
    clearContent()
    local fpsMod = loadModule("fpsboost")
    if fpsMod then
        createToggle("FPS Arttırma", false, function(v) fpsMod.toggle(v) end)
    end
end

-- // SEKME BUTONLARI
local tabData = {
    { name = "Ana", loader = loadFlyTab },
    { name = "Noclip", loader = loadNoclipTab },
    { name = "Hız/Zıplama", loader = loadSpeedJumpTab },
    { name = "ESP", loader = loadESPTab },
    { name = "Teleport", loader = loadTeleportTab },
    { name = "Takip", loader = loadFollowTab },
    { name = "Anti-AFK", loader = loadAntiAFKTab },
    { name = "FPS", loader = loadFPSBoostTab }
}

for i, data in ipairs(tabData) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1 / #tabData, -2, 1, 0)
    btn.Position = UDim2.new((i - 1) / #tabData, 0, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    btn.Text = data.name
    btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 11
    btn.Parent = TabBar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    btn.MouseButton1Click:Connect(function()
        data.loader()
    end)
end

-- İlk açılış
loadFlyTab()

-- H tuşu
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.H then
        MainFrame.Visible = not MainFrame.Visible
    end
end)
