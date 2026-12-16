-- modules/speed.lua - Hız Modülü
-- Brookhaven Hile Menüsü

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local currentSpeed = 16

local function setSpeed(value)
    currentSpeed = value
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = currentSpeed
        end
    end
end

local function getSpeed()
    return currentSpeed
end

-- Karakter yeniden doğduğunda hızı uygula
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    setSpeed(currentSpeed)
end)

-- Başlangıçta hızı uygula
setSpeed(currentSpeed)

return {
    set = setSpeed,
    get = getSpeed
}
