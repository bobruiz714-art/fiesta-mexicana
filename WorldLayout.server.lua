
-- FIESTA MEXICANA MASTER WORLD LAYOUT
-- Place this Script in ServerScriptService.
-- Coordinates organize all major areas.

local folder = Instance.new("Folder")
folder.Name = "FiestaWorldLayout"
folder.Parent = workspace

local function createZone(name, position, size, color)
    local zone = Instance.new("Part")
    zone.Name = name
    zone.Position = position
    zone.Size = size
    zone.Anchored = true
    zone.Material = Enum.Material.SmoothPlastic
    zone.Color = color
    zone.Parent = folder
    return zone
end

-- Main building footprint
createZone(
    "MainBuildingFoundation",
    Vector3.new(0, -1, 0),
    Vector3.new(150, 2, 120),
    Color3.fromRGB(65, 45, 35)
)

-- Main dance floor
createZone(
    "MainDanceFloorZone",
    Vector3.new(0, 1, -15),
    Vector3.new(100, 1, 70),
    Color3.fromRGB(25, 15, 35)
)

-- DJ booth zone
createZone(
    "DJBoothZone",
    Vector3.new(0, 1, -48),
    Vector3.new(45, 1, 12),
    Color3.fromRGB(40, 20, 35)
)

-- VIP lounge zone
createZone(
    "VIPLoungeZone",
    Vector3.new(55, 1, -40),
    Vector3.new(35, 1, 35),
    Color3.fromRGB(30, 15, 30)
)

-- Food area
createZone(
    "FoodAreaZone",
    Vector3.new(-55, 1, 10),
    Vector3.new(45, 1, 50),
    Color3.fromRGB(90, 50, 25)
)

-- Entrance zone
createZone(
    "EntranceZone",
    Vector3.new(0, 1, 85),
    Vector3.new(70, 1, 35),
    Color3.fromRGB(70, 35, 30)
)

-- Outdoor patio
createZone(
    "OutdoorPatioZone",
    Vector3.new(0, 1, 160),
    Vector3.new(100, 1, 75),
    Color3.fromRGB(80, 60, 40)
)

-- Parking area
createZone(
    "ParkingZone",
    Vector3.new(0, 1, 220),
    Vector3.new(110, 1, 40),
    Color3.fromRGB(35, 35, 40)
)

print("Fiesta Mexicana world layout created!")
