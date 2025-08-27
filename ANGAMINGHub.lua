-- ANGAMING IOROID Hub - Blox Fruits
-- Full Hub OrionLib (Demo Structure)
-- Người dùng chỉ cần upload file này lên GitHub

-- Load OrionLib
local OrionLib = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()

local Window = OrionLib:MakeWindow({
    Name = "ANGAMING IOROID Hub - Blox Fruits",
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "ANGAMINGHub"
})

-- Tabs
local AutoFarm = Window:MakeTab({Name = "Auto Farm", Icon = "rbxassetid://101156022355307", PremiumOnly = false})
local BossTab = Window:MakeTab({Name = "Boss / Raid", Icon = "rbxassetid://4483345998", PremiumOnly = false})
local PlayerTab = Window:MakeTab({Name = "Player", Icon = "rbxassetid://4483345998", PremiumOnly = false})
local MiscTab = Window:MakeTab({Name = "Misc", Icon = "rbxassetid://4483345998", PremiumOnly = false})
local ESPTab = Window:MakeTab({Name = "ESP", Icon = "rbxassetid://4483345998", PremiumOnly = false})

-- Auto Farm Level
AutoFarm:AddToggle({
    Name = "Auto Farm Level",
    Default = false,
    Callback = function(Value)
        _G.AutoFarm = Value
        while _G.AutoFarm and task.wait() do
            -- code auto farm
        end
    end
})

-- Auto Boss
BossTab:AddToggle({
    Name = "Auto Boss",
    Default = false,
    Callback = function(Value)
        _G.AutoBoss = Value
        while _G.AutoBoss and task.wait() do
            -- code auto boss
        end
    end
})

-- Auto Bone Farm
AutoFarm:AddToggle({
    Name = "Auto Farm Bone",
    Default = false,
    Callback = function(Value)
        _G.AutoBone = Value
        while _G.AutoBone and task.wait() do
            -- code auto bone
        end
    end
})

-- Auto Exchange Bone
AutoFarm:AddToggle({
    Name = "Auto Exchange Bone",
    Default = false,
    Callback = function(Value)
        _G.AutoExchangeBone = Value
        while _G.AutoExchangeBone and task.wait(2) do
            -- code exchange bone
        end
    end
})

-- Elite Hunter Status
BossTab:AddLabel("Elite Hunter Status: [Waiting]")

-- Redeem All Codes
MiscTab:AddButton({
    Name = "Redeem All Codes",
    Callback = function()
        local codes = {"EXP5B", "RESET5B", "Sub2NoobMaster123", "Sub2UncleKizaru"} -- demo
        for _,v in pairs(codes) do
            pcall(function()
                game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer(v)
            end)
        end
    end
})

OrionLib:Init()
