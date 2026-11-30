local replicatedstorage = game:GetService("ReplicatedStorage")
local workspace = game:GetService("Workspace")
local players = game:GetService("Players")
local runservice = game:GetService("RunService")
local userinputservice = game:GetService("UserInputService")

local configuration = {
    fov = 120, -- custom ta fov ici fils de pute
    targetpartname = "Head",
    visibilitycheck = true,
    showfov = true,
    fovcolor = Color3.fromRGB(255, 255, 255),
    fovthickness = 1
}

local localplayer = players.LocalPlayer
local camera = workspace.CurrentCamera
local weaponsystem = replicatedstorage:WaitForChild("WeaponsSystem")
local libraries = weaponsystem:WaitForChild("Libraries")
local baseweapon = require(libraries:WaitForChild("BaseWeapon"))

local currenttarget = nil

local fovcircle = Drawing.new("Circle")
fovcircle.Thickness = configuration.fovthickness
fovcircle.Color = configuration.fovcolor
fovcircle.Filled = false
fovcircle.Visible = false
fovcircle.NumSides = 60
fovcircle.Radius = configuration.fov

local function characterisalive(character)
    if not character then
        return false
    end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid then
        return false
    end
    if humanoid.Health <= 0 then
        return false
    end
    return true
end

local function partisvisible(part)
    if not configuration.visibilitycheck then
        return true
    end
    local raycastparameters = RaycastParams.new()
    raycastparameters.FilterType = Enum.RaycastFilterType.Exclude
    raycastparameters.FilterDescendantsInstances = {localplayer.Character}
    raycastparameters.IgnoreWater = true
    local origin = camera.CFrame.Position
    local direction = part.Position - origin
    local raycastresult = workspace:Raycast(origin, direction, raycastparameters)
    if not raycastresult then
        return false
    end
    local hitmodel = raycastresult.Instance:FindFirstAncestorOfClass("Model")
    if not hitmodel then
        return false
    end
    return players:GetPlayerFromCharacter(hitmodel) ~= nil
end

local function findtarget()
    local bestdistance = math.huge
    local bestpart = nil
    local mouseposition = userinputservice:GetMouseLocation()

    for _, player in ipairs(players:GetPlayers()) do
        if player == localplayer then
            continue
        end
        local character = player.Character
        if not characterisalive(character) then
            continue
        end
        local targetpart = character:FindFirstChild(configuration.targetpartname)
        if not targetpart then
            continue
        end
        local screenposition, onscreen = camera:WorldToViewportPoint(targetpart.Position)
        if not onscreen then
            continue
        end
        local screenvector = Vector2.new(screenposition.X, screenposition.Y)
        local distance = (screenvector - mouseposition).Magnitude
        if distance > configuration.fov then
            continue
        end
        if not partisvisible(targetpart) then
            continue
        end
        if distance < bestdistance then
            bestdistance = distance
            bestpart = targetpart
        end
    end

    return bestpart
end

runservice.RenderStepped:Connect(function()
    if configuration.showfov then
        fovcircle.Position = userinputservice:GetMouseLocation()
        fovcircle.Radius = configuration.fov
        fovcircle.Visible = true
    else
        fovcircle.Visible = false
    end
    currenttarget = findtarget()
end)

local hookedfire

hookedfire = hookfunction(baseweapon.fire, function(p1, p2, p3, p4)
    if currenttarget then
        p3 = (currenttarget.Position - p2).Unit
    end
    return hookedfire(p1, p2, p3, p4)
end)
