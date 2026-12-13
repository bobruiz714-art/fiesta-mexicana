
-- FIESTA MEXICANA OUTDOOR PATIO
-- Place this Script in ServerScriptService.

local folder = Instance.new("Folder")
folder.Name = "FiestaOutdoorPatio"
folder.Parent = workspace

local function makePart(name, size, position, color, material)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.Position = position
    p.Anchored = true
    p.Color = color
    p.Material = material or Enum.Material.SmoothPlastic
    p.Parent = folder
    return p
end

local red = Color3.fromRGB(220, 25, 45)
local green = Color3.fromRGB(0, 170, 80)
local gold = Color3.fromRGB(255, 190, 50)
local blue = Color3.fromRGB(0, 150, 255)

-- Patio floor
makePart("PatioFloor", Vector3.new(100, 1, 75),
    Vector3.new(0, 0, 150), Color3.fromRGB(95, 65, 45),
    Enum.Material.Cobblestone)

-- Outdoor stage
makePart("OutdoorStage", Vector3.new(40, 3, 15),
    Vector3.new(0, 2, 125), Color3.fromRGB(25, 20, 30),
    Enum.Material.Metal)

makePart("StageBackWall", Vector3.new(40, 16, 2),
    Vector3.new(0, 11, 117), Color3.fromRGB(30, 10, 20))

-- Stage sign
local sign = makePart("PatioStageSign", Vector3.new(30, 6, 1),
    Vector3.new(0, 19, 116), Color3.fromRGB(30, 10, 20),
    Enum.Material.Neon)

local gui = Instance.new("SurfaceGui")
gui.Face = Enum.NormalId.Front
gui.Parent = sign

local text = Instance.new("TextLabel")
text.Size = UDim2.fromScale(1, 1)
text.BackgroundTransparency = 1
text.Text = "FIESTA LIVE"
text.TextColor3 = gold
text.TextScaled = true
text.Font = Enum.Font.GothamBlack
text.Parent = gui

-- Stage speakers
for _, x in ipairs({-24, 24}) do
    local speaker = makePart("PatioSpeaker",
        Vector3.new(6, 10, 5),
        Vector3.new(x, 7, 126),
        Color3.fromRGB(10, 10, 10),
        Enum.Material.Metal)

    local glow = makePart("SpeakerGlow",
        Vector3.new(3, 3, 0.3),
        Vector3.new(x, 7, 123),
        red, Enum.Material.Neon)
end

-- Outdoor tables
for i = 1, 6 do
    local x = -35 + (i * 12)

    makePart("PatioTable", Vector3.new(7, 1, 7),
        Vector3.new(x, 3, 165), gold, Enum.Material.Wood)

    for _, side in ipairs({-1, 1}) do
        makePart("PatioChair", Vector3.new(2, 3, 2),
            Vector3.new(x, 2, 165 + side * 5),
            red, Enum.Material.SmoothPlastic)
    end
end

-- Colorful papel picado decorations
for i = 1, 10 do
    local color = ({red, green, blue, gold})[(i - 1) % 4 + 1]

    makePart("PapelPicado",
        Vector3.new(5, 3, 0.3),
        Vector3.new(-45 + (i * 10), 17, 145),
        color, Enum.Material.Neon)
end

-- String light bulbs
for i = 1, 12 do
    local bulb = makePart("PatioStringLight",
        Vector3.new(1, 1, 1),
        Vector3.new(-45 + (i * 8), 22, 175),
        gold, Enum.Material.Neon)

    local light = Instance.new("PointLight")
    light.Color = gold
    light.Brightness = 1.5
    light.Range = 12
    light.Parent = bulb
end

-- Photo spot
local photoSign = makePart("PhotoSpot",
    Vector3.new(20, 10, 1),
    Vector3.new(35, 6, 185),
    red, Enum.Material.Neon)

local photoGui = Instance.new("SurfaceGui")
photoGui.Face = Enum.NormalId.Front
photoGui.Parent = photoSign

local photoText = Instance.new("TextLabel")
photoText.Size = UDim2.fromScale(1, 1)
photoText.BackgroundTransparency = 1
photoText.Text = "FIESTA PHOTO SPOT"
photoText.TextColor3 = gold
photoText.TextScaled = true
photoText.Font = Enum.Font.GothamBlack
photoText.Parent = photoGui

print("Fiesta Mexicana outdoor patio loaded!")
