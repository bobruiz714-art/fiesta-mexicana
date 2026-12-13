
-- FIESTA MEXICANA GRAND ENTRANCE
-- Place this Script in ServerScriptService.

local folder = Instance.new("Folder")
folder.Name = "FiestaEntrance"
folder.Parent = workspace

local function part(name, size, position, color, material)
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

local red = Color3.fromRGB(190, 15, 35)
local green = Color3.fromRGB(0, 150, 70)
local gold = Color3.fromRGB(255, 190, 45)

-- Entrance platform
part("EntrancePlatform", Vector3.new(70, 1, 35),
    Vector3.new(0, 0, 75), Color3.fromRGB(35, 30, 30))

-- Red carpet
part("RedCarpet", Vector3.new(14, 0.2, 30),
    Vector3.new(0, 0.7, 76), red, Enum.Material.Fabric)

-- Entrance pillars
for _, x in ipairs({-25, 25}) do
    part("EntrancePillar", Vector3.new(5, 18, 5),
        Vector3.new(x, 9, 65), gold, Enum.Material.Marble)
end

-- Main sign
local sign = part("FiestaSign", Vector3.new(45, 9, 2),
    Vector3.new(0, 20, 65), Color3.fromRGB(20, 10, 10),
    Enum.Material.Metal)

local gui = Instance.new("SurfaceGui")
gui.Face = Enum.NormalId.Front
gui.Parent = sign

local label = Instance.new("TextLabel")
label.Size = UDim2.fromScale(1, 1)
label.BackgroundTransparency = 1
label.Text = "FIESTA MEXICANA"
label.TextColor3 = gold
label.TextScaled = true
label.Font = Enum.Font.GothamBlack
label.Parent = gui

-- Mexican flag-inspired decorations
for i, color in ipairs({green, Color3.new(1,1,1), red}) do
    part("EntranceDecoration", Vector3.new(8, 1, 1),
        Vector3.new(-12 + (i * 12), 14, 63), color, Enum.Material.Neon)
end

-- Security checkpoint
local desk = part("SecurityDesk", Vector3.new(8, 4, 4),
    Vector3.new(20, 2, 85), Color3.fromRGB(20, 20, 25))

local prompt = Instance.new("ProximityPrompt")
prompt.ActionText = "Check In"
prompt.ObjectText = "Fiesta Mexicana Entrance"
prompt.HoldDuration = 1
prompt.Parent = desk

prompt.Triggered:Connect(function(player)
    print(player.Name .. " checked in at Fiesta Mexicana!")
end)

-- Parking spaces
for i = 1, 6 do
    local x = -30 + (i * 10)

    part("ParkingSpace", Vector3.new(0.3, 0.1, 16),
        Vector3.new(x, 0.6, 105), Color3.fromRGB(255, 255, 255),
        Enum.Material.Neon)
end

-- Entrance lights
for _, x in ipairs({-20, 20}) do
    local lamp = part("EntranceLamp", Vector3.new(2, 2, 2),
        Vector3.new(x, 16, 62), gold, Enum.Material.Neon)

    local light = Instance.new("PointLight")
    light.Color = gold
    light.Brightness = 3
    light.Range = 35
    light.Parent = lamp
end

print("Fiesta Mexicana grand entrance loaded!")
