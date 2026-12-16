-- modules/antiafk.lua - Anti-AFK Modülü
-- Brookhaven Hile Menüsü

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local VirtualUser = game:GetService("VirtualUser")

local afkEnabled = true
local afkConnection = nil

local function startAntiAFK()
    if afkConnection then return end
    afkConnection = LocalPlayer.Idled:Connect(function()
        if not afkEnabled then return end
        -- Karakteri atılmaktan kurtarmak için küçük bir hareket simüle et
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end)
end

local function stopAntiAFK()
    if afkConnection then
        afkConnection:Disconnect()
        afkConnection = nil
    end
end

local function toggle(state)
    afkEnabled = state
    if state then
        startAntiAFK()
    else
        stopAntiAFK()
    end
end

-- Başlangıçta Anti-AFK'yı başlat (varsayılan olarak açık)
startAntiAFK()

return {
    toggle = toggle
}
