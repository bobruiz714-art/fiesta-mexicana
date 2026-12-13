
-- FIESTA MEXICANA - MAIN DANCE FLOOR
-- Place this Script in ServerScriptService in Roblox Studio.

local Players = game:GetService("Players")
local OWNER_USER_ID = 3790463902

local floor = Instance.new("Part")
floor.Name = "FiestaDanceFloor"
floor.Size = Vector3.new(100, 1, 100)
floor.Position = Vector3.new(0, 1, 0)
floor.Anchored = true
floor.Material = Enum.Material.Neon
floor.Color = Color3.fromRGB(150, 0, 255)
floor.Parent = workspace

local lightsOn = true
local colors = {
    Color3.fromRGB(255, 0, 80),
    Color3.fromRGB(0, 200, 255),
    Color3.fromRGB(255, 180, 0),
    Color3.fromRGB(150, 0, 255),
    Color3.fromRGB(0, 255, 120)
}
local colorIndex = 1

local function makeControl(name, position, action)
    local button = Instance.new("Part")
    button.Name = name
    button.Size = Vector3.new(5, 1, 5)
    button.Position = position
    button.Anchored = true
    button.Material = Enum.Material.Neon
    button.Color = Color3.fromRGB(255, 200, 0)
    button.Parent = workspace

    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = name
    prompt.ObjectText = "DJ Controls"
    prompt.HoldDuration = 0
    prompt.Parent = button

    prompt.Triggered:Connect(function(player)
        if player.UserId ~= OWNER_USER_ID then return end
        action()
    end)
end

makeControl("Toggle Lights", Vector3.new(55, 2, 0), function()
    lightsOn = not lightsOn
    floor.Transparency = lightsOn and 0 or 0.35
    floor.Material = lightsOn and Enum.Material.Neon or Enum.Material.SmoothPlastic
end)

makeControl("Change Colors", Vector3.new(55, 2, 8), function()
    colorIndex = (colorIndex % #colors) + 1
    floor.Color = colors[colorIndex]
end)

local function addOwnerTag(player, character)
    if player.UserId ~= OWNER_USER_ID then return end

    local head = character:WaitForChild("Head", 10)
    if not head then return end

    local tag = Instance.new("BillboardGui")
    tag.Name = "OwnerTag"
    tag.Size = UDim2.fromOffset(160, 45)
    tag.StudsOffset = Vector3.new(0, 3, 0)
    tag.AlwaysOnTop = true
    tag.Parent = head

    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Text = "★ FIESTA OWNER ★"
    label.TextColor3 = Color3.fromRGB(255, 210, 0)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = tag
end

local function setupPlayer(player)
    player.CharacterAdded:Connect(function(character)
        addOwnerTag(player, character)
    end)

    if player.Character then
        addOwnerTag(player, player.Character)
    end
end

Players.PlayerAdded:Connect(setupPlayer)

for _, player in ipairs(Players:GetPlayers()) do
    setupPlayer(player)
end

print("Fiesta Mexicana dance floor loaded!")
