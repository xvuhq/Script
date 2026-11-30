local players = game:GetService("Players")
local replicatedstorage = game:GetService("ReplicatedStorage")
local localplayer = players.LocalPlayer
local weaponhit = replicatedstorage.WeaponsSystem.Network.WeaponHit

while task.wait() do
    local AR = localplayer.Backpack:FindFirstChild("AR") or (localplayer.Character and localplayer.Character:FindFirstChild("AR"))
    if not AR then continue end

    for _, plr in players:GetPlayers() do
        if plr == localplayer then continue end
        local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            weaponhit:FireServer(AR, {
                p = hrp.Position,
                pid = 1,
                part = hrp,
                d = 0,
                maxDist = 0,
                h = hrp,
                m = Enum.Material.SmoothPlastic,
                n = Vector3.zero,
                t = 0,
                sid = 41
            })
        end
    end
end
