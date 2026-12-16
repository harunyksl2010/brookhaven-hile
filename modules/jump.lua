-- modules/jump.lua - Zıplama Modülü
-- Brookhaven Hile Menüsü

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local currentJump = 50

local function setJump(value)
    currentJump = value
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.UseJumpPower = true
            hum.JumpPower = currentJump
        end
    end
end

local function getJump()
    return currentJump
end

-- Karakter yeniden doğduğunda zıplamayı uygula
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    setJump(currentJump)
end)

-- Başlangıçta zıplamayı uygula
setJump(currentJump)

return {
    set = setJump,
    get = getJump
}
