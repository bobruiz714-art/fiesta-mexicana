
-- FIESTA MEXICANA FOOD AREA
-- Place this Script in ServerScriptService.

local foodArea = Instance.new("Folder")
foodArea.Name = "FiestaFoodArea"
foodArea.Parent = workspace

local function makePart(name, size, position, color, material)
    local part = Instance.new("Part")
    part.Name = name
    part.Size = size
    part.Position = position
    part.Anchored = true
    part.Color = color
    part.Material = material or Enum.Material.SmoothPlastic
    part.Parent = foodArea
    return part
end

local function makeSign(text, position)
    local sign = makePart(
        "FoodSign",
        Vector3.new(18, 3, 0.5),
        position,
        Color3.fromRGB(30, 10, 10),
        Enum.Material.Neon
    )

    local gui = Instance.new("SurfaceGui")
    gui.Face = Enum.NormalId.Front
    gui.Parent = sign

    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 210, 0)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = gui
end

-- Taco counter
makePart(
    "TacoCounter",
    Vector3.new(24, 4, 6),
    Vector3.new(-45, 3, 0),
    Color3.fromRGB(100, 45, 20)
)

makePart(
    "TacoCounterTop",
    Vector3.new(25, 0.5, 7),
    Vector3.new(-45, 5.2, 0),
    Color3.fromRGB(255, 190, 70),
    Enum.Material.Marble
)

makeSign("TACOS MEXICANOS", Vector3.new(-45, 9, -3))

-- Burrito counter
makePart(
    "BurritoCounter",
    Vector3.new(20, 4, 6),
    Vector3.new(-45, 3, 17),
    Color3.fromRGB(40, 100, 45)
)

makeSign("BURRITOS", Vector3.new(-45, 9, 14))

-- Drink station
makePart(
    "DrinkCounter",
    Vector3.new(16, 4, 6),
    Vector3.new(-45, 3, 34),
    Color3.fromRGB(20, 60, 120)
)

makeSign("BEBIDAS", Vector3.new(-45, 9, 31))

-- Food interaction prompts
local function addFoodPrompt(part, foodName)
    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = "Order " .. foodName
    prompt.ObjectText = "Fiesta Mexicana"
    prompt.HoldDuration = 1
    prompt.Parent = part

    prompt.Triggered:Connect(function(player)
        print(player.Name .. " ordered " .. foodName)
    end)
end

addFoodPrompt(foodArea.TacoCounter, "Tacos")
addFoodPrompt(foodArea.BurritoCounter, "Burritos")
addFoodPrompt(foodArea.DrinkCounter, "Drinks")

-- Dining tables and chairs
for i = 1, 4 do
    local x = -15 + (i * 10)

    makePart(
        "DiningTable",
        Vector3.new(7, 1, 5),
        Vector3.new(x, 3, 25),
        Color3.fromRGB(120, 65, 30)
    )

    for side = -1, 1, 2 do
        local chair = makePart(
            "DiningChair",
            Vector3.new(2, 3, 2),
            Vector3.new(x, 2, 25 + (side * 4)),
            Color3.fromRGB(180, 30, 30)
        )
    end
end

print("Fiesta Mexicana food area loaded!")
