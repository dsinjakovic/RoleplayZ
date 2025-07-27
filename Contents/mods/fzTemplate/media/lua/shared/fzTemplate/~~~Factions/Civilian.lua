local FACTION = FrameworkZ.Factions:New("Civilian")

FACTION.description = "The normal civilians living a normal life."
FACTION.color = {r = 0.6, g = 0.5, b = 0.4, a = 1}
FACTION.logo = "media/textures/fz-faction-civilian.png"
FACTION.requiresWhitelist = false
FACTION.defaultItems = {
    ["Base.Suitcase"] = 1
}
FACTION.clothing = {
    head = {
        ["Base.Hat_Beany"] = "Beanie",
    },
    undershirt = {
        ["Base.Tshirt_WhiteLongSleeve"] = "Long Sleeve T-Shirt (White)"
    },
    overshirt = {
        ["Base.Shirt_Denim"] = "Denim Shirt"
    },
    pants = {
        ["Base.TrousersMesh_DenimLight"] = "Denim Jeans"
    },
    socks = {
        ["Base.Socks_Ankle"] = "Ankle Socks",
        ["Base.Socks_Long"] = "Long Socks"
    },
    shoes = {
        ["Base.Shoes_Black"] = "Black Shoes",
        ["Base.Shoes_Brown"] = "Brown Shoes"
    }
}

FACTION_CIVILIAN = FACTION:Initialize()
