-- Modül yükleyici (önbellekli)
local moduleCache = {}
local function loadModule(name)
    if moduleCache[name] then
        return moduleCache[name]
    end
    local url = BASE_URL .. name .. ".lua"
    local ok, code = pcall(function()
        return game:HttpGet(url)
    end)
    if not ok or not code then
        warn("[Brookhaven] Modül yüklenemedi: " .. name)
        return nil
    end
    local fn, err = loadstring(code)
    if not fn then
        warn("[Brookhaven] Modül derlenemedi: " .. name .. " - " .. tostring(err))
        return nil
    end
    local success, mod = pcall(fn)
    if not success then
        warn("[Brookhaven] Modül çalıştırılamadı: " .. name .. " - " .. tostring(mod))
        return nil
    end
    moduleCache[name] = mod
    return mod
end
