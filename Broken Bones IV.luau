-- Give Money + Give Stats
-- Made by discord.gg/warehub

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
