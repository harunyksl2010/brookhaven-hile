-- modules/fpsboost.lua - FPS Arttırma Modülü
-- Brookhaven Hile Menüsü

local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local fpsBoostEnabled = false
local fpsConnection = nil
local originalSettings = {}

local function applyBoost()
    if fpsBoostEnabled then return end
    fpsBoostEnabled = true

    -- Gölgeleri kapat
    originalSettings.GlobalShadows = Lighting.GlobalShadows
    Lighting.GlobalShadows = false

    -- Gereksiz efektleri kapat
    for _, effect in ipairs(Lighting:GetChildren()) do
        if effect:IsA("PostEffect") or effect:IsA("Atmosphere") or effect:IsA("BlurEffect") or effect:IsA("SunRaysEffect") then
            if effect.Enabled then
                originalSettings[effect] = true
                effect.Enabled = false
            end
        end
    end

    -- Parçacık ve duman efektlerini kapat
    fpsConnection = RunService.Heartbeat:Connect(function()
        if not fpsBoostEnabled then return end
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("ParticleEmitter") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") or obj:IsA("Trail") or obj:IsA("Beam") then
                if obj.Enabled then
                    obj.Enabled = false
                end
            end
        end
    end)
end

local function removeBoost()
    if not fpsBoostEnabled then return end
    fpsBoostEnabled = false

    if fpsConnection then
        fpsConnection:Disconnect()
        fpsConnection = nil
    end

    -- Gölgeleri geri aç
    if originalSettings.GlobalShadows ~= nil then
        Lighting.GlobalShadows = originalSettings.GlobalShadows
    end

    -- Efektleri geri aç
    for effect, _ in pairs(originalSettings) do
        if typeof(effect) == "Instance" and effect.Parent then
            pcall(function() effect.Enabled = true end)
        end
    end
    originalSettings = {}
end

local function toggle(state)
    if state then
        applyBoost()
    else
        removeBoost()
    end
end

return {
    toggle = toggle
}
