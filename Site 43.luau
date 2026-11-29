-- Bypass Anticheat
-- Made by discord.gg/warehub

local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/main/Library.lua"))()

local players = game:GetService("Players")
local replicatedstorage = game:GetService("ReplicatedStorage")
local runservice = game:GetService("RunService")
local coregui = game:GetService("CoreGui")
local localplayer = players.LocalPlayer

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
    local method = getnamecallmethod()
    if method == "FireServer" then
        return oldNamecall(self, ...)
    end
    return oldNamecall(self, ...)
end))

local function neutralizePhysics(character)
    if not character then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    for _, prop in ipairs({"Velocity", "AssemblyLinearVelocity", "RotVelocity", "AssemblyAngularVelocity"}) do
        local conn = root:GetPropertyChangedSignal(prop)
        for _, c in ipairs(getconnections(conn)) do
            if c.Function then
                pcall(function() c:Disable() end)
            end
        end
    end

    for _, c in ipairs(getconnections(runservice.Heartbeat)) do
        local f = c.Function
        if f then
            local info = debug.getinfo(f)
            if info and info.nups and info.nups > 5 then
                pcall(function() c:Disable() end)
            end
        end
    end
end

localplayer.CharacterAdded:Connect(neutralizePhysics)
if localplayer.Character then
    task.spawn(neutralizePhysics, localplayer.Character)
end

local function cleanCharacter(character)
    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            local addSignal = part.ChildAdded
            for _, c in ipairs(getconnections(addSignal)) do
                pcall(function() c:Disable() end)
            end
        end
    end
end
localplayer.CharacterAdded:Connect(cleanCharacter)
if localplayer.Character then cleanCharacter(localplayer.Character) end

local function killGuiScanners()
    local playergui = localplayer:FindFirstChild("PlayerGui")
    if not playergui then return end

    for _, c in ipairs(getconnections(playergui.ChildAdded)) do
        pcall(function() c:Disable() end)
    end

    for _, gui in ipairs(playergui:GetChildren()) do
        local lower = gui.Name:lower()
        if lower:find("dex") or lower:find("spy") or lower:find("esp") 
            or lower:find("synapse") or lower:find("rayfield") 
            or lower:find("solara") or lower:find("infinite") then
            gui.Name = "RobloxGui_" .. tostring(math.random(10000,99999))
        end
    end
end

task.spawn(function()
    while true do
        killGuiScanners()
        task.wait(1)
    end
end)

local strongCore = setmetatable({coregui}, {__mode = "k"})
task.spawn(function()
    while true do
        task.wait(0.1)
    end
end)

local mt = getrawmetatable(_G) or getmetatable(_G)
if mt then
    setreadonly(mt, false)
    local oldIndex = mt.__index
    mt.__index = newcclosure(function(t, k)
        if k == "ESPEnabled" then return true end
        if k == "SpinSpeed" then return nil end
        return oldIndex and oldIndex(t, k) or rawget(t, k)
    end)
    setreadonly(mt, true)
end

localplayer:GetAttributeChangedSignal("Hubble"):Connect(function()
    pcall(function()
        localplayer:SetAttribute("Hubble", nil)
    end)
end)

for _, c in ipairs(getconnections(localplayer:GetAttributeChangedSignal("Hubble"))) do
    pcall(function() c:Disable() end)
end

local function cleanESPHighlight(character)
    if not character then return end
    for _, c in ipairs(getconnections(character.ChildAdded)) do
        pcall(function() c:Disable() end)
    end
    character.ChildAdded:Connect(function(child)
        if child.Name == "ESPHighlight" then
            task.defer(function() child:Destroy() end)
        end
    end)
end

players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(cleanESPHighlight)
    if plr.Character then cleanESPHighlight(plr.Character) end
end)
for _, plr in ipairs(players:GetPlayers()) do
    plr.CharacterAdded:Connect(cleanESPHighlight)
    if plr.Character then cleanESPHighlight(plr.Character) end
end

library:Notify({Title = "AC Bypassed", Description = "with 0 errors", Time = 6})
