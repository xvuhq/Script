-- Made by discord.gg/warehub

-- Give Money

local give = nil

for _, obj in ipairs(getgc()) do
    if type(obj) == "function" and islclosure(obj) then
        local info = debug.getinfo(obj)
        if info and info.name == "UpdateMoney" then
            give = obj
            break
        end
    end
end

if give then
    give(100000000000000)
end

-- Update All Stats

local UpdateStat = game:GetService("ReplicatedStorage"):WaitForChild("Functions"):WaitForChild("UpdateStat")

for i = 1, 10 do
    coroutine.wrap(function()
        pcall(function() UpdateStat:InvokeServer("elasticitylevel", 100) end)
        pcall(function() UpdateStat:InvokeServer("frictionlevel", 100) end)
        pcall(function() UpdateStat:InvokeServer("cooldownlevel", 100) end)
        pcall(function() UpdateStat:InvokeServer("fuellevel", 100) end)
        pcall(function() UpdateStat:InvokeServer("jumplevel", 100) end)
        pcall(function() UpdateStat:InvokeServer("speedlevel", 100) end)
        pcall(function() UpdateStat:InvokeServer("breakslevel", 100) end)
        pcall(function() UpdateStat:InvokeServer("sprainslevel", 100) end)
        pcall(function() UpdateStat:InvokeServer("flightlevel", 100) end)
        pcall(function() UpdateStat:InvokeServer("dislocationslevel", 100) end)
    end)()
end

game:GetService("TeleportService"):Teleport(game.PlaceId, game:GetService("Players").LocalPlayer)

-- Buy All Maps

local remote = game:GetService("ReplicatedStorage").Functions.UpdateStat

for map = 1, 3 do
    for stage = 1, 10 do
        pcall(function() remote:InvokeServer("map" .. map .. "stage" .. stage, true, true) end)
        pcall(function() remote:InvokeServer("stage", stage, true) end)
        task.wait(0.1)
    end
end

game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
