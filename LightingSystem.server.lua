
-- FIESTA MEXICANA LIGHTING SYSTEM
-- Place this Script in ServerScriptService.

local Players = game:GetService("Players")
local OWNER_USER_ID = 3790463902

local colors = {
    Color3.fromRGB(255, 0, 50),
    Color3.fromRGB(0, 255, 100),
    Color3.fromRGB(0, 150, 255),
    Color3.fromRGB(180, 0, 255),
    Color3.fromRGB(255, 180, 0)
}

local colorIndex = 1
local lightsOn = true

-- Create stage spotlights
for i = 1, 6 do
    local lightPart = Instance.new("Part")
    lightPart.Name = "FiestaSpotlight"
    lightPart.Size = Vector3.new(2, 2, 2)
    lightPart.Position = Vector3.new((i - 3.5) * 12, 15, -30)
    lightPart.Anchored = true
    lightPart.Material = Enum.Material.Neon
    lightPart.Color = colors[i % #colors + 1]
    lightPart.Parent = workspace

    local spotlight = Instance.new("SpotLight")
    spotlight.Brightness = 5
    spotlight.Range = 60
    spotlight.Angle = 80
    spotlight.Face = Enum.NormalId.Bottom
    spotlight.Color = lightPart.Color
    spotlight.Parent = lightPart

    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = "Change Light Color"
    prompt.ObjectText = "Fiesta Lighting"
    prompt.Parent = lightPart

    prompt.Triggered:Connect(function(player)
        if player.UserId ~= OWNER_USER_ID then return end

        colorIndex = (colorIndex % #colors) + 1
        lightPart.Color = colors[colorIndex]
        spotlight.Color = colors[colorIndex]
    end)
end

-- Main lighting control
local control = Instance.new("Part")
control.Name = "LightingControlPanel"
control.Size = Vector3.new(5, 4, 2)
control.Position = Vector3.new(25, 3, -35)
control.Anchored = true
control.Material = Enum.Material.Neon
control.Color = Color3.fromRGB(255, 0, 80)
control.Parent = workspace

local togglePrompt = Instance.new("ProximityPrompt")
togglePrompt.ActionText = "Toggle All Lights"
togglePrompt.ObjectText = "Owner Light Controls"
togglePrompt.Parent = control

togglePrompt.Triggered:Connect(function(player)
    if player.UserId ~= OWNER_USER_ID then return end

    lightsOn = not lightsOn

    for _, item in ipairs(workspace:GetDescendants()) do
        if item:IsA("SpotLight") and item.Parent.Name == "FiestaSpotlight" then
            item.Enabled = lightsOn
        end
    end
end)

print("Fiesta Mexicana lighting system loaded!")
