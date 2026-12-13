
-- FIESTA MEXICANA - DJ BOOTH
-- Put this Script in ServerScriptService in Roblox Studio.

local OWNER_USER_ID = 3790463902

local booth = Instance.new("Part")
booth.Name = "FiestaDJBooth"
booth.Size = Vector3.new(24, 5, 6)
booth.Position = Vector3.new(0, 4, -45)
booth.Anchored = true
booth.Material = Enum.Material.Metal
booth.Color = Color3.fromRGB(20, 20, 25)
booth.Parent = workspace

local neon = Instance.new("Part")
neon.Name = "DJNeonTrim"
neon.Size = Vector3.new(24, 0.3, 0.4)
neon.Position = booth.Position + Vector3.new(0, 2.5, -3.1)
neon.Anchored = true
neon.Material = Enum.Material.Neon
neon.Color = Color3.fromRGB(255, 0, 70)
neon.Parent = workspace

local function createSpeaker(position)
    local speaker = Instance.new("Part")
    speaker.Name = "FiestaSpeaker"
    speaker.Size = Vector3.new(5, 9, 4)
    speaker.Position = position
    speaker.Anchored = true
    speaker.Material = Enum.Material.Metal
    speaker.Color = Color3.fromRGB(10, 10, 10)
    speaker.Parent = workspace

    local woofer = Instance.new("Part")
    woofer.Shape = Enum.PartType.Cylinder
    woofer.Size = Vector3.new(0.5, 3, 3)
    woofer.CFrame = CFrame.new(position + Vector3.new(0, 0, -2.1))
    woofer.Anchored = true
    woofer.Material = Enum.Material.Neon
    woofer.Color = Color3.fromRGB(0, 200, 255)
    woofer.Parent = workspace
end

createSpeaker(Vector3.new(-17, 5, -45))
createSpeaker(Vector3.new(17, 5, -45))

local prompt = Instance.new("ProximityPrompt")
prompt.ActionText = "Open DJ Controls"
prompt.ObjectText = "Fiesta Mexicana DJ"
prompt.HoldDuration = 0
prompt.Parent = booth

local sound = Instance.new("Sound")
sound.Name = "FiestaMusic"
sound.Volume = 0.5
sound.Looped = true
sound.Parent = workspace

-- Add audio IDs you have permission to use.
local songs = {
    {name = "Banda", id = ""},
    {name = "Cumbia", id = ""},
    {name = "Norteno", id = ""},
    {name = "Mariachi", id = ""},
    {name = "Regional Mexican", id = ""}
}

local songIndex = 1

local function playSong()
    local song = songs[songIndex]

    if song.id == "" then
        warn("Add an approved Roblox audio ID for " .. song.name)
        return
    end

    sound:Stop()
    sound.SoundId = "rbxassetid://" .. song.id
    sound:Play()
end

prompt.Triggered:Connect(function(player)
    if player.UserId ~= OWNER_USER_ID then
        return
    end

    songIndex = (songIndex % #songs) + 1
    playSong()
    print("DJ selected: " .. songs[songIndex].name)
end)

print("Fiesta Mexicana DJ Booth loaded!")
