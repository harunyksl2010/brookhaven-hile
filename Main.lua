local url = "https://raw.githubusercontent.com/harunyksl2010/brookhaven-hile/main/modules/fly.lua"
local ok, code = pcall(function() return game:HttpGet(url) end)
if ok and code then
    local fn = loadstring(code)
    if fn then
        local mod = fn()
        print("fly yüklendi:", mod)
        -- fly'ı aç
        mod.toggle(true)
        task.wait(2)
        mod.toggle(false)
        print("fly kapatıldı")
    end
end
