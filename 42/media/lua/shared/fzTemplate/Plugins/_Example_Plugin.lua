-- Create a new FrameworkZ plugin
local WelcomePlugin = FrameworkZ.Plugins:CreatePlugin("WelcomePlugin")

-- Plugin metadata
WelcomePlugin.Meta.Author = "YourName"
WelcomePlugin.Meta.Description = "Welcomes new players and tracks login count"
WelcomePlugin.Meta.Version = "1.0.0"

-- Initialize plugin when loaded
function WelcomePlugin:Initialize()
    print("WelcomePlugin initialized!")
end

-- Hook: Called when a character loads
function WelcomePlugin:OnCharacterLoad(character)
    -- Track login count for this character
    local loginCount = character.CustomData.loginCount or 0
    print("THIS IS A TEST IS THIS FUNCTION WORKING??")
    character.CustomData.loginCount = loginCount + 1

    -- Welcome message based on login count
    if loginCount == 0 then
        character:GetIsoPlayer():Say("Welcome to the server, " .. character.Name .. "!")
    else
        character:GetIsoPlayer():Say("Welcome back! Login #" .. loginCount)
    end
end

-- Hook: Called when a character finishes loading
function WelcomePlugin:OnCharacterFinishedLoading(player, character)
    -- Give starter items to new characters
    if character.CustomData.loginCount == 1 then
        -- First time - give starter kit
        local isoPlayer = player:GetIsoPlayer()
        local inventory = isoPlayer:getInventory()
        inventory:AddItem("Base.Backpack")
        inventory:AddItem("Base.Bottle")
        inventory:AddItem("Base.Apple")

        isoPlayer:Say("You received a starter kit!")
    end
end

-- Register the plugin with FrameworkZ
FrameworkZ.Plugins:RegisterPlugin(WelcomePlugin)
