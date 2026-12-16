local function loadESPTab()
    clearContent()
    local esp = loadModule("esp")
    if esp then
        createToggle("ESP", false, function(v) esp.toggle(v) end)
        createToggle("İsim Göster", true, function(v) esp.setName(v) end)
        createSlider("İsim Boyutu", 1, 5, 1, function(v) esp.setSize(v) end)
        createButton("Renk: Kırmızı", function() esp.setColor(Color3.fromRGB(255, 0, 0)) end)
        createButton("Renk: Yeşil", function() esp.setColor(Color3.fromRGB(0, 255, 0)) end)
        createButton("Renk: Mavi", function() esp.setColor(Color3.fromRGB(0, 0, 255)) end)
        createButton("Renk: Sarı", function() esp.setColor(Color3.fromRGB(255, 255, 0)) end)
        createButton("Renk: Mor", function() esp.setColor(Color3.fromRGB(180, 0, 255)) end)
        createButton("Renk: Cyan", function() esp.setColor(Color3.fromRGB(0, 255, 255)) end)
    end
end
