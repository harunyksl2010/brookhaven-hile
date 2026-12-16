-- modules/fpsboost.lua - FPS Arttırma Modülü (Düzeltilmiş)
local Lighting = game:GetService("Lighting")

local fpsBoostEnabled = false
local originalShadows = true

local function applyBoost()
    if fpsBoostEnabled then return end
    fpsBoostEnabled = true
    originalShadows = Lighting.GlobalShadows
    Lighting.GlobalShadows = false
    -- Sadece bir kez efektleri kapat, her frame tarama yapma
    for _, effect in ipairs(Lighting:GetChildren()) do
        if effect:IsA("PostEffect") or effect:IsA("Atmosphere") or effect:IsA("BlurEffect") or effect:IsA("SunRaysEffect") then
            if effect.Enabled then
                effect.Enabled = false
            end
        end
    end
end

local function removeBoost()
    if not fpsBoostEnabled then return end
    fpsBoostEnabled = false
    Lighting.GlobalShadows = originalShadows
    for _, effect in ipairs(Lighting:GetChildren()) do
        if effect:IsA("PostEffect") or effect:IsA("Atmosphere") or effect:IsA("BlurEffect") or effect:IsA("SunRaysEffect") then
            effect.Enabled = true
        end
    end
end

local function toggle(state)
    if state then applyBoost() else removeBoost() end
end

return { toggle = toggle }
