-- modules/follow.lua - Oyuncu Takip Modülü
-- Brookhaven Hile Menüsü

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local followEnabled = false
local followTarget = nil
local followConnection = nil

local function getTargetCharacter()
    if not followTarget then return nil end
    return followTarget.Character
end

local function stopFollow()
    followEnabled = false
    if followConnection then
        followConnection:Disconnect()
        followConnection = nil
    end
end

local function startFollow()
    if followConnection then
        followConnection:Disconnect()
        followConnection = nil
    end

    followConnection = RunService.RenderStepped:Connect(function()
        if not followEnabled then return end
        local targetChar = getTargetCharacter()
        if not targetChar then return end

        local targetHead = targetChar:FindFirstChild("Head")
        local targetHRP = targetChar:FindFirstChild("HumanoidRootPart")
        if not targetHead or not targetHRP then return end

        local myChar = LocalPlayer.Character
        if not myChar then return end
        local myHRP = myChar:FindFirstChild("HumanoidRootPart")
        if not myHRP then return end

        -- Hedefin kafasının arkasında duracak pozisyon
        local offset = targetHead.CFrame.LookVector * -3 + Vector3.new(0, 1, 0)
        local newPos = targetHead.Position + offset

        -- Karakteri hedefin kafasına bakacak şekilde konumlandır
        myHRP.CFrame = CFrame.new(newPos, targetHead.Position)
    end)
end

local function toggle(state)
    followEnabled = state
    if state then
        if followTarget then
            startFollow()
        else
            warn("[Follow] Takip edilecek oyuncu seçilmedi.")
        end
    else
        stopFollow()
    end
end

local function setTarget(playerName)
    local player = Players:FindFirstChild(playerName)
    if player then
        followTarget = player
        if followEnabled then
            startFollow()
        end
    else
        warn("[Follow] Oyuncu bulunamadı: " .. playerName)
    end
end

-- Takip edilen oyuncu oyundan çıkarsa takibi durdur
Players.PlayerRemoving:Connect(function(player)
    if player == followTarget then
        stopFollow()
        followTarget = nil
    end
end)

-- Karakter yeniden doğduğunda takibi sürdür
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    if followEnabled and followTarget then
        startFollow()
    end
end)

return {
    toggle = toggle,
    setTarget = setTarget
}
