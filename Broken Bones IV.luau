local updateMoney = filtergc("function", {Name = "UpdateMoney"}, true)

updateMoney(999999999999999999999)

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

local remote = game:GetService("ReplicatedStorage").Functions.UpdateStat

for map = 1, 3 do
    for stage = 1, 10 do
        pcall(function() remote:InvokeServer("map" .. map .. "stage" .. stage, true, true) end)
        pcall(function() remote:InvokeServer("stage", stage, true) end)
        task.wait(0.1)
    end
end

game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
