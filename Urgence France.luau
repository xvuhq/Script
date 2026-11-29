-- Bypass Anticheat Urgence France - S2F
-- Bypass made by discord.gg/warehub

local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/main/Library.lua"))()

local network = require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Network"))

network.FrameSeed.Fire = function()
    return "x"
end

network.FrameStats.Fire = function() end

library:Notify({Title = "Bypass",Description = "with 0 errors",Time = 5,})
