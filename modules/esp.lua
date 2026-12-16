-- modules/esp.lua - ESP / Chams Modülü
-- Brookhaven Hile Menüsü

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local espEnabled = false
local showName = true
local nameSize = 1
local espColor = Color3.fromRGB(255, 0, 0)

local function clearESP()
    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character then
            local hl = player.Character:FindFirstChild("BH_ESP")
            if hl then hl:Destroy() end
            local head = player.Character:FindFirstChild("Head")
            if head then
                local billboard = head:FindFirstChild("BH_ESP_Name")
                if billboard then billboard:Destroy() end
            end
        end
    end
end

local function updateESP()
    if not espEnabled then
        clearESP()
        return
    end

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local char = player.Character
            local hl = char:FindFirstChild("BH_ESP")
            if not hl then
                hl = Instance.new("Highlight")
                hl.Name = "BH_ESP"
                hl.Adornee = char
                hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                hl.Parent = char
            end
            hl.FillColor = espColor
            hl.OutlineColor = espColor
            hl.FillTransparency = 0.5
            hl.OutlineTransparency = 0

            local head = char:FindFirstChild("Head")
            if head then
                local billboard = head:FindFirstChild("BH_ESP_Name")
                if showName then
                    if not billboard then
                        billboard = Instance.new("BillboardGui")
                        billboard.Name = "BH_ESP_Name"
                        billboard.Size = UDim2.new(0, 200, 0, 50)
                        billboard.StudsOffset = Vector3.new(0, 2, 0)
                        billboard.AlwaysOnTop = true
                        billboard.Parent = head
                        local label = Instance.new("TextLabel")
                        label.Size = UDim2.new(1, 0, 1, 0)
                        label.BackgroundTransparency = 1
                        label.Text = player.Name
                        label.TextColor3 = espColor
                        label.TextScaled = true
                        label.Font = Enum.Font.GothamBold
                        label.Parent = billboard
                    end
                    billboard.TextLabel.Text = player.Name
                    billboard.TextLabel.TextColor3 = espColor
                    billboard.TextLabel.TextSize = math.clamp(nameSize * 15, 10, 50)
                else
                    if billboard then billboard:Destroy() end
                end
            end
        end
    end
end

local function toggle(state)
    espEnabled = state
    if state then
        updateESP()
    else
        clearESP()
    end
end

local function setName(state)
    showName = state
    updateESP()
end

local function setSize(value)
    nameSize = value
    updateESP()
end

local function setColor(color)
    espColor = color
    updateESP()
end

-- 0.5 saniyede bir ESP'yi güncelle
game:GetService("RunService").Heartbeat:Connect(function()
    if espEnabled then
        updateESP()
    end
end)

-- Karakter yeniden doğduğunda ESP'yi temizle
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    if espEnabled then
        updateESP()
    end
end)

return {
    toggle = toggle,
    setName = setName,
    setSize = setSize,
    setColor = setColor
}
