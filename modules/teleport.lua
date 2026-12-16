-- modules/teleport.lua - Ev Teleport Modülü
-- Brookhaven Hile Menüsü

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local houseList = {}

-- Evleri bulma fonksiyonu
local function findHouses()
    houseList = {}
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") or obj:IsA("Folder") then
            local name = string.lower(obj.Name)
            -- Ev isimleri: "House", "Home", "Ev" veya sayısal isimler
            if name:find("house") or name:find("home") or name:find("ev") or tonumber(obj.Name) then
                local part = obj:FindFirstChildWhichIsA("BasePart", true)
                if part then
                    table.insert(houseList, { name = obj.Name, part = part, obj = obj })
                end
            end
        end
    end
    -- İsme göre sırala
    table.sort(houseList, function(a, b)
        local numA = tonumber(a.name) or 9999
        local numB = tonumber(b.name) or 9999
        return numA < numB
    end)
    return houseList
end

-- Ev listesini döndürme (menü için)
local function listHouses(callback)
    findHouses()
    for _, house in ipairs(houseList) do
        local displayName = house.name .. " no ışınlan"
        callback(displayName)
    end
end

-- Belirli bir eve ışınlanma
local function teleport(houseName)
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    for _, house in ipairs(houseList) do
        if house.name == houseName then
            hrp.CFrame = house.part.CFrame + Vector3.new(0, 5, 0)
            return
        end
    end
end

-- Karakter yeniden doğduğunda ev listesini yenile
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(1)
    findHouses()
end)

return {
    listHouses = listHouses,
    teleport = teleport,
    findHouses = findHouses
}
