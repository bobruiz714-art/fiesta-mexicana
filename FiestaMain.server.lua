
-- FIESTA MEXICANA MAIN CONTROLLER
-- Place this Script in ServerScriptService.
-- Other scripts must also be installed separately.

local OWNER_USER_ID = 3790463902

local Players = game:GetService("Players")

local status = Instance.new("Folder")
status.Name = "FiestaMexicana"
status.Parent = game:GetService("ReplicatedStorage")

local ownerValue = Instance.new("IntValue")
ownerValue.Name = "OwnerUserId"
ownerValue.Value = OWNER_USER_ID
ownerValue.Parent = status

local version = Instance.new("StringValue")
version.Name = "Version"
version.Value = "1.0"
version.Parent = status

local function setupPlayer(player)
    player:SetAttribute(
        "IsFiestaOwner",
        player.UserId == OWNER_USER_ID
    )

    if player.UserId == OWNER_USER_ID then
        print(player.Name .. " joined as Fiesta Mexicana owner!")
    end
end

Players.PlayerAdded:Connect(setupPlayer)

for _, player in ipairs(Players:GetPlayers()) do
    setupPlayer(player)
end

print("================================")
print(" FIESTA MEXICANA MAIN CONTROLLER")
print(" Owner ID: " .. OWNER_USER_ID)
print(" Version: 1.0")
print("================================")
