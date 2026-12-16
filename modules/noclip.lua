-- modules/noclip.lua - Noclip Modülü
-- Brookhaven Hile Menüsü

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local noclipEnabled = false
local noclipConnection = nil

local function applyNoclip()
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = not noclipEnabled
        end
    end
end

local function toggle(state)
    noclipEnabled = state
    if state then
        if not noclipConnection then
            noclipConnection = RunService.Heartbeat:Connect(function()
                if noclipEnabled then
                    applyNoclip()
                end
            end)
        end
        applyNoclip()
    else
        if noclipConnection then
            noclipConnection:Disconnect()
            noclipConnection = nil
        end
        -- Noclip kapanınca çarpışmaları geri aç
        local char = LocalPlayer.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end

-- Karakter yeniden doğduğunda noclip'i uygula
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    if noclipEnabled then
        applyNoclip()
    end
end)

return {
    toggle = toggle
}
