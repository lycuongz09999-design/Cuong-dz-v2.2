-- Load UI Library (đảm bảo link chuẩn)
loadstring(game:HttpGet("https://raw.githubusercontent.com/daucobonhi/Ui-Redz-V2/main/UiREDzV2.lua"))()

-- Tạo cửa sổ
local Window = MakeWindow({
    Hub = {
        Title = "Lý Nam Cường script",
        Animation = "Cường mê gái vó tu script"
    },
    Key = { KeySystem = false }
})

-- Nút minimize
MinimizeButton({
    Image = "http://www.roblox.com/asset/?id=72939512240078",
    Size = {60, 60},
    Color = Color3.fromRGB(10, 10, 10),
    Corner = true,
    Stroke = false
})

-- Tabs
local Tab1o = MakeTab({Name = "grow a garden"})
local Tab2o = MakeTab({Name = "hunty zombie"})
local Tab3o = MakeTab({Name = "AutoBuy"})

-- AutoBuy Setup
local autobuy = {Seeds = false, Gear = false, All = false}
local Rep = game:GetService("ReplicatedStorage")
local Remotes = Rep:WaitForChild("Remotes")

local seedList = {"Carrot","Strawberry","Blueberry","Tomato"} -- rút gọn test trước
local gearList = {"Watering Can","Trowel","Basic Sprinkler"}

local function startAutoBuySeeds()
    task.spawn(function()
        while autobuy.Seeds do
            for _, seed in ipairs(seedList) do
                if not autobuy.Seeds then break end
                pcall(function() Remotes.BuySeed:FireServer(seed, 1) end)
                task.wait(1)
            end
        end
    end)
end

local function startAutoBuyGear()
    task.spawn(function()
        while autobuy.Gear do
            for _, gear in ipairs(gearList) do
                if not autobuy.Gear then break end
                pcall(function() Remotes.BuyGear:FireServer(gear, 1) end)
                task.wait(1)
            end
        end
    end)
end

AddToggle(Tab3o, {
    Name = "AutoBuy Seeds",
    Default = false,
    Callback = function(state)
        autobuy.Seeds = state
        if state then startAutoBuySeeds() end
    end
})

AddToggle(Tab3o, {
    Name = "AutoBuy Gear",
    Default = false,
    Callback = function(state)
        autobuy.Gear = state
        if state then startAutoBuyGear() end
    end
})

-- Các nút
AddButton(Tab1o, {
    Name = "speed hub",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua"))()
    end
})

AddButton(Tab2o, {
    Name = "zombie",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/mazino45/main/refs/heads/main/MainScript.lua"))()
    end
})

AddButton(Tab1o, {
    Name = "ak gaming",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/hehej97/AkGamingEzv2.1/main/AKGaming.lua"))()
    end
})