-- Main.lua - Modül Yükleme Testi
local BASE_URL = "https://raw.githubusercontent.com/harunyksl2010/brookhaven-hile/main/modules/"

local function testLoad(name)
    local url = BASE_URL .. name .. ".lua"
    print("[Test] Yükleniyor: " .. url)
    local ok, code = pcall(function()
        return game:HttpGet(url)
    end)
    if not ok or not code then
        warn("[Test] HTTP hatası: " .. name .. " - " .. tostring(code))
        return nil
    end
    print("[Test] Kod uzunluğu: " .. #code)
    local fn, err = loadstring(code)
    if not fn then
        warn("[Test] Derleme hatası: " .. tostring(err))
        return nil
    end
    local success, mod = pcall(fn)
    if not success then
        warn("[Test] Çalıştırma hatası: " .. tostring(mod))
        return nil
    end
    print("[Test] Modül başarıyla yüklendi: " .. name)
    return mod
end

local flyMod = testLoad("fly")
if flyMod then
    print("[Test] fly modülü tablosu: " .. tostring(flyMod))
    print("[Test] fly.toggle: " .. tostring(flyMod.toggle))
end
