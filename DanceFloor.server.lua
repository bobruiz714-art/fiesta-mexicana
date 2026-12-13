
-- FIESTA MEXICANA: MAIN DANCE FLOOR
-- Place this Script in ServerScriptService

local Players = game:GetService("Players")

-- CHANGE THIS TO YOUR ROBLOX USER ID
local OWNER_USER_ID = 3790463902

local floorFolder = Instance.new("Folder")
floorFolder.Name = "FiestaDanceFloor"
floorFolder.Parent = workspace

local colors = {
    Color3.fromRGB(255, 0, 40),
    Color3.fromRGB(0, 255, 100),
    Color3.fromRGB(0, 120, 255),
    Color3.fromRGB(180, 0, 255),
    Color3.fromRGB(255, 180, 0)
}

local lightsOn = true
local colorIndex = 1
local musicIndex = 1

-- Add your permitted Roblox audio IDs here.
local songs = {
    {name = "Mexican Fiesta", id = ""},
    {name = "Regional Mexican", id = ""},
    {name = "Cumbia Party", id = ""},
    {name = "Latin Dance", id = ""}
}

-- Create the huge dance floor
for x = 1, 12 do
    for z = 1, 12 do
        local tile = Instance.new("Part")
        tile.Name = "DanceTile"
        tile.Size = Vector3.new(9, 1, 9)
        tile.Position = Vector3.new(
            x * 9 - 58,
            1,
            z * 9 - 58
        )
        tile.Anchored = true
        tile.Material = Enum.Material.Neon
        tile.Color = colors[math.random(1, #colors)]
        tile.Parent = floorFolder
    end
end

-- DJ booth
local booth = Instance.new("Part")
booth.Name = "DJBooth"
booth.Size = Vector3.new(20, 7, 5)
booth.Position = Vector3.new(0, 4, -70)
booth.Anchored = true
booth.Material = Enum.Material.Metal
booth.Color = Color3.fromRGB(25, 25, 30)
booth.Parent = floorFolder

-- Music
local music = Instance.new("Sound")
music.Name = "PartyMusic"
music.Volume = 0.5
music.Looped = false
music.Parent = booth

-- DJ light controls
local lightPrompt = Instance.new("ProximityPrompt")
lightPrompt.ActionText = "Change Lights"
lightPrompt.ObjectText = "DJ Controls"
lightPrompt.Parent = booth

local musicPrompt = Instance.new("ProximityPrompt")
musicPrompt.ActionText = "Next Song"
musicPrompt.ObjectText = "Music Controls"
musicPrompt.KeyboardKeyCode = Enum.KeyCode.E
musicPrompt.Parent = booth

local function isOwner(player)
    return player.UserId == OWNER_USER_ID
end

lightPrompt.Triggered:Connect(function(player)
    if not isOwner(player) then return end

    lightsOn = not lightsOn

    for _, tile in ipairs(floorFolder:GetChildren()) do
        if tile.Name == "DanceTile" then
            tile.Material = lightsOn
                and Enum.Material.Neon
                or Enum.Material.SmoothPlastic
        end
    end
end)

lightPrompt.Triggered:Connect(function(player)
    if not isOwner(player) then return end

    colorIndex = (colorIndex % #colors) + 1

    for _, tile in ipairs(floorFolder:GetChildren()) do
        if tile.Name == "DanceTile" then
            tile.Color = colors[colorIndex]
        end
    end
end)

musicPrompt.Triggered:Connect(function(player)
    if not isOwner(player) then return end

    musicIndex = (musicIndex % #songs) + 1

    local song = songs[musicIndex]

    music:Stop()

    if song.id ~= "" then
        music.SoundId = "rbxassetid://" .. song.id
        music:Play()
    end

    print("Now playing: " .. song.name)
end)

-- OWNER NAME TAG
local function addOwnerTag(player, character)
    if not isOwner(player) then return end

    local head = character:WaitForChild("Head")

    local tag = Instance.new("BillboardGui")
    tag.Name = "OwnerTag"
    tag.Size = UDim2.new(0, 180, 0, 45)
    tag.StudsOffset = Vector3.new(0, 3, 0)
    tag.AlwaysOnTop = true
    tag.Parent = head

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = "👑 OWNER"
    label.TextColor3 = Color3.fromRGB(255, 200, 40)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = tag
end

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        addOwnerTag(player, character)
    end)
end)

print("FIESTA MEXICANA DANCE FLOOR READY!")
