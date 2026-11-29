-- Simple Kill All

local plr = game:GetService("Players")
local remote = game.ReplicatedStorage.ACS_Engine.Events.vRVBOdAvaVPfBaFoqAuIEgISqditnlOvrTg

for _, player in ipairs(plr:GetPlayers()) do
    local hum = player ~= plr.LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid")
    if hum then
        remote:FireServer(hum, 999999, 999999, 999999, "ARGUSVULNPATCH")
    end
end
