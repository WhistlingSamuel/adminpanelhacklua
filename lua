-- Script Path: game:GetService("ReplicatedStorage").Shared.Config
-- Took 0.37s to decompile.

local v_u_1 = {
    ["CreatureWord"] = "Sea Beast",
    ["CreatureWordPlural"] = "Sea Beasts",
    ["Biomes"] = {
        {
            ["Id"] = "Pond",
            ["Name"] = "Pond",
            ["Area"] = "Grassland",
            ["Color"] = nil,
            ["Icon"] = "\240\159\140\191",
            ["Title"] = "Pond Keeper",
            ["Color"] = Color3.fromRGB(110, 230, 120)
        },
        {
            ["Id"] = "Savanna",
            ["Name"] = "Savanna Watering Hole",
            ["Area"] = "Savanna",
            ["Color"] = nil,
            ["Icon"] = "\240\159\166\147",
            ["Title"] = "Savanna Tamer",
            ["Color"] = Color3.fromRGB(240, 195, 90)
        },
        {
            ["Id"] = "Jungle",
            ["Name"] = "Jungle River",
            ["Area"] = "Jungle",
            ["Color"] = nil,
            ["Icon"] = "\240\159\140\180",
            ["Title"] = "Jungle Ranger",
            ["Color"] = Color3.fromRGB(80, 210, 90)
        },
        {
            ["Id"] = "Reef",
            ["Name"] = "Coral Reef",
            ["Area"] = "Aquatic",
            ["Color"] = nil,
            ["Icon"] = "\240\159\144\154",
            ["Title"] = "Reef Diver",
            ["Color"] = Color3.fromRGB(90, 220, 255)
        },
        {
            ["Id"] = "Oasis",
            ["Name"] = "Desert Oasis",
            ["Area"] = "Desert",
            ["Color"] = nil,
            ["Icon"] = "\240\159\140\181",
            ["Title"] = "Desert Nomad",
            ["Color"] = Color3.fromRGB(255, 205, 90)
        },
        {
            ["Id"] = "Frozen",
            ["Name"] = "Frozen Lake",
            ["Area"] = "Model",
            ["Color"] = nil,
            ["Icon"] = "\226\157\132\239\184\143",
            ["Title"] = "Ice Fisher",
            ["Color"] = Color3.fromRGB(170, 225, 255)
        },
        {
            ["Id"] = "Neon",
            ["Name"] = "Neon Pool",
            ["Area"] = "Arcade",
            ["Color"] = nil,
            ["Icon"] = "\226\156\168",
            ["Title"] = "Neon Legend",
            ["Color"] = Color3.fromRGB(230, 110, 255)
        },
        {
            ["Id"] = "Lava",
            ["Name"] = "Lava Lake",
            ["Area"] = "Magma",
            ["Color"] = nil,
            ["Icon"] = "\240\159\148\165",
            ["Title"] = "Lava Lord",
            ["Color"] = Color3.fromRGB(255, 120, 40)
        },
        {
            ["Id"] = "Cyber",
            ["Name"] = "Cyber Sea",
            ["Area"] = "Cyberware",
            ["Color"] = nil,
            ["Icon"] = "\240\159\146\190",
            ["Title"] = "Cyber Hacker",
            ["Color"] = Color3.fromRGB(80, 230, 255)
        },
        {
            ["Id"] = "Prehistoric",
            ["Name"] = "Prehistoric Swamp",
            ["Area"] = "Prehistoric",
            ["Color"] = nil,
            ["Icon"] = "\240\159\166\150",
            ["Title"] = "Dino Hunter",
            ["Color"] = Color3.fromRGB(150, 210, 80)
        },
        {
            ["Id"] = "Lagoon",
            ["Name"] = "Mythic Lagoon",
            ["Area"] = "Lagoon",
            ["Color"] = nil,
            ["Icon"] = "\240\159\166\132",
            ["Title"] = "Myth Seeker",
            ["Color"] = Color3.fromRGB(255, 150, 235)
        },
        {
            ["Id"] = "Shadow",
            ["Name"] = "Shadow Depths",
            ["Area"] = "Shadow",
            ["Color"] = nil,
            ["Icon"] = "\240\159\140\145",
            ["Title"] = "Shadow Stalker",
            ["Color"] = Color3.fromRGB(170, 100, 255)
        },
        {
            ["Id"] = "Abyss",
            ["Name"] = "The Abyss",
            ["Area"] = "Abyss",
            ["Color"] = nil,
            ["Icon"] = "\240\159\166\145",
            ["Title"] = "Abyss Walker",
            ["Color"] = Color3.fromRGB(70, 150, 255)
        },
        {
            ["Id"] = "Celestial",
            ["Name"] = "Celestial Heaven",
            ["Area"] = "Celestial",
            ["Color"] = nil,
            ["Icon"] = "\226\152\129\239\184\143",
            ["Title"] = "Heaven\'s Angel",
            ["Color"] = Color3.fromRGB(255, 228, 140)
        },
        {
            ["Id"] = "Cosmic",
            ["Name"] = "Cosmic Sea",
            ["Area"] = "Cosmic",
            ["Color"] = nil,
            ["Icon"] = "\240\159\140\140",
            ["Title"] = "Cosmic Overlord",
            ["Color"] = Color3.fromRGB(165, 120, 255)
        }
    },
    ["BiomeBanners"] = {
        ["Pond"] = 87398867614448,
        ["Savanna"] = 129118390893358,
        ["Jungle"] = 84094145736597,
        ["Reef"] = 102252023609464,
        ["Oasis"] = 106896462575763,
        ["Frozen"] = 98721162503874,
        ["Neon"] = 126222289288283,
        ["Lava"] = 105178241254219,
        ["Cyber"] = 118460100181045,
        ["Prehistoric"] = 102904685459189,
        ["Lagoon"] = 117441847704598,
        ["Shadow"] = 95375589869123,
        ["Abyss"] = 137352378140058,
        ["Celestial"] = 121805827827237,
        ["Cosmic"] = 77158109865728,
        ["Titan"] = 121717166350675,
        ["Atlantis"] = 116180486031047,
        ["Anomaly"] = 114083549553586,
        ["LaneLegends"] = 128896698450794,
        ["PhantomHarbor"] = nil,
        ["DrownedArmada"] = nil,
        ["SirenIsles"] = nil,
        ["ThroneDeep"] = nil
    },
    ["LegendCoinImage"] = nil,
    ["BiomeLengths"] = {
        165,
        180,
        196,
        213,
        232,
        253,
        276,
        300,
        327,
        357,
        389,
        423,
        461,
        502,
        548
    },
    ["LedgeX"] = -117.2,
    ["LaneDrop"] = 16
}
v_u_1.WaterY = 81.9 - v_u_1.LaneDrop + 2.5
v_u_1.LaneZ0 = 1.1
v_u_1.LaneZ1 = 77.6
v_u_1.CastLineX = v_u_1.LedgeX - 12
v_u_1.CastZ0 = -6.8
v_u_1.CastZ1 = 85.5
v_u_1.Rarities = {
    {
        ["Id"] = "Common",
        ["OneIn"] = 1,
        ["ShowOneIn"] = 1,
        ["Mult"] = 1,
        ["Color"] = nil,
        ["Shadow"] = 3,
        ["Color"] = Color3.fromRGB(205, 205, 205)
    },
    {
        ["Id"] = "Uncommon",
        ["OneIn"] = 2.5,
        ["ShowOneIn"] = 3,
        ["Mult"] = 2,
        ["Color"] = nil,
        ["Shadow"] = 4,
        ["Color"] = Color3.fromRGB(110, 230, 100)
    },
    {
        ["Id"] = "Rare",
        ["OneIn"] = 4.5,
        ["ShowOneIn"] = 10,
        ["Mult"] = 4,
        ["Color"] = nil,
        ["Shadow"] = 6,
        ["Color"] = Color3.fromRGB(80, 170, 255)
    },
    {
        ["Id"] = "Epic",
        ["OneIn"] = 12,
        ["ShowOneIn"] = 40,
        ["Mult"] = 10,
        ["Color"] = nil,
        ["Shadow"] = 8,
        ["Rainbow"] = true,
        ["Color"] = Color3.fromRGB(190, 90, 255)
    },
    {
        ["Id"] = "Legendary",
        ["OneIn"] = 40,
        ["ShowOneIn"] = 200,
        ["Mult"] = 30,
        ["Color"] = nil,
        ["Shadow"] = 12,
        ["Rainbow"] = true,
        ["Color"] = Color3.fromRGB(255, 190, 40)
    },
    {
        ["Id"] = "Mythic",
        ["OneIn"] = 600,
        ["ShowOneIn"] = 1000,
        ["Mult"] = 120,
        ["Color"] = nil,
        ["Shadow"] = 16,
        ["Rainbow"] = true,
        ["Color"] = Color3.fromRGB(255, 70, 110)
    },
    {
        ["Id"] = "Secret",
        ["OneIn"] = 12000,
        ["ShowOneIn"] = 15000,
        ["Mult"] = 500,
        ["Color"] = nil,
        ["Shadow"] = 20,
        ["Rainbow"] = true,
        ["Color"] = Color3.fromRGB(255, 45, 45)
    }
}
v_u_1.TierChanceCap = 0.6
v_u_1.HarderBy = 1.5
v_u_1.HarderShown = {
    ["Divine"] = true,
    ["Godly"] = true,
    ["Eternal"] = true,
    ["Anomaly"] = true
}
v_u_1.Pity = {
    {
        ["Rarity"] = "Rare",
        ["Start"] = 8,
        ["Full"] = 20,
        ["Max"] = 2
    },
    {
        ["Rarity"] = "Epic",
        ["Start"] = 25,
        ["Full"] = 60,
        ["Max"] = 3
    },
    {
        ["Rarity"] = "Legendary",
        ["Start"] = 60,
        ["Full"] = 150,
        ["Max"] = 4
    },
    {
        ["Rarity"] = "Mythic",
        ["Guarantee"] = 80
    },
    {
        ["Rarity"] = "Secret",
        ["Guarantee"] = 250
    }
}
v_u_1.Beasts = {
    {
        ["Id"] = "Duck",
        ["Biome"] = "Pond",
        ["Rarity"] = "Common"
    },
    {
        ["Id"] = "Goldfish",
        ["Biome"] = "Pond",
        ["Rarity"] = "Uncommon"
    },
    {
        ["Id"] = "Frog",
        ["Biome"] = "Pond",
        ["Rarity"] = "Rare"
    },
    {
        ["Id"] = "Turtle",
        ["Biome"] = "Pond",
        ["Rarity"] = "Epic"
    },
    {
        ["Id"] = "Otter",
        ["Biome"] = "Pond",
        ["Rarity"] = "Legendary"
    },
    {
        ["Id"] = "RoyalSwan",
        ["Name"] = "Royal Swan",
        ["Biome"] = "Pond",
        ["Rarity"] = "Mythic"
    },
    {
        ["Id"] = "LochNessMonster",
        ["Name"] = "Loch Ness Monster",
        ["Biome"] = "Pond",
        ["Rarity"] = "Secret"
    },
    {
        ["Id"] = "Zebra",
        ["Biome"] = "Savanna",
        ["Rarity"] = "Common"
    },
    {
        ["Id"] = "Flamingo",
        ["Biome"] = "Savanna",
        ["Rarity"] = "Uncommon"
    },
    {
        ["Id"] = "Hippo",
        ["Biome"] = "Savanna",
        ["Rarity"] = "Rare"
    },
    {
        ["Id"] = "Rhino",
        ["Biome"] = "Savanna",
        ["Rarity"] = "Epic"
    },
    {
        ["Id"] = "Giraffe",
        ["Biome"] = "Savanna",
        ["Rarity"] = "Legendary"
    },
    {
        ["Id"] = "Elephant",
        ["Biome"] = "Savanna",
        ["Rarity"] = "Mythic"
    },
    {
        ["Id"] = "Lion",
        ["Biome"] = "Savanna",
        ["Rarity"] = "Secret"
    },
    {
        ["Id"] = "Lanternfrog",
        ["Biome"] = "Jungle",
        ["Rarity"] = "Common"
    },
    {
        ["Id"] = "Vinesnake",
        ["Biome"] = "Jungle",
        ["Rarity"] = "Uncommon"
    },
    {
        ["Id"] = "Mossback",
        ["Biome"] = "Jungle",
        ["Rarity"] = "Rare"
    },
    {
        ["Id"] = "Capybara",
        ["Biome"] = "Jungle",
        ["Rarity"] = "Epic"
    },
    {
        ["Id"] = "Jaguar",
        ["Biome"] = "Jungle",
        ["Rarity"] = "Legendary"
    },
    {
        ["Id"] = "Crocodile",
        ["Biome"] = "Jungle",
        ["Rarity"] = "Mythic"
    },
    {
        ["Id"] = "Quetzalcoatl",
        ["Biome"] = "Jungle",
        ["Rarity"] = "Secret",
        ["From"] = "Air"
    },
    {
        ["Id"] = "Shellsnap",
        ["Biome"] = "Reef",
        ["Rarity"] = "Common"
    },
    {
        ["Id"] = "Coralhorse",
        ["Biome"] = "Reef",
        ["Rarity"] = "Uncommon"
    },
    {
        ["Id"] = "Clownfish",
        ["Biome"] = "Reef",
        ["Rarity"] = "Rare"
    },
    {
        ["Id"] = "Dolphin",
        ["Biome"] = "Reef",
        ["Rarity"] = "Epic"
    },
    {
        ["Id"] = "Leviawhale",
        ["Biome"] = "Reef",
        ["Rarity"] = "Legendary"
    },
    {
        ["Id"] = "GreatWhiteShark",
        ["Name"] = "Great White Shark",
        ["Biome"] = "Reef",
        ["Rarity"] = "Mythic"
    },
    {
        ["Id"] = "SeaDragon",
        ["Name"] = "Sea Dragon",
        ["Biome"] = "Reef",
        ["Rarity"] = "Secret"
    },
    {
        ["Id"] = "Gemshell",
        ["Biome"] = "Oasis",
        ["Rarity"] = "Common"
    },
    {
        ["Id"] = "FennecFox",
        ["Name"] = "Fennec Fox",
        ["Biome"] = "Oasis",
        ["Rarity"] = "Uncommon"
    },
    {
        ["Id"] = "Moonturtle",
        ["Biome"] = "Oasis",
        ["Rarity"] = "Rare"
    },
    {
        ["Id"] = "Camel",
        ["Biome"] = "Oasis",
        ["Rarity"] = "Epic"
    },
    {
        ["Id"] = "KingCobra",
        ["Name"] = "King Cobra",
        ["Biome"] = "Oasis",
        ["Rarity"] = "Legendary"
    },
    {
        ["Id"] = "ScorpionKing",
        ["Name"] = "Scorpion King",
        ["Biome"] = "Oasis",
        ["Rarity"] = "Mythic"
    },
    {
        ["Id"] = "Sphinx",
        ["Biome"] = "Oasis",
        ["Rarity"] = "Secret"
    },
    {
        ["Id"] = "Pengloo",
        ["Biome"] = "Frozen",
        ["Rarity"] = "Common"
    },
    {
        ["Id"] = "Halopup",
        ["Biome"] = "Frozen",
        ["Rarity"] = "Uncommon"
    },
    {
        ["Id"] = "Walrus",
        ["Biome"] = "Frozen",
        ["Rarity"] = "Rare"
    },
    {
        ["Id"] = "Narwhalo",
        ["Biome"] = "Frozen",
        ["Rarity"] = "Epic"
    },
    {
        ["Id"] = "PolarBear",
        ["Name"] = "Polar Bear",
        ["Biome"] = "Frozen",
        ["Rarity"] = "Legendary"
    },
    {
        ["Id"] = "WoollyMammoth",
        ["Name"] = "Woolly Mammoth",
        ["Biome"] = "Frozen",
        ["Rarity"] = "Mythic"
    },
    {
        ["Id"] = "Yeti",
        ["Biome"] = "Frozen",
        ["Rarity"] = "Secret"
    },
    {
        ["Id"] = "Glowsnail",
        ["Biome"] = "Neon",
        ["Rarity"] = "Common"
    },
    {
        ["Id"] = "PixelGoldfish",
        ["Name"] = "Pixel Goldfish",
        ["Biome"] = "Neon",
        ["Rarity"] = "Uncommon"
    },
    {
        ["Id"] = "Moonjelly",
        ["Biome"] = "Neon",
        ["Rarity"] = "Rare"
    },
    {
        ["Id"] = "NeonAxolotl",
        ["Name"] = "Neon Axolotl",
        ["Biome"] = "Neon",
        ["Rarity"] = "Epic"
    },
    {
        ["Id"] = "DiscoShark",
        ["Name"] = "Disco Shark",
        ["Biome"] = "Neon",
        ["Rarity"] = "Legendary"
    },
    {
        ["Id"] = "NeonTiger",
        ["Name"] = "Neon Tiger",
        ["Biome"] = "Neon",
        ["Rarity"] = "Mythic"
    },
    {
        ["Id"] = "JackpotOctopus",
        ["Name"] = "Jackpot Octopus",
        ["Biome"] = "Neon",
        ["Rarity"] = "Secret"
    },
    {
        ["Id"] = "LavaNewt",
        ["Biome"] = "Lava",
        ["Rarity"] = "Common"
    },
    {
        ["Id"] = "Magmajaw",
        ["Biome"] = "Lava",
        ["Rarity"] = "Uncommon"
    },
    {
        ["Id"] = "EmberCrab",
        ["Name"] = "Ember Crab",
        ["Biome"] = "Lava",
        ["Rarity"] = "Rare"
    },
    {
        ["Id"] = "Hellhound",
        ["Biome"] = "Lava",
        ["Rarity"] = "Epic"
    },
    {
        ["Id"] = "FireDragon",
        ["Name"] = "Fire Dragon",
        ["Biome"] = "Lava",
        ["Rarity"] = "Legendary",
        ["From"] = "Air"
    },
    {
        ["Id"] = "Hydrax",
        ["Biome"] = "Lava",
        ["Rarity"] = "Mythic"
    },
    {
        ["Id"] = "Phoenix",
        ["Biome"] = "Lava",
        ["Rarity"] = "Secret",
        ["From"] = "Air"
    },
    {
        ["Id"] = "Glowray",
        ["Biome"] = "Cyber",
        ["Rarity"] = "Common"
    },
    {
        ["Id"] = "RoboFish",
        ["Name"] = "Robo Fish",
        ["Biome"] = "Cyber",
        ["Rarity"] = "Uncommon"
    },
    {
        ["Id"] = "CyberCatfish",
        ["Name"] = "Cyber Catfish",
        ["Biome"] = "Cyber",
        ["Rarity"] = "Rare"
    },
    {
        ["Id"] = "Skyeel",
        ["Biome"] = "Cyber",
        ["Rarity"] = "Epic"
    },
    {
        ["Id"] = "MechaWolf",
        ["Name"] = "Mecha Wolf",
        ["Biome"] = "Cyber",
        ["Rarity"] = "Legendary"
    },
    {
        ["Id"] = "RoboGorilla",
        ["Name"] = "Robo Gorilla",
        ["Biome"] = "Cyber",
        ["Rarity"] = "Mythic"
    },
    {
        ["Id"] = "MechaKaiju",
        ["Name"] = "Mecha Kaiju",
        ["Biome"] = "Cyber",
        ["Rarity"] = "Secret"
    },
    {
        ["Id"] = "Raptor",
        ["Biome"] = "Prehistoric",
        ["Rarity"] = "Common",
        ["From"] = "Land"
    },
    {
        ["Id"] = "Stegosaurus",
        ["Biome"] = "Prehistoric",
        ["Rarity"] = "Uncommon",
        ["From"] = "Land"
    },
    {
        ["Id"] = "Triceratops",
        ["Biome"] = "Prehistoric",
        ["Rarity"] = "Rare",
        ["From"] = "Land"
    },
    {
        ["Id"] = "Brachiosaurus",
        ["Biome"] = "Prehistoric",
        ["Rarity"] = "Epic",
        ["From"] = "Land"
    },
    {
        ["Id"] = "Spinosaurus",
        ["Biome"] = "Prehistoric",
        ["Rarity"] = "Legendary",
        ["From"] = "Land"
    },
    {
        ["Id"] = "TRex",
        ["Name"] = "T-Rex",
        ["Biome"] = "Prehistoric",
        ["Rarity"] = "Mythic",
        ["From"] = "Land"
    },
    {
        ["Id"] = "Pterodactyl",
        ["Biome"] = "Prehistoric",
        ["Rarity"] = "Secret",
        ["From"] = "Air"
    },
    {
        ["Id"] = "Lunalotl",
        ["Biome"] = "Lagoon",
        ["Rarity"] = "Common"
    },
    {
        ["Id"] = "Unicorn",
        ["Biome"] = "Lagoon",
        ["Rarity"] = "Uncommon"
    },
    {
        ["Id"] = "Pegasus",
        ["Biome"] = "Lagoon",
        ["Rarity"] = "Rare",
        ["From"] = "Air"
    },
    {
        ["Id"] = "Griffin",
        ["Biome"] = "Lagoon",
        ["Rarity"] = "Epic",
        ["From"] = "Air"
    },
    {
        ["Id"] = "Kitsune",
        ["Biome"] = "Lagoon",
        ["Rarity"] = "Legendary"
    },
    {
        ["Id"] = "Thunderbird",
        ["Biome"] = "Lagoon",
        ["Rarity"] = "Mythic",
        ["From"] = "Air"
    },
    {
        ["Id"] = "RainbowDragon",
        ["Name"] = "Rainbow Dragon",
        ["Biome"] = "Lagoon",
        ["Rarity"] = "Secret",
        ["From"] = "Air"
    },
    {
        ["Id"] = "ShadowFish",
        ["Name"] = "Shadow Fish",
        ["Biome"] = "Shadow",
        ["Rarity"] = "Common"
    },
    {
        ["Id"] = "GhostJellyfish",
        ["Name"] = "Ghost Jellyfish",
        ["Biome"] = "Shadow",
        ["Rarity"] = "Uncommon"
    },
    {
        ["Id"] = "VampireBat",
        ["Name"] = "Vampire Bat",
        ["Biome"] = "Shadow",
        ["Rarity"] = "Rare",
        ["From"] = "Air"
    },
    {
        ["Id"] = "PhantomEel",
        ["Name"] = "Phantom Eel",
        ["Biome"] = "Shadow",
        ["Rarity"] = "Epic"
    },
    {
        ["Id"] = "Nightmare",
        ["Biome"] = "Shadow",
        ["Rarity"] = "Legendary"
    },
    {
        ["Id"] = "Cerberus",
        ["Biome"] = "Shadow",
        ["Rarity"] = "Mythic"
    },
    {
        ["Id"] = "ShadowDemon",
        ["Name"] = "Shadow Demon",
        ["Biome"] = "Shadow",
        ["Rarity"] = "Secret"
    },
    {
        ["Id"] = "Anglerfish",
        ["Biome"] = "Abyss",
        ["Rarity"] = "Common"
    },
    {
        ["Id"] = "HammerheadShark",
        ["Name"] = "Hammerhead Shark",
        ["Biome"] = "Abyss",
        ["Rarity"] = "Uncommon"
    },
    {
        ["Id"] = "GiantSquid",
        ["Name"] = "Giant Squid",
        ["Biome"] = "Abyss",
        ["Rarity"] = "Rare"
    },
    {
        ["Id"] = "Orca",
        ["Biome"] = "Abyss",
        ["Rarity"] = "Epic"
    },
    {
        ["Id"] = "BlueWhale",
        ["Name"] = "Blue Whale",
        ["Biome"] = "Abyss",
        ["Rarity"] = "Legendary"
    },
    {
        ["Id"] = "Megalodon",
        ["Biome"] = "Abyss",
        ["Rarity"] = "Mythic"
    },
    {
        ["Id"] = "Kraken",
        ["Biome"] = "Abyss",
        ["Rarity"] = "Secret"
    },
    {
        ["Id"] = "CloudPuffer",
        ["Name"] = "Cloud Puffer",
        ["Biome"] = "Celestial",
        ["Rarity"] = "Common"
    },
    {
        ["Id"] = "SkyKoi",
        ["Name"] = "Sky Koi",
        ["Biome"] = "Celestial",
        ["Rarity"] = "Uncommon"
    },
    {
        ["Id"] = "Angelfish",
        ["Biome"] = "Celestial",
        ["Rarity"] = "Rare"
    },
    {
        ["Id"] = "HaloOwl",
        ["Name"] = "Halo Owl",
        ["Biome"] = "Celestial",
        ["Rarity"] = "Epic",
        ["From"] = "Air"
    },
    {
        ["Id"] = "GoldenStag",
        ["Name"] = "Golden Stag",
        ["Biome"] = "Celestial",
        ["Rarity"] = "Legendary"
    },
    {
        ["Id"] = "TempleTortoise",
        ["Name"] = "Temple Tortoise",
        ["Biome"] = "Celestial",
        ["Rarity"] = "Mythic"
    },
    {
        ["Id"] = "SeraphSerpent",
        ["Name"] = "Seraph Serpent",
        ["Biome"] = "Celestial",
        ["Rarity"] = "Secret",
        ["From"] = "Air"
    },
    {
        ["Id"] = "CometGuppy",
        ["Name"] = "Comet Guppy",
        ["Biome"] = "Cosmic",
        ["Rarity"] = "Common"
    },
    {
        ["Id"] = "AstroBunny",
        ["Name"] = "Astro Bunny",
        ["Biome"] = "Cosmic",
        ["Rarity"] = "Uncommon"
    },
    {
        ["Id"] = "Starfish",
        ["Biome"] = "Cosmic",
        ["Rarity"] = "Rare"
    },
    {
        ["Id"] = "NebulaRay",
        ["Name"] = "Nebula Ray",
        ["Biome"] = "Cosmic",
        ["Rarity"] = "Epic"
    },
    {
        ["Id"] = "GalaxyWhale",
        ["Name"] = "Galaxy Whale",
        ["Biome"] = "Cosmic",
        ["Rarity"] = "Legendary"
    },
    {
        ["Id"] = "UFOSquid",
        ["Name"] = "UFO Squid",
        ["Biome"] = "Cosmic",
        ["Rarity"] = "Mythic"
    },
    {
        ["Id"] = "StarDevourer",
        ["Name"] = "Star Devourer",
        ["Biome"] = "Cosmic",
        ["Rarity"] = "Secret"
    }
}
v_u_1.ExclusiveBeasts = {
    {
        ["Id"] = "PearlTurtle",
        ["Name"] = "Pearl Turtle",
        ["Rarity"] = "Rare",
        ["Biome"] = "Reef",
        ["FloorOf"] = "Savanna",
        ["BestTimes"] = 1.5,
        ["Scale"] = 1.5
    },
    {
        ["Id"] = "CrystalSeahorse",
        ["Name"] = "Crystal Seahorse",
        ["Rarity"] = "Epic",
        ["Biome"] = "Reef",
        ["FloorOf"] = "Savanna",
        ["BestTimes"] = 2.5,
        ["Scale"] = 1.5
    },
    {
        ["Id"] = "MysticManta",
        ["Name"] = "Mystic Manta",
        ["Rarity"] = "Legendary",
        ["Biome"] = "Reef",
        ["FloorOf"] = "Savanna",
        ["BestTimes"] = 3.5,
        ["Scale"] = 1.3
    },
    {
        ["Id"] = "MoonlightWhale",
        ["Name"] = "Moonlight Whale",
        ["Rarity"] = "Mythic",
        ["Biome"] = "Reef",
        ["FloorOf"] = "Savanna",
        ["BestTimes"] = 5.5,
        ["Scale"] = 1.2
    },
    {
        ["Id"] = "AuroraSerpent",
        ["Name"] = "Aurora Serpent",
        ["Rarity"] = "Secret",
        ["Biome"] = "Reef",
        ["FloorOf"] = "Savanna",
        ["BestTimes"] = 12,
        ["Scale"] = 1.5
    },
    {
        ["Id"] = "Leviathan",
        ["Name"] = "Leviathan",
        ["Rarity"] = "Secret",
        ["Biome"] = "Reef",
        ["FloorOf"] = "Savanna",
        ["BestTimes"] = 8,
        ["Scale"] = 0.75,
        ["Lane"] = true
    },
    {
        ["Id"] = "SeaKing",
        ["Name"] = "Sea King",
        ["Rarity"] = "Secret",
        ["Label"] = "Eternal",
        ["Biome"] = "Reef",
        ["FloorOf"] = "Savanna",
        ["BestTimes"] = 10,
        ["Scale"] = 0.75,
        ["Lane"] = true,
        ["Treasury"] = true
    },
    {
        ["Id"] = "AnomalyLeviathan",
        ["Name"] = "Anomaly Leviathan",
        ["Rarity"] = "Secret",
        ["Label"] = "Anomaly",
        ["Biome"] = "Reef",
        ["FloorOf"] = "Savanna",
        ["BestTimes"] = 10,
        ["Scale"] = 0.8,
        ["Lane"] = true,
        ["Update3Only"] = true
    }
}
v_u_1.RetiredBeasts = {
    ["Bubblefin"] = "Duck",
    ["Twinkoi"] = "Turtle",
    ["Capotoad"] = "Lanternfrog",
    ["FairyFish"] = "Lunalotl",
    ["SeaEmperor"] = "AuroraSerpent"
}
v_u_1.Mutations = {
    {
        ["Id"] = "Golden",
        ["OneIn"] = 10,
        ["Mult"] = 1.5,
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(255, 205, 60)
    },
    {
        ["Id"] = "Ruby",
        ["OneIn"] = 100,
        ["Mult"] = 2,
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(255, 70, 100)
    },
    {
        ["Id"] = "Diamond",
        ["OneIn"] = 2500,
        ["Mult"] = 3,
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(150, 235, 255)
    },
    {
        ["Id"] = "Rainbow",
        ["OneIn"] = 50000,
        ["Mult"] = 5,
        ["Color"] = nil,
        ["Rainbow"] = true,
        ["Color"] = Color3.fromRGB(255, 120, 230)
    },
    {
        ["Id"] = "Omnipotent",
        ["OneIn"] = 800000,
        ["Mult"] = 10,
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(255, 248, 220)
    },
    {
        ["Id"] = "Kaiju",
        ["OneIn"] = 850000,
        ["Mult"] = 25,
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(120, 255, 60)
    }
}
v_u_1.Sizes = {
    {
        ["Id"] = "Big",
        ["OneIn"] = 5,
        ["Mult"] = 1.25,
        ["Scale"] = 1.35,
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(120, 210, 255)
    },
    {
        ["Id"] = "Huge",
        ["OneIn"] = 25,
        ["Mult"] = 1.5,
        ["Scale"] = 1.75,
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(110, 255, 160)
    },
    {
        ["Id"] = "Colossal",
        ["OneIn"] = 150,
        ["Mult"] = 2,
        ["Scale"] = 3,
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(255, 160, 50)
    },
    {
        ["Id"] = "Infinite",
        ["OneIn"] = 3000,
        ["Cap"] = 0.006666666666666667,
        ["Mult"] = 3,
        ["Scale"] = 4,
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(200, 120, 255)
    }
}
v_u_1.TraitChanceCap = 0.4
v_u_1.InfiniteSize = {
    ["Min"] = 8,
    ["Max"] = 11,
    ["Rarer"] = 100,
    ["Shrink"] = 0.75,
    ["Shown"] = nil,
    ["Shown"] = { 4, 8 }
}
v_u_1.SizeLookK = 0.85
v_u_1.EventsLive = true
v_u_1.EventsScheduled = true
v_u_1.Events = {
    {
        ["Id"] = "Thunderstorm",
        ["Name"] = "Thunderstorm",
        ["Icon"] = "\226\155\136",
        ["Every"] = 1800,
        ["Offset"] = 900,
        ["Duration"] = 240,
        ["Chance"] = 0.16666666666666666,
        ["Mutation"] = "Charged",
        ["Product"] = 0,
        ["Color"] = nil,
        ["Pitch"] = "Lightning can strike your line as you cast: x5 CHARGED Sea Beasts!",
        ["Over"] = "The Thunderstorm has passed.",
        ["Color"] = Color3.fromRGB(120, 200, 255)
    },
    {
        ["Id"] = "Singularity",
        ["Name"] = "Singularity",
        ["Icon"] = "\240\159\140\128",
        ["Every"] = 3600,
        ["Offset"] = 0,
        ["Duration"] = 180,
        ["Chance"] = 0.08333333333333333,
        ["Mutation"] = "Singularity",
        ["Product"] = 0,
        ["Color"] = nil,
        ["Pitch"] = "The black hole can pull your line in: x15 SINGULARITY Sea Beasts!",
        ["Over"] = "The Singularity has closed.",
        ["Color"] = Color3.fromRGB(185, 110, 255)
    },
    {
        ["Id"] = "KaijuStorm",
        ["Name"] = "Kaiju Storm",
        ["Icon"] = "",
        ["Image"] = "rbxassetid://89126173586258",
        ["Admin"] = true,
        ["Storm"] = "Kaiju",
        ["Every"] = 3600,
        ["Offset"] = 0,
        ["Duration"] = 300,
        ["Chance"] = 0.16666666666666666,
        ["Mutation"] = "Charged",
        ["KaijuMult"] = 3,
        ["Tag"] = "x3",
        ["Product"] = 0,
        ["Color"] = nil,
        ["Pitch"] = "KAIJU is 3x as likely, and lightning can strike your line: x5 CHARGED!",
        ["Over"] = "The Kaiju Storm has passed.",
        ["Color"] = Color3.fromRGB(120, 255, 60)
    },
    {
        ["Id"] = "EggStorm",
        ["Name"] = "Egg Storm",
        ["Icon"] = "",
        ["Image"] = "rbxassetid://124858150979190",
        ["Admin"] = true,
        ["Storm"] = "Egg",
        ["Every"] = 3600,
        ["Offset"] = 0,
        ["Duration"] = 300,
        ["EggMult"] = 3,
        ["Tag"] = "x3",
        ["Product"] = 0,
        ["Color"] = nil,
        ["Pitch"] = "Eggs bite 3x as often while you fish!",
        ["Over"] = "The Egg Storm has passed.",
        ["Color"] = Color3.fromRGB(255, 200, 80)
    }
}
v_u_1.EventWarnAt = 30
v_u_1.EventMutations = {
    {
        ["Id"] = "Charged",
        ["Mult"] = 5,
        ["Event"] = "Thunderstorm",
        ["Icon"] = "\226\154\161",
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(110, 220, 255)
    },
    {
        ["Id"] = "Singularity",
        ["Mult"] = 15,
        ["Event"] = "Singularity",
        ["Icon"] = "\240\159\140\128",
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(185, 110, 255)
    }
}
v_u_1.EventById = {}
for _, v2 in ipairs(v_u_1.Events) do
    v_u_1.EventById[v2.Id] = v2
end
v_u_1.Summons = {
    ["Thunderstorm"] = {
        ["Product"] = 3736649007,
        ["Art"] = "rbxassetid://139940015230086",
        ["ShopColors"] = nil,
        ["ShopColors"] = { Color3.fromRGB(110, 180, 255), Color3.fromRGB(30, 74, 180) }
    },
    ["Singularity"] = {
        ["Product"] = 3736649094,
        ["Art"] = "rbxassetid://99120214729944",
        ["ShopColors"] = nil,
        ["ShopColors"] = { Color3.fromRGB(190, 110, 255), Color3.fromRGB(84, 30, 170) }
    }
}
for v3, v4 in pairs(v_u_1.Summons) do
    local v5 = v_u_1.EventById[v3]
    if not v5 then
        continue
    end
    local v6 = v4.Product
    local v7 = v4.Art
    local v8 = v4.ShopColors
    v5.Product = v6
    v5.Art = v7
    v5.ShopColors = v8
end
function v_u_1.SummonsForSale() -- name: SummonsForSale
    -- upvalues: (copy) v_u_1
    local v9 = {}
    for _, v10 in ipairs(v_u_1.Events) do
        if (v10.Product or 0) == 0 or v10.Admin then
            continue
        end
        if not v10.ShopDesc then
            local v11 = nil
            for _, v12 in ipairs(v_u_1.EventMutations or {}) do
                if v12.Id ~= v10.Mutation then
                    continue
                end
                v11 = v12
            end
            local v13 = string.format
            local v14 = v10.Duration / 60 + 0.5
            local v15 = math.floor(v14)
            local v16 = 1 / v10.Chance + 0.5
            v10.ShopDesc = v13("For <font color=\"#7CFF3C\">everyone</font> here, %d min: every cast has a 1 in %d chance of <font color=\"#%s\">x%d %s</font>!", v15, math.floor(v16), (v11 and v11.Color or v10.Color):ToHex(), v11 and v11.Mult or 1, string.upper(v10.Mutation or v10.Name))
        end
        table.insert(v9, v10)
    end
    return v9
end
function v_u_1.EventSchedule(p17, p18) -- name: EventSchedule
    local v19 = (p18 - p17.Offset) / p17.Every
    local v20 = math.floor(v19) * p17.Every + p17.Offset
    return v20, v20 + p17.Duration, v20 + p17.Every
end
v_u_1.MutationLuckTop = 10
v_u_1.SizeLuckTop = 3
v_u_1.TraitLuckCurve = 1.8
v_u_1.BonusCasts = {
    {
        ["Every"] = 100,
        ["Luck"] = 25
    },
    {
        ["Every"] = 10,
        ["Luck"] = 5
    }
}
v_u_1.SecretCast = {
    ["Chance"] = 0.045454545454545456,
    ["Guarantee"] = 13,
    ["After"] = 0,
    ["Luck"] = 2,
    ["Power"] = 4
}
v_u_1.SecretCast.NewPlayer = {
    ["Seconds"] = 300,
    ["Chance"] = 0.3333333333333333
}
v_u_1.SecretCast.Slots = {
    ["Rarity"] = {
        {
            ["Id"] = "Rare",
            ["Weight"] = 47.1
        },
        {
            ["Id"] = "Epic",
            ["Weight"] = 30
        },
        {
            ["Id"] = "Legendary",
            ["Weight"] = 18
        },
        {
            ["Id"] = "Mythic",
            ["Weight"] = 4
        },
        {
            ["Id"] = "Secret",
            ["Weight"] = 0.9,
            ["Cap"] = 0.09
        }
    },
    ["Size"] = {
        {
            ["Id"] = "Big",
            ["Weight"] = 63.53
        },
        {
            ["Id"] = "Huge",
            ["Weight"] = 28
        },
        {
            ["Id"] = "Colossal",
            ["Weight"] = 8
        },
        {
            ["Id"] = "Infinite",
            ["Weight"] = 0.47,
            ["Cap"] = 0.02
        }
    },
    ["Mutation"] = {
        {
            ["Id"] = "Golden",
            ["Weight"] = 55.85
        },
        {
            ["Id"] = "Ruby",
            ["Weight"] = 30
        },
        {
            ["Id"] = "Diamond",
            ["Weight"] = 10.5
        },
        {
            ["Id"] = "Rainbow",
            ["Weight"] = 3
        },
        {
            ["Id"] = "Omnipotent",
            ["Weight"] = 0.65
        }
    }
}
v_u_1.SecretCast.ReelLuck = 1
v_u_1.SecretCast.Jackpot = {
    ["Rarity"] = "Secret",
    ["Size"] = "Infinite",
    ["Mutation"] = "Omnipotent",
    ["Chance"] = 0.008333333333333333
}
v_u_1.SecretCast.SecretPity = 8
v_u_1.SecretCast.Upgrade = {
    ["Remove"] = {
        ["Rarity"] = {
            ["Rare"] = true
        },
        ["Size"] = {
            ["Big"] = true
        },
        ["Mutation"] = {
            ["Golden"] = true,
            ["Ruby"] = true
        }
    },
    ["Add"] = {
        ["Rarity"] = {
            {
                ["Id"] = "Divine",
                ["Weight"] = 0.25,
                ["Cap"] = 0.02
            }
        },
        ["Mutation"] = {
            {
                ["Id"] = "Kaiju",
                ["Weight"] = 0.15,
                ["Cap"] = 0.015
            }
        }
    }
}
v_u_1.SecretUpgradeShop = {
    ["Once"] = {
        ["Id"] = 3732936927,
        ["Price"] = 7
    },
    ["Bundle"] = {
        ["Id"] = 3732937063,
        ["Price"] = 249,
        ["Baits"] = 15,
        ["Worth"] = 537
    },
    ["Respin"] = {
        ["Id"] = 3736822106,
        ["Price"] = 15,
        ["On"] = true
    }
}
function v_u_1.SecretUpgradeOn() -- name: SecretUpgradeOn
    -- upvalues: (copy) v_u_1
    local v21 = v_u_1.Passes
    if v21 then
        v21 = v_u_1.Passes.SecretUpgrade
    end
    if v21 then
        return game:GetService("RunService"):IsStudio() and game:GetService("ReplicatedStorage"):GetAttribute("StudioSecretUpgrade") == true and true or v21.Id ~= 0
    else
        return false
    end
end
function v_u_1.DivineAreas(p22) -- name: DivineAreas
    -- upvalues: (copy) v_u_1
    local v23 = {}
    if not v_u_1.RarityById.Divine then
        return v23
    end
    local v24 = v_u_1.ReachBiome(p22 or 0)
    local v25 = {}
    for _, v26 in ipairs(v_u_1.Beasts) do
        local v27
        if v26.Rarity == "Divine" then
            v27 = v_u_1.BiomeById[v26.Biome]
        else
            v27 = false
        end
        if not v27 or (not v24 or (v27.Index > v24.Index or v25[v27])) then
            continue
        end
        v25[v27] = true
        table.insert(v23, v27)
    end
    table.sort(v23, function(p28, p29)
        return p28.Index < p29.Index
    end)
    return v23
end
function v_u_1.SecretDivine(p30) -- name: SecretDivine
    -- upvalues: (copy) v_u_1
    return #v_u_1.DivineAreas(p30) > 0
end
function v_u_1.SecretReels(p31, p32) -- name: SecretReels
    -- upvalues: (copy) v_u_1
    local v33 = v_u_1.SecretCast.Slots
    if not p31 then
        return v33
    end
    local v34 = v_u_1.SecretCast.Upgrade
    local v35 = {}
    for v36, v37 in pairs(v33) do
        local v38 = {}
        for _, v39 in ipairs(v37) do
            if v34.Remove[v36] and v34.Remove[v36][v39.Id] then
                continue
            end
            table.insert(v38, v39)
        end
        for _, v40 in ipairs(v34.Add[v36] or {}) do
            local v41 = v36 == "Rarity" and v_u_1.RarityById[v40.Id]
            if not v41 then
                if v36 == "Rarity" then
                    v41 = false
                else
                    v41 = v_u_1.TraitById[v40.Id]
                end
            end
            if not v41 or v40.Id == "Divine" and not p32 then
                continue
            end
            table.insert(v38, v40)
        end
        table.sort(v38, function(p42, p43)
            return p42.Weight > p43.Weight
        end)
        v35[v36] = v38
    end
    return v35
end
v_u_1.FirstCasts = {
    ["SpinAt"] = 3,
    ["Rarity"] = nil,
    ["JackpotChance"] = 0.001,
    ["SecondBy"] = 6,
    ["Rarity"] = {
        ["Epic"] = 60,
        ["Legendary"] = 32,
        ["Mythic"] = 7.75,
        ["Secret"] = 0.25
    }
}
v_u_1.Codes = {
    ["SECRETCATCH"] = {
        ["Reward"] = "SecretCatch",
        ["Users"] = nil,
        ["Users"] = { 8955676087, 11638642430 }
    },
    ["JACKPOTCAST"] = {
        ["Reward"] = "JackpotCast",
        ["Users"] = nil,
        ["Users"] = { 8955676087, 11638642430 }
    },
    ["300BSTRENGTH"] = {
        ["Reward"] = "Power",
        ["Amount"] = 300000000000,
        ["Once"] = true,
        ["Users"] = nil,
        ["Users"] = { 11638642430 }
    },
    ["FISHFORANIMALS"] = {
        ["Reward"] = "Bait",
        ["Baits"] = nil,
        ["Once"] = true,
        ["Baits"] = {
            {
                ["Bait"] = "RainbowWorm",
                ["Count"] = 3
            },
            {
                ["Bait"] = "JackpotBait",
                ["Count"] = 1
            }
        }
    }
}
v_u_1.CounterEvery = 8
v_u_1.LuckTiers = {
    {
        ["Min"] = 90,
        ["Text"] = "LUCKY!",
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(255, 225, 120)
    },
    {
        ["Min"] = 2500,
        ["Text"] = "INSANE LUCK!",
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(90, 255, 110)
    },
    {
        ["Min"] = 10000,
        ["Text"] = "LEGENDARY LUCK!!",
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(190, 110, 255)
    },
    {
        ["Min"] = 100000,
        ["Text"] = "GODLY LUCK!!!",
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(255, 90, 140)
    },
    {
        ["Min"] = 1000000,
        ["Text"] = "TRANSCENDENT LUCK!!!!",
        ["Color"] = nil,
        ["Rainbow"] = true,
        ["Color"] = Color3.fromRGB(120, 245, 255)
    }
}
v_u_1.SellSeconds = 40
v_u_1.MaxBeasts = 100
v_u_1.StartPower = 100
v_u_1.LevelsPerDoubling = 10
v_u_1.XPPerPower = 5
v_u_1.RepSeconds = 0.5
v_u_1.DoubleRep = {
    ["Every"] = 4,
    ["Window"] = 3
}
v_u_1.DistanceBase = 20
v_u_1.StudsPerDoubling = 125
v_u_1.LuckAtLaneEnd = 25
v_u_1.RodLuckTop = 1000
v_u_1.GearTiers = 30
v_u_1.PowerBarMax = 25
v_u_1.PowerBarPeriod = 2.2
v_u_1.MinCastPower = 0.1
v_u_1.CastCooldown = 1.5
v_u_1.WalkSpeed = 30
v_u_1.PriceGrowth = 3.8
v_u_1.RodPrice2 = 450
v_u_1.BarPrice2 = 300
v_u_1.FirstRodPrice = 30
v_u_1.FirstBarPrice = 1
v_u_1.BaseIncome = 5
v_u_1.IncomeGrowth = 3
v_u_1.PaceFrom = "Reef"
v_u_1.PaceExtra = 1.2
v_u_1.PaceCurve = 0.8
function v_u_1.Round2(p44) -- name: round2
    if p44 < 100 then
        local v45 = p44 + 0.5
        return math.floor(v45)
    end
    local v46 = math.log10(p44)
    local v47 = 10 ^ (math.floor(v46) - 1)
    local v48 = p44 / v47 + 0.5
    local v49 = math.floor(v48) * v47 + 0.5
    return math.floor(v49)
end
function v_u_1.PowerAtLevel(p50) -- name: PowerAtLevel
    -- upvalues: (copy) v_u_1
    local v51 = v_u_1.StartPower * 2 ^ (p50 / v_u_1.LevelsPerDoubling) + 0.5
    return math.floor(v51)
end
function v_u_1.XPForLevel(p52) -- name: XPForLevel
    -- upvalues: (copy) v_u_1
    local v53 = v_u_1.DistanceBase + v_u_1.StudsPerDoubling * p52 / v_u_1.LevelsPerDoubling
    local v54 = v_u_1.XPPerPower * (v_u_1.PowerAtLevel(p52 + 1) - v_u_1.PowerAtLevel(p52)) * v_u_1.Pace(v53) + 0.5
    return math.floor(v54)
end
function v_u_1.CastDistance(p55) -- name: CastDistance
    -- upvalues: (copy) v_u_1
    local v56 = math.max(p55, 1)
    local v57 = v_u_1.DistanceBase
    local v58 = v_u_1.DistanceBase
    local v59 = v_u_1.StudsPerDoubling
    local v60 = v56 / v_u_1.StartPower
    local v61 = v58 + v59 * math.log(v60, 2)
    return math.max(v57, v61)
end
v_u_1.LuckLaneLength = 3772
function v_u_1.DepthLuck(p62) -- name: DepthLuck
    -- upvalues: (copy) v_u_1
    local v63 = v_u_1.LuckAtLaneEnd
    local v64 = p62 / v_u_1.LuckLaneLength
    return v63 ^ math.max(0, v64)
end
v_u_1.ZonePace = {
    ["Lava"] = 2.59,
    ["Cyber"] = 2.51,
    ["Prehistoric"] = 3.16,
    ["Lagoon"] = 3.13,
    ["Shadow"] = 2.8,
    ["Abyss"] = 2.87,
    ["Celestial"] = 0.96,
    ["Cosmic"] = 1.19,
    ["Titan"] = 1.02,
    ["Atlantis"] = 0.83
}
local v_u_65 = {
    "Lava",
    "Cyber",
    "Prehistoric",
    "Lagoon",
    "Shadow",
    "Abyss",
    "Celestial",
    "Cosmic",
    "Titan",
    "Atlantis"
}
local function v_u_82(p66) -- name: zonePace
    -- upvalues: (copy) v_u_1, (copy) v_u_65
    local v67 = v_u_1.BiomeById
    local v68
    if v67 then
        v68 = v67[v_u_65[1]]
    else
        v68 = v67
    end
    if not v68 or p66 <= v68.Start then
        return 1
    end
    local v69 = v68.Start
    local v70 = 0
    for v71, v72 in ipairs(v_u_65) do
        local v73 = v67[v72]
        if not v73 then
            break
        end
        local v74 = v_u_65[v71 + 1]
        if v74 then
            v74 = v67[v_u_65[v71 + 1]]
        end
        local v75 = v67.Pirate and v67.Pirate.Start or v_u_1.LaneLength
        local v76 = (v73.Start + (v74 and v74.Start or v75 - 8)) / 2
        local v77 = v_u_1.ZonePace[v72] or 1
        local v78 = math.log(v77)
        if p66 <= v76 then
            local v79 = (v78 - v70) * (p66 - v69)
            local v80 = v76 - v69
            local v81 = v70 + v79 / math.max(v80, 1)
            return math.exp(v81)
        end
        v69 = v76
        v70 = v78
    end
    return math.exp(v70)
end
function v_u_1.Pace(p83) -- name: Pace
    -- upvalues: (copy) v_u_1, (copy) v_u_82
    local v84 = v_u_1.BiomeById
    if v84 then
        v84 = v_u_1.BiomeById[v_u_1.PaceFrom]
    end
    local v85 = v84 and v84.Start or 541
    local v86 = (p83 - v85) / (v_u_1.LuckLaneLength - v85)
    local v87 = math.clamp(v86, 0, 1)
    return (1 + v_u_1.PaceExtra * v87 ^ v_u_1.PaceCurve) * v_u_82(p83)
end
function v_u_1.RodLuck(p88) -- name: RodLuck
    -- upvalues: (copy) v_u_1
    local v89 = v_u_1.RodLuckTop
    local v90 = p88 - 1
    local v91 = v_u_1.GearTiers - 1
    local v92 = v90 / math.max(1, v91)
    return v89 ^ math.clamp(v92, 0, 1)
end
function v_u_1.RodTraitLuck(p93, p94) -- name: RodTraitLuck
    -- upvalues: (copy) v_u_1
    local v95 = p93 - 1
    local v96 = v_u_1.GearTiers - 1
    local v97 = v95 / math.max(1, v96)
    return p94 ^ math.clamp(v97, 0, 1) ^ v_u_1.TraitLuckCurve
end
function v_u_1.BarXP(p98) -- name: BarXP
    return 4 * 2 ^ (p98 - 1)
end
function v_u_1.RodPrice(p99) -- name: RodPrice
    -- upvalues: (copy) v_u_1
    if p99 <= 1 then
        return 0
    end
    if p99 == 2 then
        return v_u_1.FirstRodPrice
    end
    local v100 = v_u_1.RodPrice2 * v_u_1.PriceGrowth ^ (p99 - 2) * v_u_1.Pace(v_u_1.DistanceBase + (p99 - 1) * v_u_1.StudsPerDoubling)
    if v100 < 100 then
        local v101 = v100 + 0.5
        return math.floor(v101)
    end
    local v102 = math.log10(v100)
    local v103 = 10 ^ (math.floor(v102) - 1)
    local v104 = v100 / v103 + 0.5
    local v105 = math.floor(v104) * v103 + 0.5
    return math.floor(v105)
end
function v_u_1.BarPrice(p106) -- name: BarPrice
    -- upvalues: (copy) v_u_1
    if p106 <= 0 then
        return 0
    end
    if p106 == 1 then
        return v_u_1.FirstBarPrice
    end
    local v107 = v_u_1.BarPrice2 * v_u_1.PriceGrowth ^ (p106 - 2) * v_u_1.Pace(v_u_1.DistanceBase + (p106 - 1) * v_u_1.StudsPerDoubling)
    if v107 < 100 then
        local v108 = v107 + 0.5
        return math.floor(v108)
    end
    local v109 = math.log10(v107)
    local v110 = 10 ^ (math.floor(v109) - 1)
    local v111 = v107 / v110 + 0.5
    local v112 = math.floor(v111) * v110 + 0.5
    return math.floor(v112)
end
function v_u_1.BarPoints(p113) -- name: BarPoints
    -- upvalues: (copy) v_u_1
    local v114 = p113 * (v_u_1.PowerBarMax - 1) + 0.5
    local v115 = math.floor(v114) + 1
    local v116 = v_u_1.PowerBarMax
    return math.clamp(v115, 1, v116)
end
function v_u_1.BarStart(p117) -- name: BarStart
    -- upvalues: (copy) v_u_1
    local v118 = (p117 - 1.5) / (v_u_1.PowerBarMax - 1)
    return math.max(0, v118)
end
function v_u_1.CastPowerWithBar(p119, p120, p121) -- name: CastPowerWithBar
    return p119 * p120 * (1 + p121 / 100)
end
function v_u_1.CastDistanceFor(p122, p123, p124) -- name: CastDistanceFor
    -- upvalues: (copy) v_u_1
    local v125 = v_u_1.CastDistance(p122)
    local v126 = ((p123 or 1) - v_u_1.MinCastPower) / (1 - v_u_1.MinCastPower)
    local v127 = math.clamp(v126, 0, 1)
    local v128 = v_u_1.DistanceBase + v127 * (v125 - v_u_1.DistanceBase)
    local v129 = v_u_1.StudsPerDoubling
    local v130 = 1 + (p124 or 0) / 100
    return v128 + v129 * math.log(v130, 2)
end
v_u_1.CastRatings = {
    {
        ["Min"] = 25,
        ["Word"] = "PERFECT!",
        ["Colors"] = nil,
        ["Colors"] = { Color3.fromRGB(255, 228, 80), Color3.fromRGB(255, 160, 20) }
    },
    {
        ["Min"] = 21,
        ["Word"] = "EXCELLENT!",
        ["Colors"] = nil,
        ["Colors"] = { Color3.fromRGB(150, 255, 120), Color3.fromRGB(40, 215, 70) }
    },
    {
        ["Min"] = 17,
        ["Word"] = "GREAT!",
        ["Colors"] = nil,
        ["Colors"] = { Color3.fromRGB(200, 255, 110), Color3.fromRGB(120, 225, 40) }
    },
    {
        ["Min"] = 13,
        ["Word"] = "GOOD!",
        ["Colors"] = nil,
        ["Colors"] = { Color3.fromRGB(250, 250, 120), Color3.fromRGB(220, 215, 40) }
    },
    {
        ["Min"] = 9,
        ["Word"] = "FAIR!",
        ["Colors"] = nil,
        ["Colors"] = { Color3.fromRGB(255, 225, 120), Color3.fromRGB(245, 175, 50) }
    },
    {
        ["Min"] = 5,
        ["Word"] = "NOT BAD!",
        ["Colors"] = nil,
        ["Colors"] = { Color3.fromRGB(255, 195, 120), Color3.fromRGB(240, 130, 50) }
    },
    {
        ["Min"] = 1,
        ["Word"] = "BAD!",
        ["Colors"] = nil,
        ["Colors"] = { Color3.fromRGB(255, 140, 150), Color3.fromRGB(225, 60, 75) }
    }
}
function v_u_1.CastRating(p131) -- name: CastRating
    -- upvalues: (copy) v_u_1
    for _, v132 in ipairs(v_u_1.CastRatings) do
        if v132.Min > p131 then
            continue
        end
        return v132
    end
    return v_u_1.CastRatings[#v_u_1.CastRatings]
end
v_u_1.SpinFrom = "GOOD!"
function v_u_1.CastSpins(p133) -- name: CastSpins
    -- upvalues: (copy) v_u_1
    for _, v134 in ipairs(v_u_1.CastRatings) do
        if v134.Word ~= v_u_1.SpinFrom then
            continue
        end
        return v134.Min <= p133
    end
    return v_u_1.PowerBarMax <= p133
end
v_u_1.NewRevealLive = false
local v135 = not v_u_1.NewRevealLive and game:GetService("RunService"):IsStudio()
if v135 then
    v135 = game:GetService("ReplicatedStorage"):GetAttribute("StudioNewReveal") == true
end
v_u_1.NewReveal = v135
v_u_1.Ambush = {
    ["From"] = "Rare",
    ["Chance"] = 0.2,
    ["Always"] = nil,
    ["Tentacles"] = nil,
    ["Always"] = {},
    ["Tentacles"] = { "Kraken", "JackpotOctopus", "UFOSquid" }
}
function v_u_1.FlightTime(p136) -- name: FlightTime
    local v137 = 0.8 + p136 / 220
    local v138 = math.clamp(v137, 1, 3.2)
    local v139 = p136 - 600
    return v138 + math.max(0, v139) / 3000
end
function v_u_1.ArcHeight(p140) -- name: ArcHeight
    local v141 = math.max(p140, 0)
    local v142 = math.sqrt(v141) * 1.1 + 2
    return math.min(30, v142)
end
v_u_1.BarTiers = {
    {
        ["Name"] = "Steel Bar"
    },
    {
        ["Name"] = "Sky Bar"
    },
    {
        ["Name"] = "Gold Bar"
    },
    {
        ["Name"] = "Coral Bar"
    },
    {
        ["Name"] = "Crystal Bar"
    },
    {
        ["Name"] = "Ruby Bar"
    },
    {
        ["Name"] = "Emerald Bar"
    },
    {
        ["Name"] = "Frozen Bar"
    },
    {
        ["Name"] = "Toxic Bar"
    },
    {
        ["Name"] = "Magma Bar"
    },
    {
        ["Name"] = "Angel Bar"
    },
    {
        ["Name"] = "Obsidian Bar"
    },
    {
        ["Name"] = "Diamond Bar"
    },
    {
        ["Name"] = "Storm Bar"
    },
    {
        ["Name"] = "Kraken Bar"
    },
    {
        ["Name"] = "Galaxy Bar"
    },
    {
        ["Name"] = "Solar Bar"
    },
    {
        ["Name"] = "Void Bar"
    },
    {
        ["Name"] = "Prismatic Bar"
    },
    {
        ["Name"] = "Celestial Bar"
    },
    {
        ["Name"] = "Amber Bar"
    },
    {
        ["Name"] = "Unicorn Bar"
    },
    {
        ["Name"] = "Thunder Bar"
    },
    {
        ["Name"] = "Shadow Bar"
    },
    {
        ["Name"] = "Abyssal Bar"
    },
    {
        ["Name"] = "Leviathan Bar"
    },
    {
        ["Name"] = "Dragon Bar"
    },
    {
        ["Name"] = "Cosmic Bar"
    },
    {
        ["Name"] = "Infinity Bar"
    },
    {
        ["Name"] = "Omnipotent Bar"
    },
    {
        ["Name"] = "Rocket Bar",
        ["XPTimes"] = 10,
        ["AtTier"] = 35
    },
    {
        ["Name"] = "UFO Bar",
        ["XPTimes"] = 50,
        ["AtTier"] = 37
    }
}
v_u_1.PenTiers = {
    {
        ["Slots"] = 6,
        ["AtTier"] = 1
    },
    {
        ["Slots"] = 8,
        ["AtTier"] = 3
    },
    {
        ["Slots"] = 10,
        ["AtTier"] = 7
    },
    {
        ["Slots"] = 12,
        ["AtTier"] = 11
    },
    {
        ["Slots"] = 14,
        ["AtTier"] = 15
    },
    {
        ["Slots"] = 16,
        ["AtTier"] = 19
    }
}
v_u_1.Rods = {
    {
        ["Id"] = "Wooden",
        ["Name"] = "Wooden Rod",
        ["Rarity"] = "Common",
        ["Color"] = nil,
        ["Robux"] = 0,
        ["Color"] = Color3.fromRGB(198, 146, 90)
    },
    {
        ["Id"] = "SteelGold",
        ["Name"] = "Steel Gold Rod",
        ["Rarity"] = "Common",
        ["Color"] = nil,
        ["Robux"] = 3729667123,
        ["CashOnly"] = true,
        ["FixedPrice"] = 10,
        ["Color"] = Color3.fromRGB(150, 175, 220)
    },
    {
        ["Id"] = "Gold",
        ["Name"] = "Gold Rod",
        ["Rarity"] = "Uncommon",
        ["Color"] = nil,
        ["Robux"] = 3729667465,
        ["CashOnly"] = true,
        ["Color"] = Color3.fromRGB(255, 205, 80)
    },
    {
        ["Id"] = "Crystal",
        ["Name"] = "Crystal Rod",
        ["Rarity"] = "Uncommon",
        ["Color"] = nil,
        ["Robux"] = 3729667724,
        ["Color"] = Color3.fromRGB(190, 90, 255)
    },
    {
        ["Id"] = "Ruby",
        ["Name"] = "Ruby Rod",
        ["Rarity"] = "Rare",
        ["Color"] = nil,
        ["Robux"] = 3729667916,
        ["Color"] = Color3.fromRGB(255, 80, 100)
    },
    {
        ["Id"] = "Emerald",
        ["Name"] = "Emerald Rod",
        ["Rarity"] = "Rare",
        ["Color"] = nil,
        ["Robux"] = 3729667923,
        ["Color"] = Color3.fromRGB(90, 230, 110)
    },
    {
        ["Id"] = "Frozen",
        ["Name"] = "Frozen Rod",
        ["Rarity"] = "Rare",
        ["Color"] = nil,
        ["Robux"] = 3729667930,
        ["Color"] = Color3.fromRGB(170, 225, 255)
    },
    {
        ["Id"] = "Toxic",
        ["Name"] = "Toxic Rod",
        ["Rarity"] = "Epic",
        ["Color"] = nil,
        ["Robux"] = 3729667992,
        ["Color"] = Color3.fromRGB(170, 255, 60)
    },
    {
        ["Id"] = "Obsidian",
        ["Name"] = "Obsidian Rod",
        ["Rarity"] = "Epic",
        ["Color"] = nil,
        ["Robux"] = 3729668006,
        ["Color"] = Color3.fromRGB(70, 70, 90)
    },
    {
        ["Id"] = "Disco",
        ["Name"] = "Disco Rod",
        ["Rarity"] = "Epic",
        ["Color"] = nil,
        ["Robux"] = 3729668013,
        ["Color"] = Color3.fromRGB(200, 120, 255)
    },
    {
        ["Id"] = "Angel",
        ["Name"] = "Angel Rod",
        ["Rarity"] = "Epic",
        ["Color"] = nil,
        ["Robux"] = 3729668084,
        ["Color"] = Color3.fromRGB(255, 245, 210)
    },
    {
        ["Id"] = "Magma",
        ["Name"] = "Magma Rod",
        ["Rarity"] = "Legendary",
        ["Color"] = nil,
        ["Robux"] = 3729668101,
        ["Color"] = Color3.fromRGB(255, 110, 40)
    },
    {
        ["Id"] = "Diamond",
        ["Name"] = "Diamond Rod",
        ["Rarity"] = "Legendary",
        ["Color"] = nil,
        ["Robux"] = 3729668113,
        ["Color"] = Color3.fromRGB(170, 240, 255)
    },
    {
        ["Id"] = "Storm",
        ["Name"] = "Storm Rod",
        ["Rarity"] = "Legendary",
        ["Color"] = nil,
        ["Robux"] = 3729668195,
        ["Color"] = Color3.fromRGB(120, 170, 255)
    },
    {
        ["Id"] = "Kraken",
        ["Name"] = "Kraken Rod",
        ["Rarity"] = "Legendary",
        ["Color"] = nil,
        ["Robux"] = 3729668205,
        ["Color"] = Color3.fromRGB(80, 200, 170)
    },
    {
        ["Id"] = "Galaxy",
        ["Name"] = "Galaxy Rod",
        ["Rarity"] = "Mythic",
        ["Color"] = nil,
        ["Robux"] = 3729668210,
        ["Color"] = Color3.fromRGB(140, 90, 255)
    },
    {
        ["Id"] = "Solar",
        ["Name"] = "Solar Rod",
        ["Rarity"] = "Mythic",
        ["Color"] = nil,
        ["Robux"] = 3729668274,
        ["Color"] = Color3.fromRGB(255, 190, 40)
    },
    {
        ["Id"] = "Void",
        ["Name"] = "Void Rod",
        ["Rarity"] = "Mythic",
        ["Color"] = nil,
        ["Robux"] = 3729668283,
        ["Color"] = Color3.fromRGB(120, 60, 200)
    },
    {
        ["Id"] = "Prismatic",
        ["Name"] = "Prismatic Rod",
        ["Rarity"] = "Mythic",
        ["Color"] = nil,
        ["Robux"] = 3729668294,
        ["Color"] = Color3.fromRGB(255, 120, 220)
    },
    {
        ["Id"] = "Celestial",
        ["Name"] = "Celestial Rod",
        ["Rarity"] = "Mythic",
        ["Color"] = nil,
        ["Robux"] = 3729668367,
        ["Color"] = Color3.fromRGB(255, 240, 200)
    },
    {
        ["Id"] = "Amber",
        ["Name"] = "Amber Rod",
        ["Rarity"] = "Mythic",
        ["Color"] = nil,
        ["Robux"] = 3729668374,
        ["Color"] = Color3.fromRGB(255, 170, 50)
    },
    {
        ["Id"] = "Unicorn",
        ["Name"] = "Unicorn Rod",
        ["Rarity"] = "Mythic",
        ["Color"] = nil,
        ["Robux"] = 3729668387,
        ["Color"] = Color3.fromRGB(255, 170, 240)
    },
    {
        ["Id"] = "Thunder",
        ["Name"] = "Thunder Rod",
        ["Rarity"] = "Mythic",
        ["Color"] = nil,
        ["Robux"] = 3729668461,
        ["Color"] = Color3.fromRGB(255, 235, 90)
    },
    {
        ["Id"] = "Shadow",
        ["Name"] = "Shadow Rod",
        ["Rarity"] = "Mythic",
        ["Color"] = nil,
        ["Robux"] = 3729668474,
        ["Color"] = Color3.fromRGB(130, 70, 200)
    },
    {
        ["Id"] = "Abyssal",
        ["Name"] = "Abyssal Rod",
        ["Rarity"] = "Mythic",
        ["Color"] = nil,
        ["Robux"] = 3729668483,
        ["Color"] = Color3.fromRGB(50, 120, 230)
    },
    {
        ["Id"] = "Leviathan",
        ["Name"] = "Leviathan Rod",
        ["Rarity"] = "Secret",
        ["Color"] = nil,
        ["Robux"] = 3729668547,
        ["Color"] = Color3.fromRGB(40, 210, 190)
    },
    {
        ["Id"] = "Dragon",
        ["Name"] = "Dragon Rod",
        ["Rarity"] = "Secret",
        ["Color"] = nil,
        ["Robux"] = 3729668556,
        ["Color"] = Color3.fromRGB(235, 55, 60)
    },
    {
        ["Id"] = "Cosmic",
        ["Name"] = "Cosmic Rod",
        ["Rarity"] = "Secret",
        ["Color"] = nil,
        ["Robux"] = 3729668561,
        ["Color"] = Color3.fromRGB(130, 90, 255)
    },
    {
        ["Id"] = "Infinity",
        ["Name"] = "Infinity Rod",
        ["Rarity"] = "Secret",
        ["Color"] = nil,
        ["Robux"] = 3729668628,
        ["Color"] = Color3.fromRGB(120, 255, 230)
    },
    {
        ["Id"] = "Omnipotent",
        ["Name"] = "Rainbow Rod",
        ["Rarity"] = "Secret",
        ["Color"] = nil,
        ["Robux"] = 3729668637,
        ["Color"] = Color3.fromRGB(255, 120, 230)
    },
    {
        ["Id"] = "Rocket",
        ["Name"] = "Rocket Rod",
        ["Rarity"] = "Secret",
        ["LuckTimes"] = 10,
        ["TraitTimes"] = 2,
        ["AtTier"] = 35,
        ["Color"] = nil,
        ["Robux"] = 3729668651,
        ["Color"] = Color3.fromRGB(255, 122, 26)
    },
    {
        ["Id"] = "UFO",
        ["Name"] = "UFO Rod",
        ["Rarity"] = "Secret",
        ["LuckTimes"] = 100,
        ["TraitTimes"] = 3,
        ["AtTier"] = 37,
        ["Color"] = nil,
        ["Robux"] = 3729668687,
        ["Color"] = Color3.fromRGB(122, 255, 74)
    }
}
v_u_1.ExclusiveRods = {
    {
        ["Id"] = "Trident",
        ["Name"] = "Poseidon\'s Trident",
        ["Rarity"] = "Exclusive",
        ["Color"] = nil,
        ["Luck"] = 3,
        ["Tier"] = 21,
        ["BestTimes"] = 2,
        ["Robux"] = 0,
        ["Color"] = Color3.fromRGB(255, 205, 60)
    }
}
v_u_1.BaitPriceShare = 0.25
v_u_1.Baits = {
    {
        ["Id"] = "Worm",
        ["Name"] = "Worm",
        ["Rarity"] = "Common",
        ["Luck"] = 1,
        ["SizeLuck"] = 1,
        ["Pack"] = 0,
        ["AtTier"] = 1,
        ["Color"] = nil,
        ["Robux"] = 0,
        ["Infinite"] = true,
        ["Color"] = Color3.fromRGB(255, 140, 160)
    },
    {
        ["Id"] = "Cricket",
        ["Name"] = "Cricket",
        ["Rarity"] = "Uncommon",
        ["Luck"] = 1.15,
        ["SizeLuck"] = 1.05,
        ["Pack"] = 10,
        ["AtTier"] = 3,
        ["Color"] = nil,
        ["Robux"] = 0,
        ["Color"] = Color3.fromRGB(120, 200, 80)
    },
    {
        ["Id"] = "Shrimp",
        ["Name"] = "Shrimp",
        ["Rarity"] = "Rare",
        ["Luck"] = 1.3,
        ["SizeLuck"] = 1.1,
        ["Pack"] = 10,
        ["AtTier"] = 6,
        ["Color"] = nil,
        ["Robux"] = 0,
        ["Color"] = Color3.fromRGB(255, 150, 110)
    },
    {
        ["Id"] = "Squid",
        ["Name"] = "Squid",
        ["Rarity"] = "Epic",
        ["Luck"] = 1.5,
        ["SizeLuck"] = 1.15,
        ["Pack"] = 10,
        ["AtTier"] = 9,
        ["Color"] = nil,
        ["Robux"] = 0,
        ["Color"] = Color3.fromRGB(190, 120, 255)
    },
    {
        ["Id"] = "GoldenLure",
        ["Name"] = "Golden Lure",
        ["Rarity"] = "Legendary",
        ["Luck"] = 1.75,
        ["SizeLuck"] = 1.25,
        ["Pack"] = 10,
        ["AtTier"] = 12,
        ["Color"] = nil,
        ["Robux"] = 0,
        ["Color"] = Color3.fromRGB(255, 205, 60)
    },
    {
        ["Id"] = "RainbowLure",
        ["Name"] = "Rainbow Lure",
        ["Rarity"] = "Mythic",
        ["Luck"] = 2,
        ["SizeLuck"] = 1.4,
        ["Pack"] = 10,
        ["AtTier"] = 15,
        ["Color"] = nil,
        ["Robux"] = 0,
        ["Color"] = Color3.fromRGB(255, 90, 200)
    },
    {
        ["Id"] = "AmberLure",
        ["Name"] = "Amber Lure",
        ["Rarity"] = "Mythic",
        ["Luck"] = 2.3,
        ["SizeLuck"] = 1.55,
        ["Pack"] = 10,
        ["AtTier"] = 18,
        ["Color"] = nil,
        ["Robux"] = 0,
        ["Color"] = Color3.fromRGB(255, 170, 40)
    },
    {
        ["Id"] = "CoralCrab",
        ["Name"] = "Coral Crab",
        ["Rarity"] = "Mythic",
        ["Luck"] = 2.65,
        ["SizeLuck"] = 1.7,
        ["Pack"] = 10,
        ["AtTier"] = 21,
        ["Color"] = nil,
        ["Robux"] = 0,
        ["Color"] = Color3.fromRGB(255, 110, 90)
    },
    {
        ["Id"] = "ShadowSquid",
        ["Name"] = "Shadow Squid",
        ["Rarity"] = "Secret",
        ["Luck"] = 3,
        ["SizeLuck"] = 1.85,
        ["Pack"] = 10,
        ["AtTier"] = 24,
        ["Color"] = nil,
        ["Robux"] = 0,
        ["Color"] = Color3.fromRGB(120, 70, 190)
    },
    {
        ["Id"] = "AnglerLight",
        ["Name"] = "Angler Light",
        ["Rarity"] = "Secret",
        ["Luck"] = 3.5,
        ["SizeLuck"] = 2,
        ["Pack"] = 10,
        ["AtTier"] = 28,
        ["Color"] = nil,
        ["Robux"] = 0,
        ["Color"] = Color3.fromRGB(150, 255, 90)
    },
    {
        ["Id"] = "LuckyCharm",
        ["Name"] = "Lucky Charm",
        ["Rarity"] = "Legendary",
        ["Luck"] = 10,
        ["SizeLuck"] = 1.5,
        ["Pack"] = 5,
        ["Color"] = nil,
        ["Robux"] = 3728085462,
        ["RobuxOnly"] = true,
        ["Effect"] = "x10 Luck",
        ["OffSale"] = true,
        ["Color"] = Color3.fromRGB(110, 230, 90)
    },
    {
        ["Id"] = "RainbowWorm",
        ["Name"] = "Rainbow Worm",
        ["Rarity"] = "Secret",
        ["Luck"] = 100,
        ["SizeLuck"] = 10,
        ["Pack"] = 3,
        ["Color"] = nil,
        ["Robux"] = 3729467924,
        ["RobuxOnly"] = true,
        ["NotOnReels"] = true,
        ["RainbowBob"] = true,
        ["PerfectCast"] = true,
        ["Effect"] = "x100 Luck + PERFECT",
        ["Color"] = Color3.fromRGB(255, 120, 230)
    },
    {
        ["Id"] = "PrismBait",
        ["Name"] = "Prism Bait",
        ["Rarity"] = "Mythic",
        ["Luck"] = 1,
        ["SizeLuck"] = 1,
        ["Pack"] = 5,
        ["Color"] = nil,
        ["Robux"] = 3728085496,
        ["RobuxOnly"] = true,
        ["Mutation"] = true,
        ["Effect"] = "Always a mutation",
        ["OffSale"] = true,
        ["Color"] = Color3.fromRGB(170, 230, 255)
    },
    {
        ["Id"] = "MythicMagnet",
        ["Name"] = "Mythic Magnet",
        ["Rarity"] = "Mythic",
        ["Luck"] = 1,
        ["SizeLuck"] = 1,
        ["Pack"] = 3,
        ["Color"] = nil,
        ["Robux"] = 3728085508,
        ["RobuxOnly"] = true,
        ["MinRarity"] = "Mythic",
        ["Effect"] = "Mythic or rarer",
        ["OffSale"] = true,
        ["Color"] = Color3.fromRGB(255, 70, 110)
    },
    {
        ["Id"] = "SecretSiren",
        ["Name"] = "Secret Siren",
        ["Rarity"] = "Secret",
        ["Luck"] = 1,
        ["SizeLuck"] = 1,
        ["Pack"] = 1,
        ["Color"] = nil,
        ["Robux"] = 3728085523,
        ["RobuxOnly"] = true,
        ["MinRarity"] = "Secret",
        ["Effect"] = "Always a Secret",
        ["OffSale"] = true,
        ["Color"] = Color3.fromRGB(255, 45, 45)
    },
    {
        ["Id"] = "JackpotBait",
        ["Name"] = "Jackpot Bait",
        ["Rarity"] = "Secret",
        ["Luck"] = 1,
        ["SizeLuck"] = 1,
        ["Pack"] = 1,
        ["Color"] = nil,
        ["Robux"] = 3729032608,
        ["RobuxOnly"] = true,
        ["SecretCast"] = true,
        ["Effect"] = "Guaranteed Secret Cast",
        ["Color"] = Color3.fromRGB(255, 205, 60)
    },
    {
        ["Id"] = "DoubleHook",
        ["Name"] = "Double Hook",
        ["Rarity"] = "Epic",
        ["Luck"] = 1,
        ["SizeLuck"] = 1,
        ["Pack"] = 5,
        ["Color"] = nil,
        ["Robux"] = 3729430417,
        ["RobuxOnly"] = true,
        ["DoubleHook"] = true,
        ["Effect"] = "Hooks 2 Sea Beasts",
        ["OffSale"] = true,
        ["Color"] = Color3.fromRGB(90, 230, 220)
    },
    {
        ["Id"] = "NeptunePearl",
        ["Name"] = "Neptune\'s Pearl",
        ["Rarity"] = "Secret",
        ["Luck"] = 25,
        ["SizeLuck"] = 5,
        ["Pack"] = 3,
        ["Color"] = nil,
        ["Robux"] = 0,
        ["RobuxOnly"] = true,
        ["OffSale"] = true,
        ["Treasury"] = true,
        ["NotOnReels"] = true,
        ["Mutation"] = true,
        ["PerfectCast"] = true,
        ["Effect"] = "x25 Luck + mutation + PERFECT",
        ["Color"] = Color3.fromRGB(226, 240, 255)
    },
    {
        ["Id"] = "DivineBait",
        ["Name"] = "Divine Bait",
        ["Rarity"] = "Secret",
        ["Luck"] = 1,
        ["SizeLuck"] = 1,
        ["Pack"] = 1,
        ["Color"] = nil,
        ["Robux"] = 0,
        ["RobuxOnly"] = true,
        ["OffSale"] = true,
        ["Treasury"] = true,
        ["NotOnReels"] = true,
        ["MinRarity"] = "Divine",
        ["Effect"] = "Always a Divine",
        ["Color"] = Color3.fromRGB(255, 236, 150)
    }
}
v_u_1.BaitBelt = {
    "LuckyCharm",
    "DoubleHook",
    "PrismBait",
    "MythicMagnet",
    "JackpotBait",
    "SecretSiren",
    "NeptunePearl",
    "DivineBait",
    "RainbowWorm"
}
v_u_1.FriendBoostPer = 0.1
v_u_1.FriendBoostMax = 0.5
v_u_1.GroupId = 340532193
v_u_1.GroupBoost = 0.1
v_u_1.GroupReward = {
    ["Luck"] = 2,
    ["LuckMinutes"] = 15,
    ["Bait"] = "Shrimp",
    ["BaitCount"] = 10
}
v_u_1.FavoritePopup = false
v_u_1.FavoriteReward = nil
v_u_1.OfflineRate = 0.5
v_u_1.OfflineMaxHours = 8
v_u_1.OfflineMinSeconds = 60
v_u_1.Gifts = {
    {
        ["Minutes"] = 1,
        ["Cash"] = 1,
        ["Min"] = 250
    },
    {
        ["Minutes"] = 3,
        ["Bait"] = "Cricket",
        ["Count"] = 5
    },
    {
        ["Minutes"] = 6,
        ["Cash"] = 3,
        ["Min"] = 1000
    },
    {
        ["Minutes"] = 10,
        ["Bait"] = "Shrimp",
        ["Count"] = 5
    },
    {
        ["Minutes"] = 15,
        ["Cash"] = 6,
        ["Min"] = 5000
    },
    {
        ["Minutes"] = 20,
        ["Bait"] = "Squid",
        ["Count"] = 3
    },
    {
        ["Minutes"] = 30,
        ["Bait"] = "RainbowWorm",
        ["Count"] = 3
    },
    {
        ["Minutes"] = 45,
        ["Bait"] = "GoldenLure",
        ["Count"] = 2
    },
    {
        ["Minutes"] = 60,
        ["Bait"] = "JackpotBait",
        ["Count"] = 3
    }
}
v_u_1.Daily = {
    ["Title"] = "Daily Rewards",
    ["StartAt"] = 1794891600,
    ["Days"] = nil,
    ["MoreTimes"] = 2,
    ["Legend"] = nil,
    ["Days"] = {
        {
            ["Bait"] = "JackpotBait",
            ["Count"] = 1
        },
        {
            ["PetEgg"] = "Area",
            ["Count"] = 1,
            ["Else"] = nil,
            ["Else"] = {
                ["Bait"] = "RainbowWorm",
                ["Count"] = 3
            }
        },
        {
            ["Bait"] = "RainbowWorm",
            ["Count"] = 3
        },
        {
            ["Boost"] = "Luck",
            ["Minutes"] = 15
        },
        {
            ["Bait"] = "JackpotBait",
            ["Count"] = 2
        },
        {
            ["Bait"] = "SecretSiren",
            ["Count"] = 1
        },
        {
            ["PetEgg"] = "Secret",
            ["Count"] = 1,
            ["Else"] = nil,
            ["Else"] = {
                ["Bait"] = "SecretSiren",
                ["Count"] = 2
            }
        }
    },
    ["Legend"] = {
        ["Title"] = "Sea Legend",
        ["Icon"] = "\240\159\148\177",
        ["Gold"] = nil,
        ["Aqua"] = nil,
        ["Gold"] = Color3.fromRGB(255, 206, 64),
        ["Aqua"] = Color3.fromRGB(64, 232, 255)
    }
}
function v_u_1.DailyLive() -- name: DailyLive
    -- upvalues: (copy) v_u_1
    return game:GetService("RunService"):IsStudio() and game:GetService("ReplicatedStorage"):GetAttribute("StudioDaily") == true and true or workspace:GetServerTimeNow() >= v_u_1.Daily.StartAt
end
function v_u_1.DailyReward(p143, p144) -- name: DailyReward
    -- upvalues: (copy) v_u_1
    local v145 = v_u_1.Daily.Days[p143]
    local v_u_146 = (tonumber(p144) or 1) > 1 and (v_u_1.Daily.MoreTimes or 1) or 1
    if not v145 or v_u_146 == 1 then
        return v145
    end
    local function v_u_153(p147) -- name: more
        -- upvalues: (ref) v_u_1, (copy) v_u_146, (copy) v_u_153
        local v148 = table.clone(p147)
        if (v148.Bait or v148.PetEgg) and v148.Count == nil then
            v148.Count = 1
        end
        if v148.Boost and v148.Minutes == nil then
            local v149 = v_u_1.BoostByKey
            if v149 then
                v149 = v_u_1.BoostByKey[v148.Boost]
            end
            v148.Minutes = v149 and v149.Minutes or 15
        end
        for _, v150 in ipairs({
            "Count",
            "Minutes",
            "Cash",
            "Min",
            "RainbowEgg"
        }) do
            local v151 = v148[v150]
            if type(v151) ~= "number" then
                continue
            end
            v148[v150] = v148[v150] * v_u_146
        end
        local v152 = v148.Else
        if type(v152) == "table" then
            v148.Else = v_u_153(v148.Else)
        end
        return v148
    end
    return v_u_153(v145)
end
v_u_1.IndexReward = {
    ["Minutes"] = 10,
    ["Min"] = 5000
}
v_u_1.IndexMaster = {
    ["Title"] = "Index Master",
    ["Icon"] = "\240\159\145\145"
}
v_u_1.Passes = {
    ["PoseidonPack"] = {
        ["Id"] = 2067571931,
        ["Title"] = "Poseidon Pack",
        ["Desc"] = "Poseidon\'s Trident and 10 Mythic Magnets",
        ["Pack"] = nil,
        ["Pack"] = {
            ["Rod"] = "Trident",
            ["Baits"] = nil,
            ["Baits"] = {
                ["MythicMagnet"] = 10
            }
        }
    },
    ["Trident"] = {
        ["Id"] = 2071296305,
        ["Title"] = "Poseidon\'s Trident",
        ["Desc"] = "<font color=\"#7CFF3C\">2x</font> the luck of your best rod",
        ["Pack"] = nil,
        ["Pack"] = {
            ["Rod"] = "Trident"
        }
    },
    ["DoubleCash"] = {
        ["Id"] = 2066725887,
        ["Title"] = "x2 Cash",
        ["Desc"] = "Earn <font color=\"#7CFF3C\">2x</font> cash from your Sea Beasts"
    },
    ["DoubleTraining"] = {
        ["Id"] = 2070157712,
        ["Title"] = "x2 Training",
        ["Desc"] = "Get <font color=\"#7CFF3C\">2x</font> XP from every rep"
    },
    ["DoubleLuck"] = {
        ["Id"] = 2070169728,
        ["Title"] = "x2 Luck",
        ["Desc"] = "Every cast gets <font color=\"#7CFF3C\">2x</font> luck"
    },
    ["PenSlots"] = {
        ["Id"] = 2067277916,
        ["Title"] = "+3 Pen Slots",
        ["Desc"] = "Fit <font color=\"#7CFF3C\">3 more</font> Sea Beasts in your pen"
    },
    ["FastReveal"] = {
        ["Id"] = 2074335281,
        ["Title"] = "Fast Reveal",
        ["Desc"] = "Tap to <font color=\"#7CFF3C\">skip</font> the catch reveal",
        ["Icon"] = "\226\143\169"
    },
    ["AutoThrow"] = {
        ["Id"] = 2089414758,
        ["Title"] = "Auto Throw",
        ["Desc"] = "Your pet <font color=\"#7CFF3C\">fishes by itself</font> out on the water",
        ["Icon"] = "\240\159\142\163"
    },
    ["SecretUpgrade"] = {
        ["Id"] = 2092634474,
        ["Title"] = "Upgraded Secret Cast",
        ["Desc"] = "Every Secret Cast: <font color=\"#7CFF3C\">no RARE, BIG, GOLDEN or RUBY</font>, + <font color=\"#6EFFEB\">DIVINE</font> & <font color=\"#78FF3C\">KAIJU</font>!",
        ["Icon"] = "\240\159\142\176"
    },
    ["PetSlots"] = {
        ["Id"] = 2089628581,
        ["Title"] = "+2 Pet Slots",
        ["Desc"] = "Equip <font color=\"#7CFF3C\">5 pets</font> at once instead of 3",
        ["Icon"] = "\240\159\144\190",
        ["Extra"] = 2
    },
    ["NestSpots"] = {
        ["Id"] = 2088254576,
        ["Title"] = "+3 Nest Spots",
        ["Desc"] = "A bigger nest: <font color=\"#7CFF3C\">6 eggs</font> hatching at once",
        ["Icon"] = "\240\159\165\154",
        ["Extra"] = 3
    },
    ["LaunchBundle"] = {
        ["Id"] = 2088866548,
        ["Title"] = "Update 2 Launch Bundle",
        ["Desc"] = "Poseidon\'s Trident + 10 Rainbow Worms + 3 Abyss Eggs",
        ["Pack"] = nil,
        ["Pack"] = {
            ["Rod"] = "Trident",
            ["Baits"] = nil,
            ["Eggs"] = nil,
            ["Baits"] = {
                ["RainbowWorm"] = 10
            },
            ["Eggs"] = {
                ["Abyss"] = 3
            }
        }
    },
    ["ThanksgivingBundle"] = {
        ["Id"] = 2092706481,
        ["Title"] = "Thanksgiving Bundle",
        ["Desc"] = "25 Rainbow Worms + 5 Jackpot Baits + a Secret Egg",
        ["Pack"] = nil,
        ["Pack"] = {
            ["Baits"] = {
                ["RainbowWorm"] = 25,
                ["JackpotBait"] = 5
            },
            ["Eggs"] = {
                ["Secret"] = 1
            }
        }
    },
    ["AutoNet"] = {
        ["Id"] = 2104914740,
        ["Title"] = "Auto Net",
        ["Desc"] = "Nets fish <font color=\"#7CFF3C\">by itself</font> at your ice hole in the Frozen Depths"
    }
}
v_u_1.AllPasses = {
    [10352147735] = "DevGlazier",
    [2682128023] = "aaravmeshram999",
    [7287794036] = "louie_3912",
    [3688738643] = "jenverqt23"
}
v_u_1.GivenPasses = {
    [5115109768] = { "PetSlots" }
}
v_u_1.GiveOnce = {
    {
        ["Id"] = "Maple120k",
        ["User"] = 9414429699,
        ["Doubloons"] = 120000
    }
}
v_u_1.PassGifts = {
    ["DoubleCash"] = 3734116441,
    ["DoubleLuck"] = 3734116482,
    ["DoubleTraining"] = 3734116489,
    ["PenSlots"] = 3734116495,
    ["FastReveal"] = 3734116523,
    ["AutoThrow"] = 3734116528,
    ["SecretUpgrade"] = 3734116538,
    ["PetSlots"] = 3734116570,
    ["NestSpots"] = 3734116576,
    ["Trident"] = 3734116578
}
if game:GetService("RunService"):IsStudio() and game:GetService("ReplicatedStorage"):GetAttribute("StudioPassGifts") == true then
    local v154 = {}
    for v155 in pairs(v_u_1.PassGifts) do
        table.insert(v154, v155)
    end
    table.sort(v154)
    for v156, v157 in ipairs(v154) do
        if v_u_1.PassGifts[v157] ~= 0 then
            continue
        end
        v_u_1.PassGifts[v157] = 9000000 + v156
    end
end
v_u_1.PassById = {}
v_u_1.PassByGift = {}
for v158, v159 in pairs(v_u_1.Passes) do
    if v159.Id ~= 0 then
        v_u_1.PassById[v159.Id] = v158
    end
    local v160 = v_u_1.PassGifts[v158]
    if not v160 or v160 == 0 then
        continue
    end
    v_u_1.PassByGift[v160] = v158
end
function v_u_1.PassGiftable(p161) -- name: PassGiftable
    -- upvalues: (copy) v_u_1
    local v162 = v_u_1.PassGifts[p161]
    local v163
    if v_u_1.Passes[p161] == nil or v162 == nil then
        v163 = false
    else
        v163 = v162 ~= 0
    end
    return v163
end
v_u_1.WhalePack = {
    ["Id"] = 3734116373,
    ["Title"] = "Golden Whale Pack",
    ["Words"] = "GOLDEN WHALE",
    ["Trail"] = "Whale",
    ["Skin"] = "Whale",
    ["Desc"] = "For the <font color=\"#FFD23C\">BIGGEST SPENDERS</font> only. No boosts, just proof: the <font color=\"#FFD23C\">GOLDEN WHALE</font> title over your head, the Golden Whale trail and rod skin, and the whole server told!"
}
v_u_1.Premium = {
    ["Luck"] = 1.1,
    ["Cash"] = 0.1,
    ["Title"] = "PREMIUM",
    ["Icon"] = "\238\128\129",
    ["Color"] = nil,
    ["Font"] = nil,
    ["Color"] = Color3.fromRGB(255, 214, 90),
    ["Font"] = Font.new("rbxasset://fonts/families/FredokaOne.json")
}
v_u_1.Products = {
    ["Cash"] = nil,
    ["Power"] = nil,
    ["OfflineX5"] = 3728085708,
    ["Cash"] = {
        {
            ["Id"] = 3728085621,
            ["Minutes"] = 30,
            ["Min"] = 5000
        },
        {
            ["Id"] = 3728085653,
            ["Minutes"] = 120,
            ["Min"] = 25000
        },
        {
            ["Id"] = 3728085671,
            ["Minutes"] = 480,
            ["Min"] = 100000
        },
        {
            ["Id"] = 3728085681,
            ["Minutes"] = 1440,
            ["Min"] = 500000
        },
        {
            ["Id"] = 3728085696,
            ["Minutes"] = 4320,
            ["Min"] = 2000000
        },
        {
            ["Id"] = 3736648803,
            ["Minutes"] = 10080,
            ["Min"] = 5000000,
            ["Featured"] = true
        }
    },
    ["Power"] = {
        {
            ["Id"] = 3728085535,
            ["Levels"] = 5
        },
        {
            ["Id"] = 3728085561,
            ["Levels"] = 10
        },
        {
            ["Id"] = 3728085570,
            ["Levels"] = 20
        },
        {
            ["Id"] = 3728085587,
            ["Levels"] = 40
        },
        {
            ["Id"] = 3728085600,
            ["Levels"] = 80
        },
        {
            ["Id"] = 3736648897,
            ["Levels"] = 120,
            ["Featured"] = true
        }
    }
}
v_u_1.ServerLuck = {
    ["Id"] = 3728085349,
    ["Max"] = 16,
    ["Minutes"] = 15
}
v_u_1.Egg = {
    ["Name"] = "Omnipotent Egg",
    ["Biome"] = "Abyss",
    ["Mutation"] = "Omnipotent",
    ["FullValue"] = false,
    ["Products"] = nil,
    ["Odds"] = nil,
    ["Sizes"] = nil,
    ["Products"] = {},
    ["Odds"] = {
        {
            ["Rarity"] = "Rare",
            ["Chance"] = 40
        },
        {
            ["Rarity"] = "Epic",
            ["Chance"] = 32
        },
        {
            ["Rarity"] = "Legendary",
            ["Chance"] = 18
        },
        {
            ["Rarity"] = "Mythic",
            ["Chance"] = 8
        },
        {
            ["Rarity"] = "Secret",
            ["Chance"] = 2
        }
    },
    ["Sizes"] = {
        {
            ["Size"] = "Big",
            ["Chance"] = 50
        },
        {
            ["Size"] = "Huge",
            ["Chance"] = 30
        },
        {
            ["Size"] = "Colossal",
            ["Chance"] = 15
        },
        {
            ["Size"] = "Infinite",
            ["Chance"] = 5
        }
    }
}
v_u_1.RainbowEgg = {
    ["Name"] = "Rainbow Egg",
    ["Mutation"] = "Rainbow",
    ["Size"] = "Huge",
    ["TierStep"] = 0.9,
    ["Products"] = nil,
    ["Products"] = {
        {
            ["Id"] = 3729873451,
            ["Count"] = 1
        },
        {
            ["Id"] = 3729873605,
            ["Count"] = 3
        },
        {
            ["Id"] = 3729873752,
            ["Count"] = 10
        }
    }
}
v_u_1.EnchantedEgg = {
    ["Name"] = "Mystic Egg",
    ["Products"] = nil,
    ["Odds"] = nil,
    ["Products"] = {
        {
            ["Id"] = 3729168095,
            ["Count"] = 1
        },
        {
            ["Id"] = 3729168130,
            ["Count"] = 3
        },
        {
            ["Id"] = 3729168161,
            ["Count"] = 10
        }
    },
    ["Odds"] = {
        {
            ["Beast"] = "PearlTurtle",
            ["Chance"] = 67
        },
        {
            ["Beast"] = "CrystalSeahorse",
            ["Chance"] = 18
        },
        {
            ["Beast"] = "MysticManta",
            ["Chance"] = 10
        },
        {
            ["Beast"] = "MoonlightWhale",
            ["Chance"] = 4
        },
        {
            ["Beast"] = "AuroraSerpent",
            ["Chance"] = 1
        }
    }
}
v_u_1.RainbowWormPacks = {
    {
        ["Id"] = 3729467924,
        ["Count"] = 3,
        ["Title"] = "Good Value"
    },
    {
        ["Id"] = 3729915841,
        ["Count"] = 10,
        ["Title"] = "Better Value"
    },
    {
        ["Id"] = 3729915924,
        ["Count"] = 45,
        ["Title"] = "Great Value"
    },
    {
        ["Id"] = 3729916010,
        ["Count"] = 80,
        ["Title"] = "Most Value"
    },
    {
        ["Id"] = 3732650528,
        ["Count"] = 200,
        ["Title"] = "Mega Pack",
        ["Mega"] = true
    }
}
v_u_1.JackpotPacks = {
    {
        ["Id"] = 3729032608,
        ["Count"] = 1,
        ["Title"] = "Good Value"
    },
    {
        ["Id"] = 3730346354,
        ["Count"] = 3,
        ["Title"] = "Better Value"
    },
    {
        ["Id"] = 3730346410,
        ["Count"] = 5,
        ["Title"] = "Great Value"
    },
    {
        ["Id"] = 3730346468,
        ["Count"] = 10,
        ["Title"] = "Most Value"
    },
    {
        ["Id"] = 3732650367,
        ["Count"] = 25,
        ["Title"] = "Mega Pack",
        ["Mega"] = true
    }
}
v_u_1.AdminChest = {
    ["OneIn"] = 25,
    ["OpenAfter"] = nil,
    ["Worms"] = 10,
    ["Jackpots"] = 3,
    ["Divine"] = 1,
    ["KaijuPotion"] = 1,
    ["CashMinutes"] = 30,
    ["MinCash"] = 5000,
    ["Gold"] = 5000,
    ["OpenAfter"] = { 480, 600 }
}
v_u_1.Leviathan = {
    ["Beast"] = "Leviathan",
    ["OneIn"] = 8,
    ["Catches"] = 5,
    ["MaxCatches"] = 250,
    ["Every"] = 4,
    ["Jitter"] = 0.5,
    ["Linger"] = 1
}
v_u_1.LeviathanWeekend = {
    ["Starts"] = 1795766400,
    ["Ends"] = 1796025600,
    ["Catches"] = 25,
    ["Every"] = 2,
    ["Linger"] = 8
}
v_u_1.Goals = {
    ["LikesUrl"] = "https://games.roproxy.com/v1/games/votes?universeIds=%d"
}
function v_u_1.Giftable(p164) -- name: Giftable
    -- upvalues: (copy) v_u_1
    if type(p164) ~= "number" or p164 == 0 then
        return false
    end
    for _, v165 in ipairs({
        v_u_1.EnchantedEgg.Products,
        v_u_1.RainbowEgg.Products,
        v_u_1.Products.Cash,
        v_u_1.Products.Power,
        v_u_1.RainbowWormPacks,
        v_u_1.JackpotPacks
    }) do
        for _, v166 in ipairs(v165) do
            if v166.Id ~= p164 then
                continue
            end
            return true
        end
    end
    if v_u_1.NestOn then
        for _, v167 in ipairs(v_u_1.NestEggs) do
            for _, v168 in ipairs(v167.OffShop and {} or v167.Products) do
                if v168.Id ~= p164 then
                    continue
                end
                return true
            end
        end
    end
    for _, v169 in ipairs(v_u_1.Baits) do
        if v169.Robux ~= p164 then
            continue
        end
        return true
    end
    return v_u_1.PassByGift[p164] and true or (v_u_1.WhalePack and p164 == v_u_1.WhalePack.Id and true or false)
end
v_u_1.GiftableWords = next(v_u_1.PassByGift) and "eggs, passes, Cash, Power and baits" or "eggs, Cash, Power and baits"
v_u_1.FirstBuy = {
    ["Times"] = 2
}
function v_u_1.FirstBuyDoubles(p170) -- name: FirstBuyDoubles
    -- upvalues: (copy) v_u_1
    if v_u_1.PassByGift[p170] or v_u_1.WhalePack and p170 == v_u_1.WhalePack.Id then
        return false
    end
    if v_u_1.Giftable(p170) then
        return true
    end
    for _, v171 in ipairs(v_u_1.Boosts or {}) do
        if v171.Id ~= p170 then
            continue
        end
        return true
    end
    return false
end
v_u_1.Boosts = {
    {
        ["Key"] = "Luck",
        ["Id"] = 3729167886,
        ["Title"] = "x2 Luck",
        ["Mult"] = 2,
        ["Minutes"] = 15,
        ["Icon"] = "\240\159\141\128",
        ["Desc"] = "<font color=\"#7CFF3C\">x2</font> luck on every cast for 15 min"
    }
}
v_u_1.BoostByKey = {}
for _, v172 in ipairs(v_u_1.Boosts) do
    v_u_1.BoostByKey[v172.Key] = v172
end
v_u_1.ServerBoosts = {
    {
        ["Key"] = "Mutation",
        ["Id"] = 3729167953,
        ["Title"] = "x2 Mutations",
        ["Mult"] = 2,
        ["Minutes"] = 15,
        ["Icon"] = "\240\159\167\172",
        ["Desc"] = "<font color=\"#7CFF3C\">x2</font> mutations for <font color=\"#7CFF3C\">everyone</font> here for 15 min!"
    },
    {
        ["Key"] = "SecretRush",
        ["Id"] = 3729167984,
        ["Title"] = "Secret Cast Rush",
        ["Mult"] = 3,
        ["Minutes"] = 15,
        ["Icon"] = "\240\159\142\176",
        ["Desc"] = "<font color=\"#7CFF3C\">3x</font> Secret Casts for <font color=\"#7CFF3C\">everyone</font> here for 15 min!"
    }
}
v_u_1.ServerBoostByKey = {}
for _, v173 in ipairs(v_u_1.ServerBoosts) do
    v_u_1.ServerBoostByKey[v173.Key] = v173
end
v_u_1.StarterPack = {
    ["Id"] = 3729167708,
    ["Hours"] = 24,
    ["CashMinutes"] = 30,
    ["CashMin"] = 5000,
    ["LuckBoosts"] = 2,
    ["Baits"] = nil,
    ["Beast"] = nil,
    ["Baits"] = {
        ["MythicMagnet"] = 3
    },
    ["Beast"] = {
        ["Rarity"] = "Legendary",
        ["Mutation"] = "Rainbow",
        ["Size"] = "Huge"
    }
}
v_u_1.Limited = {
    ["Id"] = 3729170814,
    ["Weeks"] = nil,
    ["Weeks"] = {
        {
            ["Mutation"] = "Rainbow",
            ["Size"] = "Colossal"
        },
        {
            ["Mutation"] = "Diamond",
            ["Size"] = "Infinite"
        },
        {
            ["Mutation"] = "Omnipotent",
            ["Size"] = "Huge"
        },
        {
            ["Mutation"] = "Ruby",
            ["Size"] = "Infinite"
        }
    }
}
function v_u_1.LimitedWeek(p174) -- name: LimitedWeek
    -- upvalues: (copy) v_u_1
    local v175 = (p174 - 345600) / 604800
    local v176 = math.floor(v175)
    return v_u_1.Limited.Weeks[v176 % #v_u_1.Limited.Weeks + 1], (v176 + 1) * 604800 + 345600
end
v_u_1.DoubleCatch = {
    ["Id"] = 0,
    ["MinRarity"] = "Mythic",
    ["Seconds"] = 8,
    ["Grace"] = 3,
    ["Keep"] = 86400,
    ["Fallback"] = nil,
    ["Fallback"] = {
        ["Rarity"] = "Mythic",
        ["Mutation"] = "Rainbow",
        ["Size"] = "Huge"
    }
}
function v_u_1.DoubleCatchOk(p177) -- name: DoubleCatchOk
    -- upvalues: (copy) v_u_1
    local v178 = v_u_1.DoubleCatch
    local v179 = v_u_1.BeastById[p177 or ""]
    local v180
    if v179 then
        v180 = v_u_1.RarityById[v179.Rarity or ""]
    else
        v180 = v179
    end
    local v181 = v_u_1.RarityById[v178.MinRarity or ""]
    local v182 = v178.Id ~= 0 and v180 ~= nil and (v181 ~= nil and not v179.Exclusive and not (v179.Lane or v180.ShownOnly))
    if v182 then
        v182 = v180.Index >= v181.Index
    end
    return v182
end
v_u_1.Offers = {
    ["Cooldown"] = 240,
    ["Seconds"] = 12,
    ["ShortCooldown"] = 60
}
v_u_1.RewardedAd = {
    ["On"] = false,
    ["Product"] = 3728085621,
    ["Placement"] = nil
}
v_u_1.Admins = { 8955676087, 559284579 }
v_u_1.AdminLuckMax = 32
v_u_1.StaffTitles = {
    {
        ["Id"] = "Owner",
        ["Text"] = "OWNER",
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(255, 72, 72)
    },
    {
        ["Id"] = "Admin",
        ["Text"] = "ADMIN",
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(255, 146, 40)
    },
    {
        ["Id"] = "Moderator",
        ["Text"] = "MODERATOR",
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(80, 170, 255)
    },
    {
        ["Id"] = "Developer",
        ["Text"] = "DEVELOPER",
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(110, 230, 90)
    },
    {
        ["Id"] = "ContentCreator",
        ["Text"] = "CONTENT CREATOR",
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(214, 96, 255)
    },
    {
        ["Id"] = "Tester",
        ["Text"] = "TESTER",
        ["Color"] = nil,
        ["Color"] = Color3.fromRGB(70, 226, 206)
    }
}
v_u_1.StaffTitleById = {}
for _, v183 in ipairs(v_u_1.StaffTitles) do
    v_u_1.StaffTitleById[v183.Id] = v183
end
v_u_1.StaffBan = {
    ["Titles"] = nil,
    ["PerHour"] = 15,
    ["Titles"] = {
        ["Admin"] = true
    }
}
v_u_1.HiddenFromBoards = { 8955676087 }
v_u_1.BoardPins = {}
v_u_1.Feedback = {
    ["Reader"] = 8955676087,
    ["Kinds"] = nil,
    ["MinLength"] = 5,
    ["MaxLength"] = 500,
    ["Cooldown"] = 60,
    ["PerDay"] = 5,
    ["Kinds"] = { "Feedback", "Complaint", "Criticism" }
}
v_u_1.Badges = {
    ["Welcome"] = 2961594057362938,
    ["FirstCatch"] = 1741237789221477,
    ["Perfect"] = 2208535255768864,
    ["Mythic"] = 3251202778382911,
    ["Secret"] = 377429947809101
}
v_u_1.Update2LaunchAt = 1794664800
v_u_1.Update2On = true
local v184 = game:GetService("RunService")
local v185 = game:GetService("ReplicatedStorage")
local v186
if v184:IsServer() then
    v186 = v_u_1.Update2On == true and true or os.time() >= v_u_1.Update2LaunchAt
    if v184:IsRunning() then
        v185:SetAttribute("Update2Launched", v186)
    end
else
    local v187 = v185:GetAttribute("Update2Launched")
    local v188 = 0
    while v187 == nil and v188 < 10 do
        v188 = v188 + task.wait(0.1)
        v187 = v185:GetAttribute("Update2Launched")
    end
    if v187 == true then
        v186 = true
    else
        v186 = false
    end
end
v_u_1.Update2Launched = v186
v_u_1.NestLive = v_u_1.Update2Launched
local v189 = not v_u_1.NestLive and game:GetService("RunService"):IsStudio()
if v189 then
    v189 = game:GetService("ReplicatedStorage"):GetAttribute("StudioNest") == true
end
v_u_1.NestOn = v189
v_u_1.Nest = {
    ["Spots"] = 3,
    ["Max"] = 12,
    ["CatchOneIn"] = 40,
    ["FirstAfter"] = 1,
    ["FirstHatch"] = 60,
    ["FirstHatchNew"] = 60,
    ["Color"] = nil,
    ["Color"] = Color3.fromRGB(190, 255, 60)
}
v_u_1.NestEggs = {
    {
        ["Id"] = "Shallows",
        ["Name"] = "Shallows Egg",
        ["Hatch"] = 300,
        ["From"] = 1,
        ["Insta"] = 3730558339,
        ["Rides"] = nil,
        ["Rides"] = {
            { "Turtle", 40 },
            { "Walrus", 28 },
            { "RoyalSwan", 18 },
            { "Dolphin", 4 }
        }
    },
    {
        ["Id"] = "Deep",
        ["Name"] = "Deep Egg",
        ["Hatch"] = 1200,
        ["From"] = 6,
        ["Insta"] = 3730558444,
        ["Rides"] = nil,
        ["Rides"] = {
            { "HammerheadShark", 40 },
            { "Narwhalo", 28 },
            { "MysticManta", 18 },
            { "Pegasus", 10 },
            { "LochNessMonster", 4 }
        }
    },
    {
        ["Id"] = "Abyss",
        ["Name"] = "Abyss Egg",
        ["Hatch"] = 3600,
        ["From"] = 11,
        ["Insta"] = 3730558491,
        ["Rides"] = nil,
        ["Rides"] = {
            { "Orca", 40 },
            { "BlueWhale", 28 },
            { "Griffin", 18 },
            { "Megalodon", 10 },
            { "RainbowDragon", 4 }
        }
    }
}
local v_u_190 = {
    ["Shallows"] = {
        {
            ["Id"] = 3730744323,
            ["Count"] = 1
        },
        {
            ["Id"] = 3730744440,
            ["Count"] = 3
        },
        {
            ["Id"] = 3730744521,
            ["Count"] = 10
        }
    },
    ["Deep"] = {
        {
            ["Id"] = 3730744637,
            ["Count"] = 1
        },
        {
            ["Id"] = 3730744660,
            ["Count"] = 3
        },
        {
            ["Id"] = 3730744740,
            ["Count"] = 10
        }
    },
    ["Abyss"] = {
        {
            ["Id"] = 3730744766,
            ["Count"] = 1
        },
        {
            ["Id"] = 3730744828,
            ["Count"] = 3
        },
        {
            ["Id"] = 3730744859,
            ["Count"] = 10
        }
    },
    ["Secret"] = {
        {
            ["Id"] = 3730893531,
            ["Count"] = 1
        },
        {
            ["Id"] = 3730893719,
            ["Count"] = 3
        },
        {
            ["Id"] = 3730893884,
            ["Count"] = 10
        }
    },
    ["Divine"] = {
        {
            ["Id"] = 3734058246,
            ["Count"] = 1
        },
        {
            ["Id"] = 3734058315,
            ["Count"] = 3
        },
        {
            ["Id"] = 3734058372,
            ["Count"] = 10
        }
    },
    ["Cartoon"] = {
        {
            ["Id"] = 3738384693,
            ["Count"] = 1
        },
        {
            ["Id"] = 3738384795,
            ["Count"] = 3
        },
        {
            ["Id"] = 3738384900,
            ["Count"] = 10
        }
    }
}
local v_u_191 = {
    ["Shallows"] = true,
    ["Deep"] = true
}
v_u_1.NestEggById = {}
v_u_1.NestRideById = {}
local function v199(p192) -- name: addNestEgg
    -- upvalues: (copy) v_u_1, (copy) v_u_190, (copy) v_u_191
    if p192.Index == nil then
        local v193 = v_u_1.NestEggs
        table.insert(v193, p192)
        p192.Index = #v_u_1.NestEggs
    end
    p192.Products = v_u_190[p192.Id] or {}
    p192.OffShop = v_u_191[p192.Id] == true and true or nil
    v_u_1.NestEggById[p192.Id] = p192
    local v194 = 0
    for _, v195 in ipairs(p192.Rides) do
        v194 = v194 + v195[2]
    end
    for v196, v197 in ipairs(p192.Rides) do
        local v198 = {
            ["Id"] = v197[1],
            ["Egg"] = p192.Id,
            ["Index"] = v196,
            ["Weight"] = v197[2],
            ["Chance"] = v197[2] / v194,
            ["Rarity"] = v197[3] or v_u_1.Rarities[math.min(v196, 5)].Id
        }
        p192.Rides[v196] = v198
        v_u_1.NestRideById[v198.Id] = v198
    end
end
for v200, v201 in ipairs(v_u_1.NestEggs) do
    v201.Index = v200
    v199(v201)
end
v_u_1.AddNestEgg = v199
function v_u_1.NestEggAt(p202) -- name: NestEggAt
    -- upvalues: (copy) v_u_1
    local v203 = p202 and p202.Index or 1
    local v204 = v_u_1.NestEggs[1]
    for _, v205 in ipairs(v_u_1.NestEggs) do
        if not v205.From or v205.From > v203 then
            continue
        end
        v204 = v205
    end
    return v204
end
v_u_1.EggIncense = {
    ["Key"] = "Eggs",
    ["Id"] = 3730558544,
    ["Title"] = "Egg Incense",
    ["Mult"] = 3,
    ["Minutes"] = 15,
    ["Icon"] = "\240\159\165\154",
    ["Words"] = "<font color=\"#BEFF3C\">x3</font> Eggs",
    ["Panel"] = "Eggs",
    ["Desc"] = "<font color=\"#BEFF3C\">x3</font> egg chance for 15 min"
}
if v_u_1.NestOn then
    local v206 = v_u_1.Boosts
    local v207 = v_u_1.EggIncense
    table.insert(v206, v207)
    v_u_1.BoostByKey[v_u_1.EggIncense.Key] = v_u_1.EggIncense
end
v_u_1.Pets = {
    ["Slots"] = 3,
    ["Size"] = 4,
    ["Hover"] = nil,
    ["Bonus"] = nil,
    ["Kinds"] = nil,
    ["Hover"] = {
        ["swim"] = 1.1,
        ["kick"] = 1.1,
        ["flap"] = 1.3,
        ["paddle"] = 1,
        ["fly"] = 2.4
    },
    ["Bonus"] = {
        ["Turtle"] = {
            ["Cash"] = 5,
            ["Luck"] = 5,
            ["Mutation"] = 2
        },
        ["Walrus"] = {
            ["Cash"] = 8,
            ["Luck"] = 8,
            ["Mutation"] = 3
        },
        ["RoyalSwan"] = {
            ["Cash"] = 12,
            ["Luck"] = 12,
            ["Mutation"] = 5
        },
        ["Dolphin"] = {
            ["Cash"] = 18,
            ["Luck"] = 18,
            ["Mutation"] = 7
        },
        ["HammerheadShark"] = {
            ["Cash"] = 12,
            ["Luck"] = 12,
            ["Mutation"] = 5
        },
        ["Narwhalo"] = {
            ["Cash"] = 18,
            ["Luck"] = 18,
            ["Mutation"] = 7
        },
        ["MysticManta"] = {
            ["Cash"] = 25,
            ["Luck"] = 25,
            ["Mutation"] = 10
        },
        ["Pegasus"] = {
            ["Cash"] = 35,
            ["Luck"] = 35,
            ["Mutation"] = 14
        },
        ["LochNessMonster"] = {
            ["Cash"] = 50,
            ["Luck"] = 50,
            ["Mutation"] = 20
        },
        ["Orca"] = {
            ["Cash"] = 25,
            ["Luck"] = 25,
            ["Mutation"] = 10
        },
        ["BlueWhale"] = {
            ["Cash"] = 35,
            ["Luck"] = 35,
            ["Mutation"] = 14
        },
        ["Griffin"] = {
            ["Cash"] = 50,
            ["Luck"] = 50,
            ["Mutation"] = 20
        },
        ["Megalodon"] = {
            ["Cash"] = 70,
            ["Luck"] = 70,
            ["Mutation"] = 28
        },
        ["RainbowDragon"] = {
            ["Cash"] = 100,
            ["Luck"] = 100,
            ["Mutation"] = 40
        },
        ["Pterodactyl"] = {
            ["Cash"] = 125,
            ["Luck"] = 125,
            ["Mutation"] = 50
        },
        ["Kraken"] = {
            ["Cash"] = 150,
            ["Luck"] = 150,
            ["Mutation"] = 60
        },
        ["BoneMegalodon"] = {
            ["Cash"] = 200,
            ["Luck"] = 200,
            ["Mutation"] = 80
        },
        ["BoneLeviathan"] = {
            ["Cash"] = 250,
            ["Luck"] = 250,
            ["Mutation"] = 100
        }
    },
    ["Kinds"] = {
        {
            ["Key"] = "Cash",
            ["Word"] = "Cash",
            ["Color"] = nil,
            ["Color"] = Color3.fromRGB(110, 235, 90)
        },
        {
            ["Key"] = "Luck",
            ["Word"] = "Luck",
            ["Color"] = nil,
            ["Color"] = Color3.fromRGB(255, 215, 70)
        },
        {
            ["Key"] = "Mutation",
            ["Word"] = "Mutation",
            ["Color"] = nil,
            ["Color"] = Color3.fromRGB(205, 130, 255)
        }
    }
}
function v_u_1.PetSlotsOf(p208) -- name: PetSlotsOf
    -- upvalues: (copy) v_u_1
    return p208 and tonumber(p208:GetAttribute("PetSlots")) or v_u_1.Pets.Slots
end
function v_u_1.NestSpotsOf(p209) -- name: NestSpotsOf
    -- upvalues: (copy) v_u_1
    return p209 and tonumber(p209:GetAttribute("NestSpots")) or v_u_1.Nest.Spots
end
function v_u_1.PetBonus(p210) -- name: PetBonus
    -- upvalues: (copy) v_u_1
    local v211 = {
        ["Cash"] = 0,
        ["Luck"] = 0,
        ["Mutation"] = 0
    }
    for _, v212 in ipairs(type(p210) == "table" and p210 and p210 or {}) do
        local v213 = v_u_1.Pets.Bonus[v212]
        if not v213 then
            continue
        end
        v211.Cash = v211.Cash + v213.Cash
        v211.Luck = v211.Luck + v213.Luck
        v211.Mutation = v211.Mutation + v213.Mutation
    end
    return v211
end
function v_u_1.PetBonusText(p214, p215) -- name: PetBonusText
    -- upvalues: (copy) v_u_1
    local v216 = {}
    for _, v217 in ipairs(v_u_1.Pets.Kinds) do
        local v218
        if p214 then
            local v219 = p214[v217.Key]
            v218 = tonumber(v219) or 0
        else
            v218 = 0
        end
        if v218 <= 0 then
            continue
        end
        local v220 = string.format
        local v221 = v217.Color:ToHex()
        local v222 = v218 + 0.5
        local v223 = math.floor(v222)
        local v224 = p215 and "" or " " .. v217.Word
        table.insert(v216, v220("<font color=\"#%s\">+%d%%%s</font>", v221, v223, v224))
    end
    return table.concat(v216, "  ")
end
v_u_1.Ride = {
    ["FishAhead"] = 18,
    ["Length"] = 12,
    ["MinScale"] = 0.6,
    ["MaxScale"] = 1.25,
    ["HubSpeed"] = 26,
    ["HubPerPower"] = 4,
    ["HubMax"] = 50,
    ["SeaSpeed"] = 40,
    ["SeaPerPower"] = 12,
    ["SeaTrip"] = 16,
    ["SeaMax"] = 420,
    ["SeaStart"] = 60,
    ["ScaleFor"] = nil,
    ["ScaleFor"] = {
        ["Pterodactyl"] = { 0.6, 1.8 },
        ["BoneLeviathan"] = { 0.45, 1.25 }
    }
}
v_u_1.RideGaits = {
    ["Turtle"] = "walk",
    ["Walrus"] = "waddle",
    ["RoyalSwan"] = "waddle",
    ["Dolphin"] = "kick",
    ["HammerheadShark"] = "swim",
    ["Narwhalo"] = "kick",
    ["MysticManta"] = "flap",
    ["Pegasus"] = "gallop",
    ["LochNessMonster"] = "paddle",
    ["Orca"] = "kick",
    ["BlueWhale"] = "kick",
    ["Griffin"] = "gallop",
    ["Megalodon"] = "swim",
    ["RainbowDragon"] = "fly",
    ["Pterodactyl"] = "fly",
    ["Kraken"] = "swim",
    ["BoneMegalodon"] = "swim",
    ["BoneLeviathan"] = "swim"
}
v_u_1.RideHover = {
    ["swim"] = 2,
    ["kick"] = 2,
    ["flap"] = 2.4,
    ["paddle"] = 1.6,
    ["fly"] = 3.4
}
v_u_1.Update2Live = v_u_1.Update2Launched
v_u_1.NextUpdateEvent = {
    ["Id"] = "8897413464916624138",
    ["StartsAt"] = 1795273200,
    ["Image"] = 76376551690195
}
v_u_1.LaunchBundle = {
    ["Key"] = "LaunchBundle",
    ["Hours"] = 72
}
v_u_1.LaunchBundle.EndsAt = 1794664804 + v_u_1.LaunchBundle.Hours * 3600
function v_u_1.LaunchBundleEnds() -- name: LaunchBundleEnds
    -- upvalues: (copy) v_u_1
    local v225 = game:GetService("RunService"):IsStudio()
    if v225 then
        v225 = game:GetService("ReplicatedStorage"):GetAttribute("StudioBundleEnds")
    end
    return type(v225) == "number" and v225 and v225 or v_u_1.LaunchBundle.EndsAt
end
v_u_1.ThanksgivingBundle = {
    ["Key"] = "ThanksgivingBundle",
    ["Hours"] = 72
}
function v_u_1.ThanksgivingBundleEnds() -- name: ThanksgivingBundleEnds
    -- upvalues: (copy) v_u_1
    return v_u_1.LaunchBundleEnds() + v_u_1.ThanksgivingBundle.Hours * 3600
end
local v226 = not v_u_1.Update2Live and game:GetService("RunService"):IsStudio()
if v226 then
    v226 = game:GetService("ReplicatedStorage"):GetAttribute("StudioUpdate2") == true
end
v_u_1.Update2 = v226
v_u_1.SecretEggLive = v_u_1.Update2Launched
local v227 = v_u_1.NestOn and v_u_1.Update2 and (not v_u_1.SecretEggLive and game:GetService("RunService"):IsStudio())
if v227 then
    v227 = game:GetService("ReplicatedStorage"):GetAttribute("StudioSecretEgg") == true
end
v_u_1.SecretEggOn = v227
if v_u_1.SecretEggOn then
    v199({
        ["Id"] = "Secret",
        ["Name"] = "Secret Egg",
        ["Hatch"] = 1800,
        ["Secret"] = true,
        ["Word"] = "SECRET",
        ["OneIn"] = 1500,
        ["Insta"] = 0,
        ["Color"] = nil,
        ["Rides"] = nil,
        ["Color"] = Color3.fromRGB(255, 45, 45),
        ["Rides"] = {
            { "Pterodactyl", 40, "Mythic" },
            { "Kraken", 30, "Mythic" },
            { "BoneMegalodon", 20, "Secret" },
            { "BoneLeviathan", 10, "Secret" }
        }
    })
end
v_u_1.Update2Areas = {
    {
        ["Id"] = "Titan",
        ["Name"] = "Titan Graveyard",
        ["Area"] = "Titan",
        ["Color"] = nil,
        ["Icon"] = "\240\159\166\180",
        ["Title"] = "Titan Slayer",
        ["OddsTimes"] = 15,
        ["Cards"] = 10,
        ["Color"] = Color3.fromRGB(232, 218, 182)
    },
    {
        ["Id"] = "Atlantis",
        ["Name"] = "Lost Atlantis",
        ["Area"] = "Atlantis",
        ["Color"] = nil,
        ["Icon"] = "\240\159\148\177",
        ["Title"] = "King of Atlantis",
        ["OddsTimes"] = 40,
        ["Cards"] = 10,
        ["Color"] = Color3.fromRGB(70, 232, 214)
    }
}
v_u_1.DivineColor = Color3.fromRGB(110, 255, 235)
if not v_u_1.Update2 then
    for v228 = #v_u_1.Mutations, 1, -1 do
        if v_u_1.Mutations[v228].Id ~= "Kaiju" then
            continue
        end
        table.remove(v_u_1.Mutations, v228)
    end
end
if v_u_1.Update2 then
    for _, v229 in ipairs(v_u_1.Update2Areas) do
        local v230 = v_u_1.Biomes
        table.insert(v230, v229)
    end
    local v231 = v_u_1.BiomeLengths
    table.insert(v231, 597)
    local v232 = v_u_1.BiomeLengths
    table.insert(v232, 651)
    local v233 = v_u_1.Rarities
    local v234 = {
        ["Id"] = "Divine",
        ["OneIn"] = 40000,
        ["ShowOneIn"] = 150000,
        ["Mult"] = 2000,
        ["Color"] = nil,
        ["Shadow"] = 24,
        ["Rainbow"] = true,
        ["Cap"] = 0.05,
        ["Color"] = v_u_1.DivineColor
    }
    table.insert(v233, v234)
    for _, v235 in ipairs({
        {
            ["Id"] = "Trilobite",
            ["Name"] = "Trilobite",
            ["Biome"] = "Titan",
            ["Rarity"] = "Common"
        },
        {
            ["Id"] = "Anomalocaris",
            ["Name"] = "Anomalocaris",
            ["Biome"] = "Titan",
            ["Rarity"] = "Uncommon"
        },
        {
            ["Id"] = "Helicoprion",
            ["Name"] = "Helicoprion",
            ["Biome"] = "Titan",
            ["Rarity"] = "Rare"
        },
        {
            ["Id"] = "Dunkleosteus",
            ["Name"] = "Dunkleosteus",
            ["Biome"] = "Titan",
            ["Rarity"] = "Epic"
        },
        {
            ["Id"] = "Arthropleura",
            ["Name"] = "Arthropleura",
            ["Biome"] = "Titan",
            ["Rarity"] = "Legendary"
        },
        {
            ["Id"] = "Mosasaurus",
            ["Name"] = "Mosasaurus",
            ["Biome"] = "Titan",
            ["Rarity"] = "Mythic"
        },
        {
            ["Id"] = "Titanoboa",
            ["Name"] = "Titanoboa",
            ["Biome"] = "Titan",
            ["Rarity"] = "Secret",
            ["Share"] = 70
        },
        {
            ["Id"] = "BoneMegalodon",
            ["Name"] = "Giant Bone Megalodon",
            ["Biome"] = "Titan",
            ["Rarity"] = "Secret",
            ["Share"] = 30
        },
        {
            ["Id"] = "SkeletonSpinosaurus",
            ["Name"] = "Skeleton Spinosaurus",
            ["Biome"] = "Titan",
            ["Rarity"] = "Divine",
            ["Share"] = 70,
            ["From"] = "Land"
        },
        {
            ["Id"] = "BoneLeviathan",
            ["Name"] = "Ancient Bone Leviathan",
            ["Biome"] = "Titan",
            ["Rarity"] = "Divine",
            ["Share"] = 30
        },
        {
            ["Id"] = "Nautilus",
            ["Name"] = "Nautilus",
            ["Biome"] = "Atlantis",
            ["Rarity"] = "Common"
        },
        {
            ["Id"] = "Hippocampus",
            ["Name"] = "Hippocampus",
            ["Biome"] = "Atlantis",
            ["Rarity"] = "Uncommon"
        },
        {
            ["Id"] = "Amphiptere",
            ["Name"] = "Amphiptere",
            ["Biome"] = "Atlantis",
            ["Rarity"] = "Rare",
            ["From"] = "Air"
        },
        {
            ["Id"] = "Kelpie",
            ["Name"] = "Kelpie",
            ["Biome"] = "Atlantis",
            ["Rarity"] = "Epic"
        },
        {
            ["Id"] = "GoldenSwordfish",
            ["Name"] = "Golden Swordfish",
            ["Biome"] = "Atlantis",
            ["Rarity"] = "Legendary"
        },
        {
            ["Id"] = "Makara",
            ["Name"] = "Makara",
            ["Biome"] = "Atlantis",
            ["Rarity"] = "Mythic"
        },
        {
            ["Id"] = "Akkorokamui",
            ["Name"] = "Akkorokamui",
            ["Biome"] = "Atlantis",
            ["Rarity"] = "Secret",
            ["Share"] = 70
        },
        {
            ["Id"] = "Cetus",
            ["Name"] = "Cetus",
            ["Biome"] = "Atlantis",
            ["Rarity"] = "Secret",
            ["Share"] = 30
        },
        {
            ["Id"] = "GoldenMerlion",
            ["Name"] = "Golden Merlion",
            ["Biome"] = "Atlantis",
            ["Rarity"] = "Divine",
            ["Share"] = 70
        },
        {
            ["Id"] = "Charybdis",
            ["Name"] = "Charybdis",
            ["Biome"] = "Atlantis",
            ["Rarity"] = "Divine",
            ["Share"] = 30
        }
    }) do
        local v236 = v_u_1.Beasts
        table.insert(v236, v235)
    end
    for _, v237 in ipairs({
        {
            ["Id"] = "Fossil",
            ["Name"] = "Fossil Rod",
            ["Rarity"] = "Secret",
            ["LuckTimes"] = 150,
            ["TraitTimes"] = 3.5,
            ["AtTier"] = 40,
            ["Color"] = nil,
            ["Robux"] = 0,
            ["Color"] = Color3.fromRGB(226, 208, 168)
        },
        {
            ["Id"] = "Bonecrusher",
            ["Name"] = "Bonecrusher Rod",
            ["Rarity"] = "Secret",
            ["LuckTimes"] = 250,
            ["TraitTimes"] = 4,
            ["AtTier"] = 42,
            ["Color"] = nil,
            ["Robux"] = 0,
            ["Color"] = Color3.fromRGB(205, 70, 48)
        },
        {
            ["Id"] = "Atlantean",
            ["Name"] = "Atlantean Rod",
            ["Rarity"] = "Divine",
            ["LuckTimes"] = 400,
            ["TraitTimes"] = 4.5,
            ["AtTier"] = 45,
            ["Color"] = nil,
            ["Robux"] = 0,
            ["Color"] = Color3.fromRGB(70, 232, 214)
        },
        {
            ["Id"] = "LeviathanCrown",
            ["Name"] = "Leviathan\'s Crown Rod",
            ["Rarity"] = "Divine",
            ["LuckTimes"] = 650,
            ["TraitTimes"] = 5,
            ["AtTier"] = 47,
            ["Color"] = nil,
            ["Robux"] = 0,
            ["Color"] = Color3.fromRGB(255, 212, 90)
        }
    }) do
        local v238 = v_u_1.Rods
        table.insert(v238, v237)
    end
    local v239 = v_u_1.BarTiers
    table.insert(v239, {
        ["Name"] = "Fossil Bar",
        ["XPTimes"] = 400,
        ["AtTier"] = 40
    })
    local v240 = v_u_1.BarTiers
    table.insert(v240, {
        ["Name"] = "Titan Tusk Bar",
        ["XPTimes"] = 1600,
        ["AtTier"] = 42
    })
    local v241 = v_u_1.BarTiers
    table.insert(v241, {
        ["Name"] = "Atlantis Bar",
        ["XPTimes"] = 12800,
        ["AtTier"] = 45
    })
    local v242 = v_u_1.BarTiers
    table.insert(v242, {
        ["Name"] = "Golden Trident Bar",
        ["XPTimes"] = 51200,
        ["AtTier"] = 47
    })
end
v_u_1.Update3LaunchAt = 1795273200
v_u_1.Update3Ready = true
v_u_1.Update3On = false
local v243 = game:GetService("RunService")
local v244 = game:GetService("ReplicatedStorage")
local v245
if v243:IsServer() then
    if v_u_1.Update3Ready == true then
        v245 = v_u_1.Update3On == true and true or os.time() >= v_u_1.Update3LaunchAt
    else
        v245 = false
    end
    if v243:IsRunning() then
        v244:SetAttribute("Update3Launched", v245)
    end
else
    local v246 = v244:GetAttribute("Update3Launched")
    local v247 = 0
    while v246 == nil and v247 < 10 do
        v247 = v247 + task.wait(0.1)
        v246 = v244:GetAttribute("Update3Launched")
    end
    if v246 == true then
        v245 = true
    else
        v245 = false
    end
end
v_u_1.Update3Launched = v245
v_u_1.Update3Live = v_u_1.Update3Launched
local v248 = not v_u_1.Update3Live and game:GetService("RunService"):IsStudio()
if v248 then
    v248 = game:GetService("ReplicatedStorage"):GetAttribute("StudioUpdate3") == true
end
v_u_1.Update3 = v248
v_u_1.Update4LaunchAt = 1795878000
v_u_1.Update4Ready = true
v_u_1.Update4On = true
local v249 = game:GetService("RunService")
local v250 = game:GetService("ReplicatedStorage")
local v251
if v249:IsServer() then
    if v_u_1.Update4Ready == true then
        v251 = v_u_1.Update4On == true and true or os.time() >= v_u_1.Update4LaunchAt
    else
        v251 = false
    end
    if v249:IsRunning() then
        v250:SetAttribute("Update4Launched", v251)
    end
else
    local v252 = v250:GetAttribute("Update4Launched")
    local v253 = 0
    while v252 == nil and v253 < 10 do
        v253 = v253 + task.wait(0.1)
        v252 = v250:GetAttribute("Update4Launched")
    end
    if v252 == true then
        v251 = true
    else
        v251 = false
    end
end
v_u_1.Update4Launched = v251
local v254 = not v_u_1.Update4Launched and game:GetService("RunService"):IsStudio()
if v254 then
    v254 = game:GetService("ReplicatedStorage"):GetAttribute("StudioUpdate4") == true
end
v_u_1.Update4 = v254
if v_u_1.Update4 then
    v_u_1.Codes.UPDATE4 = {
        ["Reward"] = "Bait",
        ["Baits"] = nil,
        ["Once"] = true,
        ["Baits"] = {
            {
                ["Bait"] = "RainbowWorm",
                ["Count"] = 3
            }
        }
    }
    v_u_1.Codes.GHOSTSEA = {
        ["Reward"] = "Bait",
        ["Baits"] = nil,
        ["Once"] = true,
        ["Baits"] = {
            {
                ["Bait"] = "JackpotBait",
                ["Count"] = 1
            }
        }
    }
    v_u_1.Codes.PIRATES = {
        ["Reward"] = "Bait",
        ["Baits"] = nil,
        ["Once"] = true,
        ["Baits"] = {
            {
                ["Bait"] = "NeptunePearl",
                ["Count"] = 2
            }
        }
    }
end
v_u_1.AnomalyLook = {
    ["FadeFrom"] = 140,
    ["FadeTo"] = 40,
    ["Lighting"] = nil,
    ["Atmosphere"] = nil,
    ["ColorGrade"] = nil,
    ["Grade"] = nil,
    ["Motes"] = 70,
    ["MagentaEvery"] = 9,
    ["Blink"] = nil,
    ["Thunder"] = nil,
    ["Lighting"] = {
        ["Brightness"] = 1.2,
        ["Ambient"] = nil,
        ["OutdoorAmbient"] = nil,
        ["ColorShift_Top"] = nil,
        ["Ambient"] = Color3.new(0.14, 0.11, 0.2),
        ["OutdoorAmbient"] = Color3.new(0.28, 0.22, 0.38),
        ["ColorShift_Top"] = Color3.new(0.7, 0.5, 1)
    },
    ["Atmosphere"] = {
        ["Color"] = nil,
        ["Decay"] = nil,
        ["Density"] = 0.36,
        ["Haze"] = 2.3,
        ["Glare"] = 0,
        ["Color"] = Color3.new(0.32, 0.24, 0.42),
        ["Decay"] = Color3.new(0.12, 0.07, 0.2)
    },
    ["ColorGrade"] = {
        ["TintColor"] = nil,
        ["Saturation"] = -0.3,
        ["TintColor"] = Color3.new(0.9, 0.82, 1)
    },
    ["Grade"] = {
        ["Contrast"] = 0.12,
        ["Brightness"] = -0.03
    },
    ["Blink"] = {
        ["Every"] = nil,
        ["Seconds"] = 0.12,
        ["Brightness"] = -0.22,
        ["Saturation"] = -0.5,
        ["Every"] = { 7, 16 }
    },
    ["Thunder"] = {
        ["Every"] = nil,
        ["Volume"] = 0.18,
        ["Pitch"] = 0.7,
        ["Every"] = { 25, 55 }
    }
}
v_u_1.ShownRarities = {
    {
        ["Id"] = "Godly",
        ["Color"] = nil,
        ["Edge"] = nil,
        ["Glow"] = nil,
        ["Shadow"] = 26,
        ["Rainbow"] = true,
        ["Color"] = Color3.fromRGB(255, 255, 255),
        ["Edge"] = Color3.fromRGB(255, 196, 40),
        ["Glow"] = Color3.fromRGB(255, 226, 130)
    },
    {
        ["Id"] = "Eternal",
        ["Color"] = nil,
        ["Shadow"] = 28,
        ["Rainbow"] = true,
        ["Color"] = Color3.fromRGB(255, 50, 210)
    },
    {
        ["Id"] = "Anomaly",
        ["Color"] = nil,
        ["Glitch"] = true,
        ["Glow"] = nil,
        ["Ink"] = nil,
        ["Shadow"] = 30,
        ["Rainbow"] = true,
        ["Color"] = Color3.fromRGB(14, 12, 18),
        ["Glow"] = Color3.fromRGB(196, 70, 255),
        ["Ink"] = Color3.fromRGB(196, 70, 255)
    }
}
local v255 = {
    ["Common"] = "Rare",
    ["Uncommon"] = "Epic",
    ["Rare"] = "Legendary",
    ["Epic"] = "Mythic",
    ["Legendary"] = "Secret",
    ["Mythic"] = "Divine",
    ["Secret"] = "Godly"
}
local v256 = table.clone(v255)
v256.Divine = "Eternal"
v_u_1.RarityLadder = {
    ["Prehistoric"] = {
        ["Common"] = "Uncommon"
    },
    ["Lagoon"] = {
        ["Common"] = "Uncommon"
    },
    ["Shadow"] = {
        ["Common"] = "Uncommon"
    },
    ["Abyss"] = {
        ["Common"] = "Uncommon"
    },
    ["Celestial"] = {
        ["Common"] = "Uncommon"
    },
    ["Cosmic"] = v255,
    ["Titan"] = v256,
    ["Atlantis"] = v256,
    ["Anomaly"] = {
        ["Common"] = "Mythic",
        ["Uncommon"] = "Secret",
        ["Rare"] = "Secret",
        ["Epic"] = "Divine",
        ["Legendary"] = "Divine",
        ["Mythic"] = "Godly",
        ["Secret"] = "Eternal",
        ["Divine"] = "Anomaly"
    }
}
v_u_1.Update3Areas = {
    {
        ["Id"] = "Anomaly",
        ["Name"] = "Anomaly Sea",
        ["Area"] = "Anomaly",
        ["Color"] = nil,
        ["Icon"] = "\240\159\145\129\239\184\143",
        ["Title"] = "Anomaly Hunter",
        ["OddsTimes"] = 105,
        ["Cards"] = 12,
        ["Color"] = Color3.fromRGB(196, 70, 255)
    }
}
if v_u_1.Update3 and v_u_1.Update2 then
    for _, v257 in ipairs(v_u_1.Update3Areas) do
        local v258 = v_u_1.Biomes
        table.insert(v258, v257)
    end
    local v259 = v_u_1.BiomeLengths
    table.insert(v259, 651)
    for _, v260 in ipairs({
        {
            ["Id"] = "AbyssCrab",
            ["Name"] = "Abyss Crab",
            ["Biome"] = "Anomaly",
            ["Rarity"] = "Common",
            ["Share"] = 55,
            ["Scale"] = 0.43
        },
        {
            ["Id"] = "TrenchEel",
            ["Name"] = "Trench Eel",
            ["Biome"] = "Anomaly",
            ["Rarity"] = "Common",
            ["Share"] = 45,
            ["Scale"] = 0.67
        },
        {
            ["Id"] = "AbyssalAngler",
            ["Name"] = "Abyssal Angler",
            ["Biome"] = "Anomaly",
            ["Rarity"] = "Uncommon",
            ["Scale"] = 0.57
        },
        {
            ["Id"] = "Ningen",
            ["Name"] = "Ningen",
            ["Biome"] = "Anomaly",
            ["Rarity"] = "Rare",
            ["Scale"] = 0.73
        },
        {
            ["Id"] = "GalaxyManta",
            ["Name"] = "Galaxy Manta",
            ["Biome"] = "Anomaly",
            ["Rarity"] = "Epic",
            ["Scale"] = 0.68
        },
        {
            ["Id"] = "SirenEel",
            ["Name"] = "Siren Eel",
            ["Biome"] = "Anomaly",
            ["Rarity"] = "Legendary",
            ["Scale"] = 0.7
        },
        {
            ["Id"] = "Bloop",
            ["Name"] = "Bloop",
            ["Biome"] = "Anomaly",
            ["Rarity"] = "Mythic",
            ["Share"] = 70,
            ["Scale"] = 0.45
        },
        {
            ["Id"] = "Gulper",
            ["Name"] = "Gulper",
            ["Biome"] = "Anomaly",
            ["Rarity"] = "Mythic",
            ["Share"] = 30,
            ["Scale"] = 0.56
        },
        {
            ["Id"] = "BuoyCaller",
            ["Name"] = "Buoy Caller",
            ["Biome"] = "Anomaly",
            ["Rarity"] = "Secret",
            ["Share"] = 70,
            ["Scale"] = 0.91
        },
        {
            ["Id"] = "ReefStalker",
            ["Name"] = "Reef Stalker",
            ["Biome"] = "Anomaly",
            ["Rarity"] = "Secret",
            ["Share"] = 30,
            ["Scale"] = 0.89
        },
        {
            ["Id"] = "DockWatcher",
            ["Name"] = "Dock Watcher",
            ["Biome"] = "Anomaly",
            ["Rarity"] = "Divine",
            ["Share"] = 70,
            ["Scale"] = 0.89
        },
        {
            ["Id"] = "BeaconWalker",
            ["Name"] = "Beacon Walker",
            ["Biome"] = "Anomaly",
            ["Rarity"] = "Divine",
            ["Share"] = 30,
            ["Scale"] = 1
        }
    }) do
        local v261 = v_u_1.Beasts
        table.insert(v261, v260)
    end
    for _, v262 in ipairs({
        {
            ["Id"] = "Rift",
            ["Name"] = "Rift Rod",
            ["Rarity"] = "Divine",
            ["LuckTimes"] = 1050,
            ["TraitTimes"] = 5.5,
            ["AtTier"] = 50,
            ["Color"] = nil,
            ["Robux"] = 0,
            ["Color"] = Color3.fromRGB(255, 58, 210)
        },
        {
            ["Id"] = "VoidEye",
            ["Name"] = "Void Eye Rod",
            ["Rarity"] = "Divine",
            ["LuckTimes"] = 1700,
            ["TraitTimes"] = 6,
            ["AtTier"] = 52,
            ["Color"] = nil,
            ["Robux"] = 0,
            ["Color"] = Color3.fromRGB(196, 70, 255)
        }
    }) do
        local v263 = v_u_1.Rods
        table.insert(v263, v262)
    end
    local v264 = v_u_1.BarTiers
    table.insert(v264, {
        ["Name"] = "Rift Bar",
        ["XPTimes"] = 409600,
        ["AtTier"] = 50
    })
    local v265 = v_u_1.BarTiers
    table.insert(v265, {
        ["Name"] = "Beacon Bar",
        ["XPTimes"] = 1638400,
        ["AtTier"] = 52
    })
end
v_u_1.PiratePayOn = false
if v_u_1.Update4 and v_u_1.Update3 then
    for _, v266 in ipairs({
        {
            ["Id"] = "JollyRoger",
            ["Name"] = "Jolly Roger Rod",
            ["Rarity"] = "Divine",
            ["LuckTimes"] = 2750,
            ["TraitTimes"] = 6.5,
            ["AtTier"] = 54,
            ["Color"] = nil,
            ["Robux"] = 0,
            ["FixedPrice"] = nil,
            ["Color"] = Color3.fromRGB(232, 52, 52),
            ["FixedPrice"] = v_u_1.PiratePayOn and 4.6e34 or nil
        },
        {
            ["Id"] = "Treasure",
            ["Name"] = "Treasure Rod",
            ["Rarity"] = "Divine",
            ["LuckTimes"] = 4400,
            ["TraitTimes"] = 7,
            ["AtTier"] = 56,
            ["Color"] = nil,
            ["Robux"] = 0,
            ["FixedPrice"] = nil,
            ["Color"] = Color3.fromRGB(255, 200, 60),
            ["FixedPrice"] = v_u_1.PiratePayOn and 6.6e35 or nil
        }
    }) do
        local v267 = v_u_1.Rods
        table.insert(v267, v266)
    end
    local v268 = v_u_1.BarTiers
    local v269 = {
        ["Name"] = "Crow\'s Nest Bar",
        ["XPTimes"] = 6553600,
        ["AtTier"] = 54,
        ["FixedPrice"] = nil,
        ["FixedPrice"] = v_u_1.PiratePayOn and 3e34 or nil
    }
    table.insert(v268, v269)
    local v270 = v_u_1.BarTiers
    local v271 = {
        ["Name"] = "Treasure Bar",
        ["XPTimes"] = 26214400,
        ["AtTier"] = 56,
        ["FixedPrice"] = nil,
        ["FixedPrice"] = v_u_1.PiratePayOn and 4.3e35 or nil
    }
    table.insert(v270, v271)
    local v272 = v_u_1.Biomes
    local v273 = {
        ["Id"] = "Pirate",
        ["Name"] = "Pirate Cove",
        ["Area"] = "Pirate",
        ["Color"] = nil,
        ["Icon"] = "",
        ["Title"] = "Pirate Legend",
        ["OddsTimes"] = 275,
        ["Cards"] = 12,
        ["IncomeTimes"] = nil,
        ["Color"] = Color3.fromRGB(255, 196, 70),
        ["IncomeTimes"] = v_u_1.PiratePayOn and 33 or nil
    }
    table.insert(v272, v273)
    v_u_1.BiomeBanners.Pirate = 108843857598318
    local v274 = v_u_1.BiomeLengths
    table.insert(v274, 651)
    v_u_1.RarityLadder.Pirate = {
        ["Common"] = "Secret",
        ["Uncommon"] = "Secret",
        ["Rare"] = "Divine",
        ["Epic"] = "Divine",
        ["Legendary"] = "Godly",
        ["Mythic"] = "Godly",
        ["Secret"] = "Eternal",
        ["Divine"] = "Eternal"
    }
    for _, v275 in ipairs({
        {
            ["Id"] = "KegUrchin",
            ["Name"] = "Powder Keg Urchin",
            ["Biome"] = "Pirate",
            ["Rarity"] = "Common",
            ["Share"] = 55,
            ["Scale"] = 4.45
        },
        {
            ["Id"] = "BosunGull",
            ["Name"] = "Bosun Gull",
            ["Biome"] = "Pirate",
            ["Rarity"] = "Common",
            ["Share"] = 45,
            ["From"] = "Air",
            ["Scale"] = 3.66
        },
        {
            ["Id"] = "FlintlockShrimp",
            ["Name"] = "Flintlock Shrimp",
            ["Biome"] = "Pirate",
            ["Rarity"] = "Uncommon",
            ["Scale"] = 2.83
        },
        {
            ["Id"] = "PowderMonkey",
            ["Name"] = "Powder Monkey",
            ["Biome"] = "Pirate",
            ["Rarity"] = "Rare",
            ["From"] = "Land",
            ["Scale"] = 4.43
        },
        {
            ["Id"] = "DoubloonSunfish",
            ["Name"] = "Doubloon Sunfish",
            ["Biome"] = "Pirate",
            ["Rarity"] = "Epic",
            ["Scale"] = 3.82
        },
        {
            ["Id"] = "PegLegPelican",
            ["Name"] = "Peg-Leg Pelican",
            ["Biome"] = "Pirate",
            ["Rarity"] = "Legendary",
            ["From"] = "Air",
            ["Scale"] = 4.17
        },
        {
            ["Id"] = "CutthroatIguana",
            ["Name"] = "Cutthroat Iguana",
            ["Biome"] = "Pirate",
            ["Rarity"] = "Mythic",
            ["Share"] = 70,
            ["Scale"] = 3.46
        },
        {
            ["Id"] = "CorsairNarwhal",
            ["Name"] = "Corsair Narwhal",
            ["Biome"] = "Pirate",
            ["Rarity"] = "Mythic",
            ["Share"] = 30,
            ["Scale"] = 2.16
        },
        {
            ["Id"] = "MarinersAlbatross",
            ["Name"] = "Mariner\'s Albatross",
            ["Biome"] = "Pirate",
            ["Rarity"] = "Secret",
            ["Share"] = 70,
            ["From"] = "Air",
            ["Scale"] = 1.85
        },
        {
            ["Id"] = "ShipSnatcherRoc",
            ["Name"] = "Ship-Snatcher Roc",
            ["Biome"] = "Pirate",
            ["Rarity"] = "Secret",
            ["Share"] = 30,
            ["From"] = "Air",
            ["Scale"] = 1.7
        },
        {
            ["Id"] = "Lusca",
            ["Name"] = "Lusca",
            ["Biome"] = "Pirate",
            ["Rarity"] = "Divine",
            ["Share"] = 70,
            ["Scale"] = 4.06
        },
        {
            ["Id"] = "TreasureIsle",
            ["Name"] = "Treasure Isle",
            ["Biome"] = "Pirate",
            ["Rarity"] = "Divine",
            ["Share"] = 30,
            ["Scale"] = 3.27
        }
    }) do
        local v276 = v_u_1.Beasts
        table.insert(v276, v275)
    end
end
v_u_1.CartoonOn = true
v_u_1.ShinySpawn = v_u_1.CartoonOn and {
    ["First"] = 240,
    ["Every"] = 600,
    ["Jitter"] = 120,
    ["Lasts"] = 300,
    ["Chance"] = 0.16666666666666666,
    ["Weights"] = nil,
    ["Weights"] = {
        ["Common"] = 30,
        ["Uncommon"] = 26,
        ["Rare"] = 22,
        ["Epic"] = 18,
        ["Legendary"] = 14,
        ["Mythic"] = 9,
        ["Secret"] = 4,
        ["Divine"] = 2
    }
} or nil
v_u_1.HourlyLegends = {
    ["Turns"] = nil,
    ["Catches"] = 250,
    ["Every"] = 0.2,
    ["Linger"] = 8,
    ["Turns"] = { "Leviathan", "InkLeviathan", "AnomalyLeviathan" }
}
if v_u_1.CartoonOn and (v_u_1.Update4 and v_u_1.Update3) then
    for _, v277 in ipairs({
        {
            ["Id"] = "Doodle",
            ["Name"] = "Doodle Rod",
            ["Rarity"] = "Divine",
            ["LuckTimes"] = 7000,
            ["TraitTimes"] = 7.5,
            ["AtTier"] = 58,
            ["Color"] = nil,
            ["Robux"] = 0,
            ["FixedPrice"] = 4e40,
            ["Color"] = Color3.fromRGB(255, 214, 60)
        },
        {
            ["Id"] = "Inkstorm",
            ["Name"] = "Inkstorm Rod",
            ["Rarity"] = "Divine",
            ["LuckTimes"] = 11200,
            ["TraitTimes"] = 8,
            ["AtTier"] = 60,
            ["Color"] = nil,
            ["Robux"] = 0,
            ["FixedPrice"] = 1e42,
            ["Color"] = Color3.fromRGB(138, 76, 255)
        }
    }) do
        local v278 = v_u_1.Rods
        table.insert(v278, v277)
    end
    local v279 = v_u_1.BarTiers
    table.insert(v279, {
        ["Name"] = "Sketch Bar",
        ["XPTimes"] = 104857600,
        ["AtTier"] = 58,
        ["FixedPrice"] = 1.5e40
    })
    local v280 = v_u_1.BarTiers
    table.insert(v280, {
        ["Name"] = "Ink Bar",
        ["XPTimes"] = 419430400,
        ["AtTier"] = 60,
        ["FixedPrice"] = 4e41
    })
    local v281 = v_u_1.Biomes
    local v282 = {
        ["Id"] = "Cartoon",
        ["Name"] = "Cartoon Sea",
        ["Area"] = "Cartoon",
        ["Color"] = nil,
        ["Icon"] = "",
        ["Title"] = "Toon Legend",
        ["OddsTimes"] = 700,
        ["Cards"] = 12,
        ["IncomeTimes"] = 110000,
        ["Color"] = Color3.fromRGB(255, 80, 170)
    }
    table.insert(v281, v282)
    v_u_1.BiomeBanners.Cartoon = nil
    local v283 = v_u_1.BiomeLengths
    table.insert(v283, 651)
    v_u_1.RarityLadder.Cartoon = {
        ["Common"] = "Divine",
        ["Uncommon"] = "Divine",
        ["Rare"] = "Godly",
        ["Epic"] = "Godly",
        ["Legendary"] = "Godly",
        ["Mythic"] = "Eternal",
        ["Secret"] = "Eternal",
        ["Divine"] = "Eternal"
    }
    for _, v284 in ipairs({
        {
            ["Id"] = "Puffling",
            ["Name"] = "Puffling",
            ["Biome"] = "Cartoon",
            ["Rarity"] = "Common",
            ["Share"] = 55,
            ["Scale"] = 5
        },
        {
            ["Id"] = "Paddlepaw",
            ["Name"] = "Paddlepaw",
            ["Biome"] = "Cartoon",
            ["Rarity"] = "Common",
            ["Share"] = 45,
            ["Scale"] = 4.4
        },
        {
            ["Id"] = "Brellop",
            ["Name"] = "Brellop",
            ["Biome"] = "Cartoon",
            ["Rarity"] = "Uncommon",
            ["Scale"] = 2.45
        },
        {
            ["Id"] = "Periscoot",
            ["Name"] = "Periscoot",
            ["Biome"] = "Cartoon",
            ["Rarity"] = "Rare",
            ["Scale"] = 4
        },
        {
            ["Id"] = "InkblotSquid",
            ["Name"] = "Inkblot Squid",
            ["Biome"] = "Cartoon",
            ["Rarity"] = "Epic",
            ["Scale"] = 3.3
        },
        {
            ["Id"] = "Nimbull",
            ["Name"] = "Nimbull",
            ["Biome"] = "Cartoon",
            ["Rarity"] = "Legendary",
            ["Scale"] = 2.7
        },
        {
            ["Id"] = "Corkjinn",
            ["Name"] = "Corkjinn",
            ["Biome"] = "Cartoon",
            ["Rarity"] = "Mythic",
            ["Share"] = 70,
            ["Scale"] = 2.85
        },
        {
            ["Id"] = "Foldrake",
            ["Name"] = "Foldrake",
            ["Biome"] = "Cartoon",
            ["Rarity"] = "Mythic",
            ["Share"] = 30,
            ["Scale"] = 2.7
        },
        {
            ["Id"] = "Hollowhelm",
            ["Name"] = "Hollowhelm",
            ["Biome"] = "Cartoon",
            ["Rarity"] = "Secret",
            ["Share"] = 70,
            ["Scale"] = 4.55
        },
        {
            ["Id"] = "Chompion",
            ["Name"] = "Chompion",
            ["Biome"] = "Cartoon",
            ["Rarity"] = "Secret",
            ["Share"] = 30,
            ["Scale"] = 3.1
        },
        {
            ["Id"] = "Bongo",
            ["Name"] = "Bongo",
            ["Biome"] = "Cartoon",
            ["Rarity"] = "Divine",
            ["Share"] = 70,
            ["Scale"] = 3.1
        },
        {
            ["Id"] = "Gilgar",
            ["Name"] = "Gilgar",
            ["Biome"] = "Cartoon",
            ["Rarity"] = "Divine",
            ["Share"] = 30,
            ["Scale"] = 3.2
        }
    }) do
        local v285 = v_u_1.Beasts
        table.insert(v285, v284)
    end
end
if v_u_1.Update4 then
    local v286 = v_u_1.ExclusiveRods
    local v287 = {
        ["Id"] = "DeadMan",
        ["Name"] = "Dead Man\'s Rod",
        ["Rarity"] = "Exclusive",
        ["Color"] = nil,
        ["Luck"] = 3,
        ["Tier"] = 21,
        ["BestTimes"] = 2,
        ["Robux"] = 0,
        ["Cast"] = "Chain",
        ["Color"] = Color3.fromRGB(236, 230, 214)
    }
    table.insert(v286, v287)
    v_u_1.Passes.DeadMan = {
        ["Id"] = 2099725648,
        ["Title"] = "Dead Man\'s Rod",
        ["Desc"] = "<font color=\"#7CFF3C\">2x</font> the luck of your best rod",
        ["Pack"] = nil,
        ["Pack"] = {
            ["Rod"] = "DeadMan"
        }
    }
    v_u_1.PassById[v_u_1.Passes.DeadMan.Id] = "DeadMan"
    v_u_1.PassGifts.DeadMan = 3737113300
    if v_u_1.PassGifts.DeadMan ~= 0 then
        v_u_1.PassByGift[v_u_1.PassGifts.DeadMan] = "DeadMan"
    end
    v_u_1.DeadManSkin = {
        ["Id"] = 3737113364,
        ["Title"] = "Dead Man\'s Rod for Trident Owners"
    }
    v_u_1.Passes.Update4Bundle = {
        ["Id"] = 2099455811,
        ["Title"] = "Update 4 Bundle",
        ["Desc"] = "Dead Man\'s Rod + the Upgraded Secret Cast + 25 Rainbow Worms + 10 Jackpot Baits",
        ["Pack"] = nil,
        ["Passes"] = nil,
        ["Pack"] = {
            ["Rod"] = "DeadMan",
            ["Baits"] = nil,
            ["Baits"] = {
                ["RainbowWorm"] = 25,
                ["JackpotBait"] = 10
            }
        },
        ["Passes"] = { "SecretUpgrade" }
    }
    if v_u_1.Passes.Update4Bundle.Id ~= 0 then
        v_u_1.PassById[v_u_1.Passes.Update4Bundle.Id] = "Update4Bundle"
    end
end
if v_u_1.CartoonOn then
    local v288 = v_u_1.ExclusiveRods
    local v289 = {
        ["Id"] = "Rubber",
        ["Name"] = "Rubber Rod",
        ["Rarity"] = "Exclusive",
        ["Color"] = nil,
        ["Luck"] = 3,
        ["Tier"] = 21,
        ["BestTimes"] = 2,
        ["Robux"] = 0,
        ["Cast"] = "Stretch",
        ["Skin"] = "Rubber",
        ["Color"] = Color3.fromRGB(236, 72, 60)
    }
    table.insert(v288, v289)
    v_u_1.Passes.RubberRod = {
        ["Id"] = 2100164311,
        ["Title"] = "Rubber Rod",
        ["Desc"] = "<font color=\"#7CFF3C\">2x</font> the luck of your best rod, and a <font color=\"#FFD23C\">RUBBER ARM</font> that stretches all the way down the lane!",
        ["Pack"] = nil,
        ["Pack"] = {
            ["Rod"] = "Rubber",
            ["Equip"] = true
        }
    }
    if v_u_1.Passes.RubberRod.Id ~= 0 then
        v_u_1.PassById[v_u_1.Passes.RubberRod.Id] = "RubberRod"
    end
    v_u_1.PassGifts.RubberRod = 3738335099
    if v_u_1.PassGifts.RubberRod ~= 0 then
        v_u_1.PassByGift[v_u_1.PassGifts.RubberRod] = "RubberRod"
    end
    v_u_1.RubberSkin = {
        ["Id"] = 3738335236,
        ["Title"] = "Rubber Rod for Trident & Dead Man Owners"
    }
end
v_u_1.ExclusiveSale = v_u_1.Update4 and "DeadMan" or "Trident"
if v_u_1.Update3 then
    for _, v290 in ipairs(v_u_1.Beasts) do
        local v291 = (v_u_1.RarityLadder[v290.Biome] or {})[v290.Rarity]
        if not v291 then
            continue
        end
        v290.Label = v291
    end
end
if not v_u_1.Update3 then
    for v292 = #v_u_1.ExclusiveBeasts, 1, -1 do
        if not (v_u_1.ExclusiveBeasts[v292].Treasury or v_u_1.ExclusiveBeasts[v292].Update3Only) then
            continue
        end
        table.remove(v_u_1.ExclusiveBeasts, v292)
    end
end
v_u_1.AnomalyLeviathan = v_u_1.Update3 and {
    ["Beast"] = "AnomalyLeviathan",
    ["OneIn"] = 25,
    ["Catches"] = 3,
    ["MaxCatches"] = 250,
    ["Every"] = 4,
    ["Jitter"] = 0.5,
    ["Linger"] = 1
} or nil
v_u_1.LegendLure = {
    ["Id"] = 3734058447,
    ["Times"] = 3
}
v_u_1.LegendOdds = {
    ["PerPlayer"] = 3,
    ["Fallback"] = 170000
}
local v293 = v_u_1.SecretEggOn and v_u_1.Update3
if v293 then
    v293 = v_u_1.Update2
end
v_u_1.DivineEggOn = v293
if v_u_1.DivineEggOn then
    v199({
        ["Id"] = "Divine",
        ["Name"] = "Divine Egg",
        ["Hatch"] = 1800,
        ["Word"] = "DIVINE",
        ["OneIn"] = 2000,
        ["Insta"] = 0,
        ["Color"] = nil,
        ["PackBest"] = 2,
        ["Rides"] = nil,
        ["Color"] = v_u_1.DivineColor,
        ["Rides"] = {
            { "GoldenSwordfish", 40, "Divine" },
            { "Bloop", 28, "Divine" },
            { "Cetus", 18, "Godly" },
            { "GalaxyManta", 10, "Godly" },
            { "GoldenMerlion", 4, "Eternal" }
        }
    })
    v_u_1.Pets.Bonus.GoldenSwordfish = {
        ["Cash"] = 300,
        ["Luck"] = 300,
        ["Mutation"] = 120
    }
    v_u_1.Pets.Bonus.Bloop = {
        ["Cash"] = 340,
        ["Luck"] = 340,
        ["Mutation"] = 136
    }
    v_u_1.Pets.Bonus.Cetus = {
        ["Cash"] = 380,
        ["Luck"] = 380,
        ["Mutation"] = 152
    }
    v_u_1.Pets.Bonus.GalaxyManta = {
        ["Cash"] = 440,
        ["Luck"] = 440,
        ["Mutation"] = 176
    }
    v_u_1.Pets.Bonus.GoldenMerlion = {
        ["Cash"] = 500,
        ["Luck"] = 500,
        ["Mutation"] = 200
    }
    v_u_1.RideGaits.GoldenSwordfish = "swim"
    v_u_1.RideGaits.Bloop = "kick"
    v_u_1.RideGaits.Cetus = "paddle"
    v_u_1.RideGaits.GalaxyManta = "flap"
    v_u_1.RideGaits.GoldenMerlion = "swim"
    v_u_1.Ride.ScaleFor.GoldenSwordfish = { 0.4, 1.25 }
    v_u_1.Ride.ScaleFor.Bloop = { 0.1, 1.25 }
    v_u_1.Ride.ScaleFor.Cetus = { 0.5, 1.25 }
    v_u_1.Ride.ScaleFor.GalaxyManta = { 0.1, 1.25 }
end
v_u_1.AnomalyFinale = v_u_1.Update3 and {
    ["Beast"] = "RiftWalker",
    ["Pet"] = "RiftWalker",
    ["Name"] = "Rift Walker",
    ["Tag"] = "ADMIN ABUSE 2026",
    ["Goal"] = nil,
    ["Intro"] = 5,
    ["Rise"] = 7,
    ["RewardAfter"] = 3,
    ["Burst"] = 12,
    ["MaxMinutes"] = 45,
    ["ServerLuck"] = 8,
    ["Rewards"] = nil,
    ["Goal"] = {
        ["Min"] = 10,
        ["Max"] = 100000000
    },
    ["Rewards"] = {
        {
            ["Bait"] = "RainbowWorm",
            ["N"] = 5
        },
        {
            ["Bait"] = "JackpotBait",
            ["N"] = 3
        },
        {
            ["Bait"] = "DivineBait",
            ["N"] = 1
        },
        "Doubloons10k",
        "Cash480"
    }
} or nil
if v_u_1.AnomalyFinale and v_u_1.NestOn then
    local v294 = v_u_1.AnomalyFinale
    v_u_1.NestRideById[v294.Pet] = {
        ["Id"] = nil,
        ["Name"] = nil,
        ["Egg"] = nil,
        ["Index"] = 99,
        ["Weight"] = 0,
        ["Chance"] = 0,
        ["Rarity"] = "Anomaly",
        ["Tag"] = nil,
        ["Finale"] = true,
        ["Id"] = v294.Pet,
        ["Name"] = v294.Name,
        ["Egg"] = v_u_1.NestEggs[#v_u_1.NestEggs].Id,
        ["Tag"] = v294.Tag
    }
    v_u_1.Pets.Bonus[v294.Pet] = {
        ["Cash"] = 250,
        ["Luck"] = 250,
        ["Mutation"] = 100
    }
    v_u_1.RideGaits[v294.Pet] = "swim"
    v_u_1.Ride.ScaleFor[v294.Pet] = { 0.1, 0.26 }
end
if v_u_1.Update3 then
    v_u_1.Codes.UPDATE3 = {
        ["Reward"] = "Bait",
        ["Baits"] = nil,
        ["Once"] = true,
        ["Baits"] = {
            {
                ["Bait"] = "RainbowWorm",
                ["Count"] = 3
            }
        }
    }
    v_u_1.Codes.ANOMALYSEA = {
        ["Reward"] = "Bait",
        ["Baits"] = nil,
        ["Once"] = true,
        ["Baits"] = {
            {
                ["Bait"] = "JackpotBait",
                ["Count"] = 1
            }
        }
    }
    v_u_1.Codes.TREASURY = {
        ["Reward"] = "Bait",
        ["Baits"] = nil,
        ["Once"] = true,
        ["Baits"] = {
            {
                ["Bait"] = "NeptunePearl",
                ["Count"] = 2
            }
        }
    }
end
v_u_1.LairOn = false
v_u_1.Lair = {
    ["Origin"] = Vector3.new(-12000, -150, 0),
    ["Reach"] = "Prehistoric",
    ["Spots"] = nil,
    ["Meter"] = nil,
    ["Strength"] = nil,
    ["StrengthNames"] = nil,
    ["Depths"] = nil,
    ["Upsize"] = 0.08,
    ["DepthStep"] = 3.5,
    ["Chests"] = nil,
    ["Shop"] = nil,
    ["Packs"] = nil,
    ["Spots"] = {
        {
            ["Id"] = "HotSpring",
            ["Name"] = "Hot Spring",
            ["Gold"] = 1.25,
            ["Tip"] = "More Doubloons in every chest"
        },
        {
            ["Id"] = "IceHole",
            ["Name"] = "Ice Hole",
            ["Royal"] = 2.5,
            ["Tip"] = "Bigger chests come up more"
        },
        {
            ["Id"] = "PearlPool",
            ["Name"] = "Pearl Pool",
            ["Egg"] = 2,
            ["Tip"] = "Eggs and pearls twice as often"
        },
        {
            ["Id"] = "AbyssHole",
            ["Name"] = "Abyss Hole",
            ["Beast"] = 2,
            ["Tip"] = "Secret Sea Beasts twice as often"
        }
    },
    ["Meter"] = {
        ["Period"] = 1.3,
        ["Zone"] = 0.3,
        ["Perfect"] = 0.09,
        ["Timeout"] = 6
    },
    ["Strength"] = {
        ["Strong"] = 0.5,
        ["Good"] = 0.75,
        ["Weak"] = 1
    },
    ["StrengthNames"] = {
        ["Strong"] = "STRONG LINE!",
        ["Good"] = "GOOD LINE",
        ["Weak"] = "WEAK LINE"
    },
    ["Depths"] = {
        {
            ["Name"] = "Kelp Shelf",
            ["Rarity"] = "Common",
            ["Snap"] = 0,
            ["Chest"] = "Small",
            ["Loot"] = nil,
            ["Loot"] = {}
        },
        {
            ["Name"] = "Coral Caves",
            ["Rarity"] = "Uncommon",
            ["Snap"] = 0.08,
            ["Chest"] = "Big",
            ["Loot"] = nil,
            ["Loot"] = {}
        },
        {
            ["Name"] = "Sunken Ruins",
            ["Rarity"] = "Rare",
            ["Snap"] = 0.14,
            ["Chest"] = "Royal",
            ["Loot"] = nil,
            ["Loot"] = {
                {
                    ["Kind"] = "Egg",
                    ["Weight"] = 4
                }
            }
        },
        {
            ["Name"] = "The Deep Dark",
            ["Rarity"] = "Epic",
            ["Snap"] = 0.22,
            ["Chest"] = "Hoard",
            ["Loot"] = nil,
            ["Loot"] = {
                {
                    ["Kind"] = "Egg",
                    ["Weight"] = 4
                },
                {
                    ["Kind"] = "Bait",
                    ["Bait"] = "NeptunePearl",
                    ["Count"] = 1,
                    ["Weight"] = 3
                }
            }
        },
        {
            ["Name"] = "Neptune\'s Vault",
            ["Rarity"] = "Legendary",
            ["Snap"] = 0.32,
            ["Chest"] = "Vault",
            ["Loot"] = nil,
            ["Loot"] = {
                {
                    ["Kind"] = "Bait",
                    ["Bait"] = "DivineBait",
                    ["Count"] = 1,
                    ["Weight"] = 0.24
                },
                {
                    ["Kind"] = "Skin",
                    ["Weight"] = 0.7
                },
                {
                    ["Kind"] = "Beast",
                    ["Weight"] = 0.9
                },
                {
                    ["Kind"] = "Bait",
                    ["Bait"] = "NeptunePearl",
                    ["Count"] = 2,
                    ["Weight"] = 3
                }
            }
        },
        {
            ["Name"] = "Abyssal Trench",
            ["Rarity"] = "Mythic",
            ["Snap"] = 0.42,
            ["Floor"] = 0.22,
            ["Chest"] = "Abyss",
            ["Loot"] = nil,
            ["Loot"] = {
                {
                    ["Kind"] = "Bait",
                    ["Bait"] = "DivineBait",
                    ["Count"] = 1,
                    ["Weight"] = 0.35
                },
                {
                    ["Kind"] = "Skin",
                    ["Weight"] = 1
                },
                {
                    ["Kind"] = "Beast",
                    ["Weight"] = 1.2
                },
                {
                    ["Kind"] = "Bait",
                    ["Bait"] = "NeptunePearl",
                    ["Count"] = 2,
                    ["Weight"] = 5
                }
            }
        },
        {
            ["Name"] = "Kraken\'s Graveyard",
            ["Rarity"] = "Secret",
            ["Snap"] = 0.52,
            ["Floor"] = 0.35,
            ["Chest"] = "Kraken",
            ["Loot"] = nil,
            ["Loot"] = {
                {
                    ["Kind"] = "Bait",
                    ["Bait"] = "DivineBait",
                    ["Count"] = 1,
                    ["Weight"] = 0.7
                },
                {
                    ["Kind"] = "Skin",
                    ["Weight"] = 2
                },
                {
                    ["Kind"] = "Beast",
                    ["Weight"] = 2.5
                },
                {
                    ["Kind"] = "Bait",
                    ["Bait"] = "NeptunePearl",
                    ["Count"] = 3,
                    ["Weight"] = 6
                }
            }
        },
        {
            ["Name"] = "Leviathan\'s Rest",
            ["Rarity"] = "Divine",
            ["Snap"] = 0.62,
            ["Floor"] = 0.5,
            ["Chest"] = "Leviathan",
            ["Loot"] = nil,
            ["Loot"] = {
                {
                    ["Kind"] = "Bait",
                    ["Bait"] = "DivineBait",
                    ["Count"] = 1,
                    ["Weight"] = 2
                },
                {
                    ["Kind"] = "Skin",
                    ["Weight"] = 4
                },
                {
                    ["Kind"] = "Beast",
                    ["Weight"] = 6
                }
            }
        },
        {
            ["Name"] = "The Forgotten Deep",
            ["Rarity"] = "Godly",
            ["Snap"] = 0.74,
            ["Floor"] = 0.72,
            ["Chest"] = "Throne",
            ["Loot"] = nil,
            ["Loot"] = {
                {
                    ["Kind"] = "Bait",
                    ["Bait"] = "DivineBait",
                    ["Count"] = 1,
                    ["Weight"] = 5
                },
                {
                    ["Kind"] = "Skin",
                    ["Weight"] = 6
                },
                {
                    ["Kind"] = "Beast",
                    ["Weight"] = 10
                }
            }
        },
        {
            ["Name"] = "The Sea King\'s Throne",
            ["Rarity"] = "SeaKing",
            ["Snap"] = 0.92,
            ["Floor"] = 0.985,
            ["Chest"] = "Throne",
            ["Loot"] = nil,
            ["Loot"] = {
                {
                    ["Kind"] = "SeaKing",
                    ["Weight"] = 100
                }
            }
        }
    },
    ["Chests"] = {
        {
            ["Id"] = "Small",
            ["Name"] = "Treasure Chest",
            ["Min"] = 4,
            ["Max"] = 6,
            ["Scale"] = 0.42
        },
        {
            ["Id"] = "Big",
            ["Name"] = "Big Treasure Chest",
            ["Min"] = 10,
            ["Max"] = 14,
            ["Scale"] = 0.56
        },
        {
            ["Id"] = "Royal",
            ["Name"] = "Royal Chest",
            ["Min"] = 22,
            ["Max"] = 28,
            ["Scale"] = 0.74
        },
        {
            ["Id"] = "Hoard",
            ["Name"] = "Sunken Hoard",
            ["Min"] = 40,
            ["Max"] = 50,
            ["Scale"] = 0.86
        },
        {
            ["Id"] = "Vault",
            ["Name"] = "Neptune\'s Hoard",
            ["Min"] = 62,
            ["Max"] = 78,
            ["Scale"] = 1
        },
        {
            ["Id"] = "Abyss",
            ["Name"] = "Abyssal Hoard",
            ["Min"] = 105,
            ["Max"] = 125,
            ["Scale"] = 1.08
        },
        {
            ["Id"] = "Kraken",
            ["Name"] = "Kraken\'s Hoard",
            ["Min"] = 170,
            ["Max"] = 200,
            ["Scale"] = 1.16
        },
        {
            ["Id"] = "Leviathan",
            ["Name"] = "Leviathan\'s Hoard",
            ["Min"] = 280,
            ["Max"] = 330,
            ["Scale"] = 1.24
        },
        {
            ["Id"] = "Throne",
            ["Name"] = "The Forgotten Hoard",
            ["Min"] = 450,
            ["Max"] = 550,
            ["Scale"] = 1.32
        }
    },
    ["Shop"] = {
        {
            ["Id"] = "Kaiju",
            ["Name"] = "Kaiju Potion",
            ["Icon"] = "\240\159\166\150",
            ["Price"] = 60000,
            ["Kind"] = "Mutation",
            ["Mutation"] = "Kaiju",
            ["Tab"] = "Potions",
            ["Desc"] = "Pour it on one of your Sea Beasts: KAIJU, x25 cash! (on Leviathans and limited ones: up to 18x your best Sea Beast)"
        },
        {
            ["Id"] = "Singularity",
            ["Name"] = "Singularity Potion",
            ["Icon"] = "\240\159\140\128",
            ["Price"] = 20000,
            ["Kind"] = "Event",
            ["Event"] = "Singularity",
            ["Tab"] = "Potions",
            ["Desc"] = "Opens a Singularity for the whole server"
        },
        {
            ["Id"] = "Thunderstorm",
            ["Name"] = "Storm Potion",
            ["Icon"] = "\226\155\136",
            ["Price"] = 10000,
            ["Kind"] = "Event",
            ["Event"] = "Thunderstorm",
            ["Tab"] = "Potions",
            ["Desc"] = "Starts a Thunderstorm for the whole server"
        },
        {
            ["Id"] = "Luck",
            ["Name"] = "Luck Potion",
            ["Icon"] = "\240\159\141\128",
            ["Price"] = 6000,
            ["Kind"] = "Boost",
            ["Boost"] = "Luck",
            ["Minutes"] = 15,
            ["Tab"] = "Potions",
            ["Desc"] = "x2 Luck on every cast for 15 min"
        },
        {
            ["Id"] = "Eggs",
            ["Name"] = "Egg Potion",
            ["Icon"] = "\240\159\165\154",
            ["Price"] = 4000,
            ["Kind"] = "Boost",
            ["Boost"] = "Eggs",
            ["Minutes"] = 15,
            ["Tab"] = "Potions",
            ["Desc"] = "x3 egg chance for 15 min"
        },
        {
            ["Id"] = "PearlPack",
            ["Name"] = "Neptune\'s Pearls",
            ["Icon"] = "\240\159\144\154",
            ["Price"] = 9000,
            ["Kind"] = "Bait",
            ["Bait"] = "NeptunePearl",
            ["Count"] = 3,
            ["Tab"] = "Bait",
            ["Desc"] = "3 baits: x25 Luck, always a mutation and always a PERFECT cast"
        },
        {
            ["Id"] = "DivineBait",
            ["Name"] = "Divine Bait",
            ["Icon"] = "\240\159\140\159",
            ["Price"] = 90000,
            ["Kind"] = "Bait",
            ["Bait"] = "DivineBait",
            ["Count"] = 1,
            ["Tab"] = "Bait",
            ["Desc"] = "Your next catch is a DIVINE! (Titan Graveyard and Lost Atlantis; a Secret before them)"
        }
    },
    ["Packs"] = {
        {
            ["Id"] = "Pouch",
            ["Name"] = "Pouch of Doubloons",
            ["Doubloons"] = 6000,
            ["Robux"] = 99,
            ["Product"] = 3734007202
        },
        {
            ["Id"] = "Sack",
            ["Name"] = "Sack of Doubloons",
            ["Doubloons"] = 20000,
            ["Robux"] = 299,
            ["Product"] = 3734007314,
            ["More"] = 10
        },
        {
            ["Id"] = "Chest",
            ["Name"] = "Chest of Doubloons",
            ["Doubloons"] = 60000,
            ["Robux"] = 799,
            ["Product"] = 3734007404,
            ["More"] = 24
        },
        {
            ["Id"] = "Hoard",
            ["Name"] = "Neptune\'s Hoard",
            ["Doubloons"] = 175000,
            ["Robux"] = 1999,
            ["Product"] = 3734007479,
            ["More"] = 44
        }
    }
}
v_u_1.LairPackByProduct = {}
for _, v295 in ipairs(v_u_1.Lair.Packs) do
    if (v295.Product or 0) == 0 then
        continue
    end
    v_u_1.LairPackByProduct[v295.Product] = v295
end
v_u_1.RodSkins = {
    {
        ["Id"] = "Coral",
        ["Name"] = "Coral Reef",
        ["Desc"] = "Coral grows up it, a starfish on the grip and a pearl on top.",
        ["Price"] = 10000,
        ["Dark"] = nil,
        ["Light"] = nil,
        ["Accent"] = nil,
        ["Glow"] = nil,
        ["Sparkle"] = "Bubbles",
        ["Dark"] = Color3.fromRGB(10, 66, 92),
        ["Light"] = Color3.fromRGB(66, 196, 196),
        ["Accent"] = Color3.fromRGB(255, 120, 160),
        ["Glow"] = Color3.fromRGB(255, 120, 170)
    },
    {
        ["Id"] = "Frost",
        ["Name"] = "Frostbite",
        ["Desc"] = "Ice shards all the way up it, and a glowing ice crystal on top.",
        ["Price"] = 25000,
        ["Dark"] = nil,
        ["Light"] = nil,
        ["Accent"] = nil,
        ["Glow"] = nil,
        ["Material"] = nil,
        ["Sparkle"] = "Snow",
        ["Dark"] = Color3.fromRGB(56, 116, 186),
        ["Light"] = Color3.fromRGB(226, 248, 255),
        ["Accent"] = Color3.fromRGB(255, 255, 255),
        ["Glow"] = Color3.fromRGB(140, 225, 255),
        ["Material"] = Enum.Material.Ice
    },
    {
        ["Id"] = "Abyssal",
        ["Name"] = "Abyssal",
        ["Desc"] = "A dark tentacle winds up it under glowing runes, round a violet orb.",
        ["Price"] = 50000,
        ["Dark"] = nil,
        ["Light"] = nil,
        ["Accent"] = nil,
        ["Glow"] = nil,
        ["Sparkle"] = "Motes",
        ["Dark"] = Color3.fromRGB(16, 10, 30),
        ["Light"] = Color3.fromRGB(100, 62, 156),
        ["Accent"] = Color3.fromRGB(190, 90, 255),
        ["Glow"] = Color3.fromRGB(205, 110, 255)
    },
    {
        ["Id"] = "NeptuneGold",
        ["Name"] = "Neptune\'s Gold",
        ["Desc"] = "A crimson scepter in gold: gold bands set with pearls and rubies, and a golden clam holding a pink pearl.",
        ["Price"] = 100000,
        ["Dark"] = nil,
        ["Light"] = nil,
        ["Accent"] = nil,
        ["Glow"] = nil,
        ["Material"] = nil,
        ["Shine"] = 0.08,
        ["Sparkle"] = "Sparkles",
        ["Dark"] = Color3.fromRGB(96, 6, 26),
        ["Light"] = Color3.fromRGB(204, 26, 58),
        ["Accent"] = Color3.fromRGB(255, 192, 48),
        ["Glow"] = Color3.fromRGB(255, 180, 70),
        ["Material"] = Enum.Material.SmoothPlastic
    },
    {
        ["Id"] = "SunkenTreasure",
        ["Name"] = "Sunken Treasure",
        ["Desc"] = "Barnacles, seaweed and gold coins crust it, with a ruby on top.",
        ["FishOnly"] = true,
        ["Dark"] = nil,
        ["Light"] = nil,
        ["Accent"] = nil,
        ["Glow"] = nil,
        ["Shine"] = 0.08,
        ["Sparkle"] = "Coins",
        ["Dark"] = Color3.fromRGB(46, 30, 18),
        ["Light"] = Color3.fromRGB(196, 150, 72),
        ["Accent"] = Color3.fromRGB(250, 245, 232),
        ["Glow"] = Color3.fromRGB(255, 80, 112)
    },
    {
        ["Id"] = "Whale",
        ["Name"] = "Golden Whale",
        ["Desc"] = "Solid gold set with diamonds, a golden whale on top, and coins falling off it. Only in the Golden Whale Pack.",
        ["Pack"] = "Whale",
        ["Dark"] = nil,
        ["Light"] = nil,
        ["Accent"] = nil,
        ["Glow"] = nil,
        ["Material"] = nil,
        ["Shine"] = 0.12,
        ["Sparkle"] = "Coins",
        ["Dark"] = Color3.fromRGB(170, 104, 16),
        ["Light"] = Color3.fromRGB(255, 218, 96),
        ["Accent"] = Color3.fromRGB(236, 250, 255),
        ["Glow"] = Color3.fromRGB(150, 225, 255),
        ["Material"] = Enum.Material.SmoothPlastic
    },
    {
        ["Id"] = "WarBanner",
        ["Name"] = "War Banner",
        ["Desc"] = "Royal blue and steel with thick gold bands, and a red war banner with a gold crest flying from the top. Only won by the weekly clan war\'s top 100 clans.",
        ["ClanWar"] = true,
        ["Dark"] = nil,
        ["Light"] = nil,
        ["Accent"] = nil,
        ["Glow"] = nil,
        ["Material"] = nil,
        ["Shine"] = 0.15,
        ["Sparkle"] = "Sparkles",
        ["Dark"] = Color3.fromRGB(36, 66, 156),
        ["Light"] = Color3.fromRGB(176, 200, 244),
        ["Accent"] = Color3.fromRGB(255, 200, 60),
        ["Glow"] = Color3.fromRGB(255, 120, 90),
        ["Material"] = Enum.Material.Metal
    }
}
if v_u_1.CartoonOn then
    local v296 = v_u_1.RodSkins
    local v297 = {
        ["Id"] = "Rubber",
        ["Name"] = "Rubber Rod",
        ["Desc"] = "A stretchy cartoon rubber arm with the bait in its fist. Throw it and the arm stretches all the way down the lane, bouncing like rubber!",
        ["Pass"] = "RubberRod",
        ["Cast"] = "Stretch",
        ["Dark"] = nil,
        ["Light"] = nil,
        ["Accent"] = nil,
        ["Glow"] = nil,
        ["Material"] = nil,
        ["Shine"] = 0.04,
        ["Dark"] = Color3.fromRGB(150, 24, 22),
        ["Light"] = Color3.fromRGB(236, 72, 60),
        ["Accent"] = Color3.fromRGB(255, 208, 48),
        ["Glow"] = Color3.fromRGB(255, 120, 100),
        ["Material"] = Enum.Material.SmoothPlastic
    }
    table.insert(v296, v297)
end
v_u_1.RodSkinById = {}
function v_u_1.RodSkinOn(p298) -- name: RodSkinOn
    -- upvalues: (copy) v_u_1
    local v299
    if p298 then
        v299 = p298.RodSkin
    else
        v299 = p298
    end
    if type(v299) == "string" and v299 ~= "" then
        local v300 = p298.RodSkins
        if type(v300) == "table" and (p298.RodSkins[v299] and v_u_1.RodSkinById[v299]) then
            return v299
        end
    end
    return ""
end
for _, v301 in ipairs(v_u_1.RodSkins) do
    v_u_1.RodSkinById[v301.Id] = v301
    if not v301.Price then
        continue
    end
    local v302 = v_u_1.Lair.Shop
    local v303 = {
        ["Id"] = nil,
        ["Name"] = nil,
        ["Icon"] = "\240\159\142\163",
        ["Price"] = nil,
        ["Kind"] = "Skin",
        ["Skin"] = nil,
        ["Tab"] = "Skins",
        ["Desc"] = "A rod skin: any rod you hold wears it",
        ["Id"] = "Skin" .. v301.Id,
        ["Name"] = v301.Name,
        ["Price"] = v301.Price,
        ["Skin"] = v301.Id
    }
    table.insert(v302, v303)
end
v_u_1.LairSpotById = {}
v_u_1.LairShopById = {}
for _, v304 in ipairs(v_u_1.Lair.Spots) do
    v_u_1.LairSpotById[v304.Id] = v304
end
for _, v305 in ipairs(v_u_1.Lair.Shop) do
    v_u_1.LairShopById[v305.Id] = v305
end
v_u_1.LairSkills = {
    {
        ["Id"] = "Luck",
        ["Name"] = "Luck",
        ["Icon"] = "\240\159\141\128",
        ["Desc"] = "Eggs, pearls, rod skins, Sea Beasts and Divine Bait come up more often",
        ["Effect"] = "+%d%% rare catches",
        ["Levels"] = nil,
        ["Levels"] = {
            {
                ["Value"] = 0.12,
                ["Price"] = 2000
            },
            {
                ["Value"] = 0.24,
                ["Price"] = 5000
            },
            {
                ["Value"] = 0.36,
                ["Price"] = 10000
            },
            {
                ["Value"] = 0.48,
                ["Price"] = 20000
            },
            {
                ["Value"] = 0.6,
                ["Price"] = 40000
            }
        }
    },
    {
        ["Id"] = "Line",
        ["Name"] = "Line Strength",
        ["Icon"] = "\240\159\167\181",
        ["Desc"] = "Your line snaps less often on every GO DEEPER, all the way down",
        ["Effect"] = "-%d%% snap chance",
        ["Levels"] = nil,
        ["Levels"] = {
            {
                ["Value"] = 0.1,
                ["Price"] = 2000
            },
            {
                ["Value"] = 0.2,
                ["Price"] = 5000
            },
            {
                ["Value"] = 0.3,
                ["Price"] = 10000
            },
            {
                ["Value"] = 0.4,
                ["Price"] = 20000
            },
            {
                ["Value"] = 0.5,
                ["Price"] = 40000
            }
        }
    }
}
v_u_1.LairSkillById = {}
for _, v306 in ipairs(v_u_1.LairSkills) do
    v_u_1.LairSkillById[v306.Id] = v306
end
function v_u_1.LairSkillLevel(p307, p308) -- name: LairSkillLevel
    -- upvalues: (copy) v_u_1
    local v309 = v_u_1.LairSkillById[p308]
    local v310
    if type(p307) == "table" then
        local v311 = p307.LairSkills
        if type(v311) == "table" then
            v310 = p307.LairSkills or nil
        else
            v310 = nil
        end
    else
        v310 = nil
    end
    local v312
    if v309 then
        if v310 then
            v310 = v310[p308]
        end
        local v313 = tonumber(v310) or 0
        local v314 = math.floor(v313)
        local v315 = #v309.Levels
        v312 = math.clamp(v314, 0, v315) or 0
    else
        v312 = 0
    end
    return v312
end
function v_u_1.LairSkillValueAt(p316, p317) -- name: LairSkillValueAt
    -- upvalues: (copy) v_u_1
    local v318 = v_u_1.LairSkillById[p316]
    local v319 = tonumber(p317) or 0
    local v320 = math.floor(v319)
    local v321
    if v318 and v320 > 0 then
        local v322 = v318.Levels
        local v323 = #v318.Levels
        v321 = v322[math.min(v320, v323)].Value or 0
    else
        v321 = 0
    end
    return v321
end
function v_u_1.LairSnapChance(p324, p325, p326) -- name: LairSnapChance
    -- upvalues: (copy) v_u_1
    local v327 = v_u_1.Lair.Depths[p324]
    if not v327 then
        return nil
    end
    local v328 = tonumber(p326) or 0
    local v329 = math.clamp(v328, 0, 1)
    local v330 = v327.Snap * (v_u_1.Lair.Strength[p325] or 1) * (1 - v329)
    local v331 = v327.Floor or 0
    if p324 < #v_u_1.Lair.Depths then
        v331 = v331 * (1 - v329 / 2)
    end
    local v332 = math.max(v330, v331)
    return math.clamp(v332, 0, 0.99)
end
function v_u_1.LairSkill(p333, p334) -- name: LairSkill
    -- upvalues: (copy) v_u_1
    local v335 = v_u_1.LairSkillById[p334]
    local v336 = v_u_1.LairSkillLevel(p333, p334)
    return v336 > 0 and v335.Levels[v336].Value or 0
end
function v_u_1.WithMutation(p337, p338) -- name: WithMutation
    -- upvalues: (copy) v_u_1
    local v339 = { p338 }
    for v340 in string.gmatch(p337 or "", "[^,]+") do
        local v341 = v_u_1.TraitById[v340]
        if v341 and v341.Kind == "Mutation" then
            continue
        end
        table.insert(v339, v340)
    end
    return table.concat(v339, ",")
end
v_u_1.Aquarium = {
    ["LaunchAt"] = 1795273200,
    ["Counted"] = nil,
    ["Bonus"] = nil,
    ["Milestones"] = nil,
    ["Counted"] = {
        "Golden",
        "Ruby",
        "Diamond",
        "Rainbow"
    },
    ["Bonus"] = { "Omnipotent", "Kaiju" },
    ["Milestones"] = {
        {
            ["At"] = 5,
            ["Cash"] = 10,
            ["MinCash"] = 1000
        },
        {
            ["At"] = 10,
            ["Worms"] = 1
        },
        {
            ["At"] = 20,
            ["Luck"] = 15
        },
        {
            ["At"] = 30,
            ["Cash"] = 30,
            ["MinCash"] = 5000
        },
        {
            ["At"] = 40,
            ["Luck"] = 30,
            ["Worms"] = 1
        },
        {
            ["At"] = 50,
            ["Cash"] = 60,
            ["MinCash"] = 20000,
            ["Worms"] = 2
        },
        {
            ["At"] = 65,
            ["Luck"] = 60
        },
        {
            ["At"] = 80,
            ["Cash"] = 180,
            ["MinCash"] = 100000,
            ["Worms"] = 3
        },
        {
            ["At"] = 100,
            ["Cash"] = 600,
            ["MinCash"] = 500000,
            ["Worms"] = 5,
            ["Luck"] = 120
        }
    }
}
function v_u_1.AquariumOpen() -- name: AquariumOpen
    -- upvalues: (copy) v_u_1
    return game:GetService("RunService"):IsStudio() and game:GetService("ReplicatedStorage"):GetAttribute("StudioAquarium") == true and true or workspace:GetServerTimeNow() >= v_u_1.Aquarium.LaunchAt
end
function v_u_1.AquariumBest(p342) -- name: AquariumBest
    -- upvalues: (copy) v_u_1
    local v343 = type(p342) == "table" and p342 and p342 or {}
    local v344 = {}
    for _, v345 in ipairs(v_u_1.Biomes) do
        for _, v346 in ipairs(v345.Beasts) do
            table.insert(v344, v346)
        end
    end
    local v347 = {}
    local v348 = {}
    for _, v349 in ipairs(v_u_1.ExclusiveBeasts or {}) do
        local v350 = v349.Lane and v347 and v347 or v348
        table.insert(v350, v349)
    end
    for _, v351 in ipairs(v348) do
        table.insert(v344, v351)
    end
    for _, v352 in ipairs(v347) do
        table.insert(v344, v352)
    end
    local v353 = {}
    for v354, v355 in ipairs(v344) do
        local v356 = v343[v355.Id]
        if type(v356) ~= "table" then
            continue
        end
        local v357 = v_u_1.ShownRarity(v355)
        local v358 = v356.M
        local v359 = type(v358) == "table" and (v356.M or {}) or {}
        local v360 = "Normal"
        for v361 = #v_u_1.Mutations, 1, -1 do
            if not v359[v_u_1.Mutations[v361].Id] then
                continue
            end
            v360 = v_u_1.Mutations[v361].Id
        end
        local v362 = {
            ["id"] = v355.Id,
            ["mut"] = v360,
            ["rank"] = v357 and v357.Index or 0,
            ["at"] = v354
        }
        table.insert(v353, v362)
    end
    table.sort(v353, function(p363, p364)
        if p363.rank == p364.rank then
            return p363.at > p364.at
        else
            return p363.rank > p364.rank
        end
    end)
    return v353
end
function v_u_1.AquariumDone(p365) -- name: AquariumDone
    -- upvalues: (copy) v_u_1
    local v366 = type(p365) == "table" and p365 and p365 or {}
    local v367 = v_u_1.Aquarium.Counted
    local v368 = 0
    local v369 = 0
    local v370 = 0
    local v371 = 0
    for _, v372 in ipairs(v_u_1.Biomes) do
        for _, v373 in ipairs(v372.Beasts) do
            v368 = v368 + 1
            v369 = v369 + #v367
            local v374 = v366[v373.Id]
            if type(v374) ~= "table" then
                continue
            end
            v370 = v370 + 1
            local v375 = v374.M
            local v376 = type(v375) == "table" and (v374.M or {}) or {}
            for _, v377 in ipairs(v367) do
                if not v376[v377] then
                    continue
                end
                v371 = v371 + 1
            end
        end
    end
    return v368 <= 0 and 0 or v370 / v368 * 50 + (v369 > 0 and (v371 / v369 * 50 or 0) or 0), v370, v368, v371, v369
end
v_u_1.BiomeById = {}
v_u_1.RarityById = {}
v_u_1.BeastById = {}
v_u_1.RodById = {}
v_u_1.BaitById = {}
local v378 = 0
for v379, v380 in ipairs(v_u_1.Biomes) do
    v380.Index = v379
    v380.Beasts = {}
    v380.Start = v378
    v380.Length = v_u_1.BiomeLengths[v379]
    v378 = v378 + v380.Length
    local v381 = 1 + (v380.Start - v_u_1.DistanceBase) / v_u_1.StudsPerDoubling
    v380.Tier = math.max(1, v381)
    local v382 = v_u_1.BaseIncome * v_u_1.IncomeGrowth ^ (v380.Tier - 1) * (v380.IncomeTimes or 1)
    local v383
    if v382 < 100 then
        local v384 = v382 + 0.5
        v383 = math.floor(v384)
    else
        local v385 = math.log10(v382)
        local v386 = 10 ^ (math.floor(v385) - 1)
        local v387 = v382 / v386 + 0.5
        local v388 = math.floor(v387) * v386 + 0.5
        v383 = math.floor(v388)
    end
    v380.Base = v383
    v380.OddsScale = v_u_1.RodLuck(v380.Tier) * v_u_1.DepthLuck(v380.Start) * (v380.OddsTimes or 1)
    v380.DisplayScale = 2 ^ (v380.Tier - 1) * 2 ^ (v380.Start / 250)
    v_u_1.BiomeById[v380.Id] = v380
end
v_u_1.LaneLength = v378
for v389, v390 in ipairs(v_u_1.Rarities) do
    v390.Index = v389
    v_u_1.RarityById[v390.Id] = v390
end
v_u_1.AllRarities = table.clone(v_u_1.Rarities)
if v_u_1.Update3 then
    for _, v391 in ipairs(v_u_1.ShownRarities) do
        local v392 = v_u_1.AllRarities
        table.insert(v392, v391)
        v391.Index = #v_u_1.AllRarities
        v391.ShownOnly = true
        v_u_1.RarityById[v391.Id] = v391
    end
end
for _, v393 in ipairs(v_u_1.Beasts) do
    local v394 = v_u_1.BiomeById[v393.Biome]
    local v395 = v_u_1.RarityById[v393.Rarity]
    v393.Value = v394.Base * v395.Mult
    v393.Model = v393.Model or v393.Id
    local v396 = v394.Beasts
    table.insert(v396, v393)
    v_u_1.BeastById[v393.Id] = v393
end
for _, v397 in ipairs(v_u_1.Beasts) do
    if not v_u_1.HarderShown[v397.Label or v397.Rarity] then
        continue
    end
    local v398 = v_u_1.BiomeById[v397.Biome]
    v398.Harder = v398.Harder or {}
    v398.Harder[v397.Rarity] = v_u_1.HarderBy
end
for _, v399 in ipairs(v_u_1.ExclusiveBeasts) do
    v399.Exclusive = true
    v399.Value = v_u_1.BiomeById[v399.FloorOf].Base * v_u_1.RarityById[v399.Rarity].Mult
    v399.Model = v399.Model or v399.Id
    v_u_1.BeastById[v399.Id] = v399
end
function v_u_1.ShownRarity(p400) -- name: ShownRarity
    -- upvalues: (copy) v_u_1
    local v401 = type(p400) == "table" and p400 and p400 or v_u_1.BeastById[p400 or ""]
    if v401 then
        return v401.Label and v_u_1.RarityById[v401.Label] or v_u_1.RarityById[v401.Rarity or ""]
    else
        return nil
    end
end
function v_u_1.RarityInk(p402) -- name: RarityInk
    return p402.Ink or p402.Color
end
function v_u_1.ShownRarityIn(p403, p404) -- name: ShownRarityIn
    -- upvalues: (copy) v_u_1
    if type(p403) == "table" then
        p403 = p403.Id or p403
    end
    local v405 = v_u_1.Update3
    if v405 then
        v405 = (v_u_1.RarityLadder[p403 or ""] or {})[p404 or ""]
    end
    return v405 and v_u_1.RarityById[v405] or v_u_1.RarityById[p404 or ""]
end
function v_u_1.RarityText(p406, p407, p408) -- name: RarityText
    local v409 = p407 or p406.Id
    if p406.Glitch then
        local v410 = (utf8.len(v409) or #v409) - 1
        local v411 = math.max(1, v410)
        local v412 = 0
        local v413 = {}
        for _, v414 in utf8.codes(v409) do
            local v415 = utf8.char(v414)
            if v415 == " " then
                table.insert(v413, v415)
            else
                local v416 = Color3.fromHSV(((p408 or 0) + v412 / v411 * 0.85) % 1, 0.85, 1)
                local v417 = string.format
                local v418 = v416:ToHex()
                local v419 = p406.Color:ToHex()
                table.insert(v413, v417("<stroke color=\"#%s\" thickness=\"2.5\" joins=\"round\"><font color=\"#%s\">%s</font></stroke>", v418, v419, v415))
            end
            v412 = v412 + 1
        end
        return table.concat(v413)
    elseif p406.Edge then
        return string.format("<stroke color=\"#%s\" thickness=\"2.5\" joins=\"round\"><font color=\"#%s\">%s</font></stroke>", p406.Edge:ToHex(), p406.Color:ToHex(), v409)
    else
        return string.format("<font color=\"#%s\">%s</font>", p406.Color:ToHex(), v409)
    end
end
for v420, v421 in ipairs(v_u_1.Rods) do
    v421.Index = v420
    if v421.LuckTimes then
        v421.Luck = v_u_1.RodLuckTop * v421.LuckTimes
        v421.MutationLuck = v_u_1.MutationLuckTop * (v421.TraitTimes or 1)
        v421.SizeLuck = v_u_1.SizeLuckTop * (v421.TraitTimes or 1)
    else
        local v422 = v_u_1.RodLuck(v420) * 100 + 0.5
        v421.Luck = math.floor(v422) / 100
        v421.MutationLuck = v_u_1.RodTraitLuck(v420, v_u_1.MutationLuckTop)
        v421.SizeLuck = v_u_1.RodTraitLuck(v420, v_u_1.SizeLuckTop)
    end
    v421.Price = v421.FixedPrice or v_u_1.RodPrice(v421.AtTier or v420)
    v_u_1.RodById[v421.Id] = v421
end
for _, v423 in ipairs(v_u_1.ExclusiveRods) do
    v423.Exclusive = true
    v423.Index = v423.Tier
    v423.MutationLuck = v_u_1.RodTraitLuck(v423.Tier, v_u_1.MutationLuckTop)
    v423.SizeLuck = v_u_1.RodTraitLuck(v423.Tier, v_u_1.SizeLuckTop)
    v423.Price = 0
    v_u_1.RodById[v423.Id] = v423
end
function v_u_1.RodBefore(p424) -- name: RodBefore
    -- upvalues: (copy) v_u_1
    local v425 = v_u_1.RodById[p424]
    local v426 = v425 and not v425.Exclusive
    if v426 then
        v426 = table.find(v_u_1.Rods, v425)
    end
    return v426 and (v426 > 1 and v_u_1.Rods[v426 - 1]) or nil
end
for v427, v428 in ipairs(v_u_1.BarTiers) do
    v428.Index = v427
    v428.XP = v428.XPTimes and v_u_1.BarXP(v_u_1.GearTiers) * v428.XPTimes or v_u_1.BarXP(v427)
    v428.Price = v428.FixedPrice or v_u_1.BarPrice(v428.AtTier or v427)
end
for _, v429 in ipairs(v_u_1.PenTiers) do
    v429.Price = v_u_1.RodPrice(v429.AtTier)
end
for v430, v431 in ipairs(v_u_1.Baits) do
    v431.Index = v430
    local v432
    if v431.Infinite or v431.RobuxOnly then
        v432 = 0
    else
        local v433 = v_u_1.BaitPriceShare * v_u_1.RodPrice(v431.AtTier)
        if v433 < 100 then
            local v434 = v433 + 0.5
            v432 = math.floor(v434)
        else
            local v435 = math.log10(v433)
            local v436 = 10 ^ (math.floor(v435) - 1)
            local v437 = v433 / v436 + 0.5
            local v438 = math.floor(v437) * v436 + 0.5
            v432 = math.floor(v438)
        end
    end
    v431.Price = v432
    v_u_1.BaitById[v431.Id] = v431
end
v_u_1.SkinnedRods = {}
function v_u_1.RodModel(p439) -- name: RodModel
    -- upvalues: (copy) v_u_1
    local v440 = game:GetService("ReplicatedStorage"):FindFirstChild("Rods")
    if not v440 then
        return nil
    end
    local v441 = v440:FindFirstChild((p439 or "Wooden") .. "Rod")
    if v441 then
        return v441
    end
    local v_u_442 = v_u_1.RodById[p439 or ""]
    local v443 = v440:FindFirstChild("WoodenRod")
    if not (v_u_442 and (v_u_442.Skin and v443)) then
        return v443
    end
    local v444 = v_u_1.SkinnedRods[p439]
    if not v444 then
        local v_u_445 = v443:Clone()
        v_u_445.Name = p439 .. "Rod"
        local function v446()
            -- upvalues: (ref) v_u_445, (copy) v_u_442
            require(game:GetService("ReplicatedStorage").Shared.Looks).skinRod(v_u_445, v_u_442.Skin)
        end
        if not pcall(v446) then
            return v443
        end
        v_u_445:SetAttribute("RodSkin", nil)
        v_u_1.SkinnedRods[p439] = v_u_445
        v444 = v_u_445
    end
    return v444
end
v_u_1.RodPhotoScale = 2
function v_u_1.RodLuckFor(p447, p448) -- name: RodLuckFor
    -- upvalues: (copy) v_u_1
    local v449 = v_u_1.RodById[p447] or v_u_1.Rods[1]
    local v450 = v449.Luck
    local v451 = v449.MutationLuck
    local v452 = v449.SizeLuck
    if v449.BestTimes and p448 then
        local v453 = nil
        for v454, v456 in pairs(p448) do
            if v456 then
                local v456 = v_u_1.RodById[v454]
            end
            if not v456 or (v456.BestTimes or v453 and v456.Luck <= v453.Luck) then
                continue
            end
            v453 = v456
        end
        if v453 then
            local v457 = v453.Luck * v449.BestTimes
            v450 = math.max(v450, v457)
            local v458 = v453.MutationLuck
            v451 = math.max(v451, v458)
            local v459 = v453.SizeLuck
            v452 = math.max(v452, v459)
        end
    end
    return v450, v451, v452
end
v_u_1.TraitById = {}
for _, v460 in ipairs(v_u_1.Mutations) do
    v460.Kind = "Mutation"
    v_u_1.TraitById[v460.Id] = v460
end
for _, v461 in ipairs(v_u_1.Sizes) do
    v461.Kind = "Size"
    v_u_1.TraitById[v461.Id] = v461
end
for _, v462 in ipairs(v_u_1.EventMutations) do
    v462.Kind = "Event"
    v_u_1.TraitById[v462.Id] = v462
end
v_u_1.TraitById.Gold = v_u_1.TraitById.Golden
v_u_1.MutationById = v_u_1.TraitById
function v_u_1.TraitsOf(p463) -- name: TraitsOf
    -- upvalues: (copy) v_u_1
    local v464 = nil
    local v465 = nil
    local v466 = nil
    for v467 in string.gmatch(p463 or "", "[^,]+") do
        local v468 = v_u_1.TraitById[v467]
        if v468 and v468.Kind == "Mutation" then
            v465 = v468
        elseif v468 and v468.Kind == "Size" then
            v466 = v468
        else
            if not v468 or v468.Kind ~= "Event" then
                continue
            end
            v464 = v464 or {}
            if table.find(v464, v468) then
                continue
            end
            table.insert(v464, v468)
        end
    end
    return v465, v466, v464
end
function v_u_1.TraitWords(p469) -- name: TraitWords
    -- upvalues: (copy) v_u_1
    local v470, v471, v472 = v_u_1.TraitsOf(p469)
    local v473 = {}
    for _, v474 in ipairs(v472 or {}) do
        local v475 = {
            ["text"] = string.upper(v474.Id),
            ["color"] = v474.Color,
            ["trait"] = v474
        }
        table.insert(v473, v475)
    end
    for _, v476 in ipairs({ v470 or false, v471 or false }) do
        if not v476 then
            continue
        end
        local v477 = {
            ["text"] = v476 == v471 and v_u_1.SizeWord(p469) or string.upper(v476.Id),
            ["color"] = v476.Color,
            ["trait"] = v476
        }
        table.insert(v473, v477)
    end
    return v473
end
function v_u_1.SizeScale(p478) -- name: SizeScale
    -- upvalues: (copy) v_u_1
    local _, v479 = v_u_1.TraitsOf(p478)
    if not v479 then
        return 1
    end
    if v479.Id ~= "Infinite" then
        return v479.Scale or 1
    end
    local v480 = v_u_1.InfiniteSize
    local v481 = string.match
    local v482 = tonumber(v481(p478 or "", "~([%d%.]+)"))
    local v483
    if v482 then
        local v484 = v480.Min
        local v485 = v480.Max
        v483 = math.clamp(v482, v484, v485)
        if v483 then
            if v480.Shown then
                return v480.Shown[1] + (v483 - v480.Min) / (v480.Max - v480.Min) * (v480.Shown[2] - v480.Shown[1])
            else
                return v483 * (v480.Shrink or 1)
            end
        else
            v483 = v480.Min
            if v480.Shown then
                return v480.Shown[1] + (v483 - v480.Min) / (v480.Max - v480.Min) * (v480.Shown[2] - v480.Shown[1])
            else
                return v483 * (v480.Shrink or 1)
            end
        end
    else
        v483 = v480.Min
        if v480.Shown then
            return v480.Shown[1] + (v483 - v480.Min) / (v480.Max - v480.Min) * (v480.Shown[2] - v480.Shown[1])
        else
            return v483 * (v480.Shrink or 1)
        end
    end
end
function v_u_1.SizeWord(p486) -- name: SizeWord
    -- upvalues: (copy) v_u_1
    local _, v487 = v_u_1.TraitsOf(p486)
    if v487 then
        if v487.Id == "Infinite" then
            return string.format("INFINITE %.2fx", v_u_1.SizeScale(p486))
        else
            return string.upper(v487.Id)
        end
    else
        return nil
    end
end
function v_u_1.RollInfinite() -- name: RollInfinite
    -- upvalues: (copy) v_u_1
    local v488 = v_u_1.InfiniteSize
    local v489 = v_u_1.InfiniteSize
    local v490 = v489.Rarer
    local v491 = math.log(v490)
    local v492 = v489.Max / v489.Min
    local v493 = v491 / math.log(v492)
    local v494 = (v488.Min / v488.Max) ^ v493
    local v495 = v488.Min / (1 - math.random() * (1 - v494)) ^ (1 / v493) * 100 + 0.5
    local v496 = math.floor(v495) / 100
    local v497 = v488.Min
    local v498 = v488.Max
    return math.clamp(v496, v497, v498)
end
function v_u_1.InfiniteRarer(p499) -- name: InfiniteRarer
    -- upvalues: (copy) v_u_1
    local v500 = v_u_1.InfiniteSize
    local v501 = p499 or v500.Min
    local v502 = v500.Min
    local v503 = v500.Max
    local v504 = math.clamp(v501, v502, v503) / v500.Min
    local v505 = v_u_1.InfiniteSize
    local v506 = v505.Rarer
    local v507 = math.log(v506)
    local v508 = v505.Max / v505.Min
    return v504 ^ (v507 / math.log(v508))
end
local v_u_509 = nil
function v_u_1.ReachBiome(p510) -- name: ReachBiome
    -- upvalues: (ref) v_u_509, (copy) v_u_1
    if not v_u_509 then
        local v511 = workspace:FindFirstChild("Map")
        if v511 then
            v511 = v511:FindFirstChild("Areas")
        end
        local v512 = v_u_1.LedgeX + 1000
        local v513 = {}
        for _, v514 in ipairs(v_u_1.Biomes) do
            local v515
            if v511 then
                v515 = v511:FindFirstChild(v514.Area)
            else
                v515 = v511
            end
            local v516
            if v515 then
                v516 = v515:GetAttribute("WaterX0")
            else
                v516 = v515
            end
            if v515 then
                v515 = v515:GetAttribute("WaterX1")
            end
            if not (v516 and v515) then
                continue
            end
            table.insert(v513, {
                ["biome"] = v514,
                ["x0"] = v516,
                ["x1"] = v515
            })
            v512 = math.max(v512, v515)
        end
        if #v513 < #v_u_1.Biomes then
            return v_u_1.Biomes[1]
        end
        table.sort(v513, function(p517, p518)
            return p517.x0 < p518.x0
        end)
        v_u_509 = {
            ["list"] = v513,
            ["laneEnd"] = v512
        }
    end
    local v519 = v_u_1.CastDistanceFor(p510 or v_u_1.StartPower, 1, v_u_1.PowerBarMax)
    local v520 = v_u_509.laneEnd - v_u_1.LedgeX - 8
    local v521 = math.min(v519, v520)
    local v522 = v_u_1.LedgeX + v521
    for _, v523 in ipairs(v_u_509.list) do
        if v522 >= v523.x1 then
            continue
        end
        return v523.biome
    end
    return v_u_509.list[#v_u_509.list].biome
end
function v_u_1.LairOpen(p524) -- name: LairOpen
    -- upvalues: (copy) v_u_1
    local v525 = v_u_1.BiomeById[v_u_1.Lair.Reach]
    return v525 == nil and true or v_u_1.ReachBiome(p524).Index >= v525.Index, v525
end
function v_u_1.RainbowEggPool(p526) -- name: RainbowEggPool
    -- upvalues: (copy) v_u_1
    local v527 = v_u_1.RainbowEgg
    local v528 = p526 or v_u_1.Biomes[1]
    local v529 = { v528 }
    if v528.Index > 1 then
        local v530 = v_u_1.Biomes[v528.Index - 1]
        table.insert(v529, v530)
    end
    local v531 = {}
    local v532 = 0
    for _, v533 in ipairs(v529) do
        for _, v534 in ipairs(v533.Beasts) do
            local v535 = v_u_1.RarityById[v534.Rarity]
            local v536 = v527.TierStep ^ (v535.Index - 1)
            table.insert(v531, {
                ["beast"] = v534,
                ["rarity"] = v535,
                ["biome"] = v533,
                ["w"] = v536
            })
            v532 = v532 + v536
        end
    end
    for _, v537 in ipairs(v531) do
        v537.p = v537.w / v532
    end
    table.sort(v531, function(p538, p539)
        if p538.rarity.Index == p539.rarity.Index then
            return p538.biome.Index > p539.biome.Index
        else
            return p538.rarity.Index < p539.rarity.Index
        end
    end)
    return {
        ["areas"] = v529,
        ["list"] = v531
    }
end
function v_u_1.EggPool(p540) -- name: EggPool
    -- upvalues: (copy) v_u_1
    local v541 = {}
    for _, v542 in ipairs(v_u_1.Beasts) do
        if v542.Rarity ~= p540 or v542.Exclusive then
            continue
        end
        table.insert(v541, v542)
    end
    return v541
end
function v_u_1.AddSize(p543, p544, p545) -- name: AddSize
    -- upvalues: (copy) v_u_1
    if p544 then
        local v546 = p544.Id
        table.insert(p543, v546)
        if p544.Id == "Infinite" then
            local v547 = string.format
            local v548 = p545 or v_u_1.RollInfinite()
            table.insert(p543, v547("~%.2f", v548))
        end
    end
end
v_u_1.LimitedKaijuMult = 3
v_u_1.LimitedKaijuTimes = 15
v_u_1.LimitedKaijuTimesFor = {
    ["GhostLeviathan"] = 18,
    ["InkLeviathan"] = 18,
    ["AuroraSerpent"] = 18,
    ["AnomalyLeviathan"] = 17,
    ["PirateLeviathan"] = 17,
    ["ClanLeviathan"] = 17,
    ["GhostKraken"] = 17,
    ["SeaKing"] = 17
}
function v_u_1.LimitedKaijuTimesOf(p549) -- name: LimitedKaijuTimesOf
    -- upvalues: (copy) v_u_1
    if not (p549 and p549.BestTimes) then
        return v_u_1.LimitedKaijuMult
    end
    local v550 = v_u_1.LimitedKaijuTimesFor[p549.Id] or v_u_1.LimitedKaijuTimes
    local v551 = p549.BestTimes * v_u_1.LimitedKaijuMult
    return math.min(v551, v550)
end
function v_u_1.IsLimitedBeast(p552) -- name: IsLimitedBeast
    return p552 ~= nil and (p552.Exclusive or (p552.BestTimes or p552.Lane)) and true or false
end
function v_u_1.BeastValue(p553, p554, p555) -- name: BeastValue
    -- upvalues: (copy) v_u_1
    local v556 = v_u_1.BeastById[p553]
    if not v556 then
        return 0
    end
    local v557 = v556.Value
    local v558
    if p554 then
        v558 = string.match(p554, "@(%w+)")
    else
        v558 = p554
    end
    if v558 then
        v558 = v_u_1.BiomeById[v558]
    end
    if v558 then
        v557 = v558.Base * v_u_1.RarityById[v556.Rarity].Mult
    end
    local v559, v560, v561 = v_u_1.TraitsOf(p554)
    local v562
    if v559 == nil or v559.Id ~= "Kaiju" then
        v562 = false
    else
        v562 = v_u_1.IsLimitedBeast(v556)
    end
    if v556.BestTimes and p555 then
        local v563 = 0
        for _, v564 in pairs(p555) do
            local v565 = v_u_1.BeastById[v564.K]
            if not v565 or (v565.BestTimes or v565.Legend) then
                continue
            end
            local v566 = v_u_1.BeastValue
            local v567 = v564.K
            local v568 = v564.M
            v563 = math.max(v563, v566(v567, v568))
        end
        local v569 = v563 * (v562 and v_u_1.LimitedKaijuTimesOf(v556) / v_u_1.LimitedKaijuMult or v556.BestTimes)
        v557 = math.max(v557, v569)
    end
    if not v559 then
        if v560 then
            v557 = v557 * v560.Mult
        end
        for v575, v576 in ipairs(v561 or {}) do
            v557 = v557 * v576.Mult
        end
        return v557
    end
    local v572
    if v562 then
        local v573 = v559.Mult
        local v574 = v_u_1.LimitedKaijuMult
        v572 = math.min(v573, v574)
        if v572 then
            v557 = v557 * v572
        else
            v572 = v559.Mult
            v557 = v557 * v572
        end
    else
        v572 = v559.Mult
        v557 = v557 * v572
    end
    if v560 then
        v557 = v557 * v560.Mult
    end
    for v575, v576 in ipairs(v561 or {}) do
        v557 = v557 * v576.Mult
    end
    return v557
end
function v_u_1.TraitChances(p577, p578, p579) -- name: TraitChances
    local v580 = table.clone(p577)
    table.sort(v580, function(p581, p582)
        return p581.OneIn > p582.OneIn
    end)
    local v583 = 1
    local v584 = {}
    for _, v585 in ipairs(v580) do
        local v586 = v585.Cap or p579
        local v587 = p578 / v585.OneIn
        local v588 = math.min(v586, v587)
        local v589 = {
            ["trait"] = v585,
            ["p"] = v583 * v588
        }
        table.insert(v584, v589)
        v583 = v583 * (1 - v588)
    end
    table.insert(v584, {
        ["trait"] = nil,
        ["p"] = nil,
        ["p"] = v583
    })
    return v584
end
function v_u_1.SpeciesChances(p590, p591, p592, p593, p594) -- name: SpeciesChances
    -- upvalues: (copy) v_u_1
    local v595 = p592 or p590.OddsScale
    local v596 = {}
    local v597 = {}
    local v598 = p594 or "OneIn"
    for _, v599 in ipairs(p590.Beasts) do
        local v600 = v_u_1.RarityById[v599.Rarity]
        if not v596[v600.Id] then
            v596[v600.Id] = {}
            table.insert(v597, v600)
        end
        local v601 = v596[v600.Id]
        table.insert(v601, v599)
    end
    table.sort(v597, function(p602, p603)
        return p602.Index > p603.Index
    end)
    local v604 = 1
    local v605 = {}
    for v606, v607 in ipairs(v597) do
        local v608
        if v606 == #v597 then
            v608 = v604
        else
            local v609 = p593 and (p593[v607.Id] or 1) or 1
            local v610
            if v609 == (1 / 0) then
                v610 = 1
            else
                local v611 = v607.Cap or v_u_1.TierChanceCap
                local v612 = p591 * v609 / ((v607[v598] or v607.OneIn) * v595)
                v610 = math.min(v611, v612) / (p590.Harder and (p590.Harder[v607.Id] or 1) or 1)
            end
            v608 = v604 * v610
            v604 = v604 * (1 - v610)
        end
        local v613 = 0
        for _, v614 in ipairs(v596[v607.Id]) do
            v613 = v613 + (v614.Share or 1)
        end
        for _, v615 in ipairs(v596[v607.Id]) do
            local v616 = {
                ["beast"] = v615,
                ["rarity"] = v607,
                ["p"] = v608 * (v615.Share or 1) / v613
            }
            table.insert(v605, v616)
        end
    end
    return v605
end
function v_u_1.CounterCut(p617, p618, p619, p620) -- name: CounterCut
    -- upvalues: (copy) v_u_1
    local v621 = v_u_1.TraitChances(v_u_1.Mutations, p619, v_u_1.TraitChanceCap)
    local v622 = v_u_1.TraitChances(v_u_1.Sizes, p620, v_u_1.TraitChanceCap)
    local v623 = {}
    for _, v624 in ipairs(v_u_1.SpeciesChances(p617, p618)) do
        for _, v625 in ipairs(v621) do
            for _, v626 in ipairs(v622) do
                local v627 = v624.p * v625.p * v626.p
                if v627 <= 0 then
                    continue
                end
                table.insert(v623, v627)
            end
        end
    end
    table.sort(v623)
    local v628 = 1 / v_u_1.CounterEvery
    local v629 = 0
    for _, v630 in ipairs(v623) do
        if v628 <= v629 + v630 then
            return v630, (v628 - v629) / v630
        end
        v629 = v629 + v630
    end
    return (1 / 0), 1
end
function v_u_1.ChanceOf(p631, p632) -- name: ChanceOf
    for _, v633 in ipairs(p631) do
        if (v633.beast or v633.trait) ~= p632 then
            continue
        end
        return v633.p
    end
    return 0
end
function v_u_1.BonusLuck(p634) -- name: BonusLuck
    -- upvalues: (copy) v_u_1
    for _, v635 in ipairs(v_u_1.BonusCasts) do
        if p634 <= 0 or p634 % v635.Every ~= 0 then
            continue
        end
        return v635.Luck
    end
    return 1
end
function v_u_1.PityLuck(p636, p637) -- name: PityLuck
    -- upvalues: (copy) v_u_1
    local v638 = {}
    for _, v639 in ipairs(v_u_1.Pity or {}) do
        local v640
        if type(p636) == "table" then
            local v641 = p636[v639.Rarity]
            v640 = tonumber(v641) or 0
        else
            v640 = 0
        end
        if v639.Guarantee then
            local v642 = p637 and p637.Harder
            if v642 then
                v642 = p637.Harder[v639.Rarity]
            end
            local v643 = v640 + 1
            local v644
            if v642 then
                local v645 = v639.Guarantee * v642 + 0.5
                v644 = math.floor(v645)
                if v644 then
                    if v644 > v643 then
                        continue
                    end
                    v638[v639.Rarity] = (1 / 0)
                else
                    v644 = v639.Guarantee
                    if v644 > v643 then
                        continue
                    end
                    v638[v639.Rarity] = (1 / 0)
                end
            else
                v644 = v639.Guarantee
                if v644 > v643 then
                    continue
                end
                v638[v639.Rarity] = (1 / 0)
            end
        else
            if v639.Start >= v640 then
                continue
            end
            local v646 = v639.Rarity
            local v647 = v639.Max
            local v648 = v640 - v639.Start
            local v649 = v639.Full - v639.Start
            local v650 = v648 / math.max(1, v649)
            v638[v646] = v647 ^ math.clamp(v650, 0, 1)
        end
    end
    return v638
end
function v_u_1.ReelChances(p651, p652, p653) -- name: ReelChances
    -- upvalues: (copy) v_u_1
    local v654 = math.max(1, p652 or 1)
    local v655 = 0
    local v656 = 1
    local v657 = {}
    for _, v658 in ipairs(p651) do
        v655 = v655 + v658.Weight
    end
    for v659 = #p651, 1, -1 do
        local v660 = p651[v659]
        local v661
        if v659 == 1 or v655 <= 0 then
            v661 = v656
            v656 = 0
        else
            local v662 = v660.Weight / v655
            local v663 = p653 and (p653[v660.Id] or 1) or 1
            local v664
            if v663 == (1 / 0) then
                v664 = 1
            else
                local v665 = v660.Cap or v_u_1.TierChanceCap
                local v666 = math.max(v665, v662)
                local v667 = v662 * v654 * v663
                v664 = math.min(v666, v667)
            end
            v661 = v656 * v664
            v656 = v656 * (1 - v664)
        end
        v657[v659] = {
            ["Id"] = v660.Id,
            ["p"] = v661
        }
        v655 = v655 - v660.Weight
    end
    return v657
end
function v_u_1.HarderReel(p668, p669) -- name: HarderReel
    -- upvalues: (copy) v_u_1
    if p669 then
        p669 = p669.Harder
    end
    if not p669 then
        return p668
    end
    local v670 = {}
    for _, v671 in ipairs(p668) do
        local v672 = p669[v671.Id]
        if v672 then
            local v673 = table.clone(v671)
            v673.Weight = v671.Weight / v672
            v673.Cap = (v671.Cap or v_u_1.TierChanceCap) / v672
            table.insert(v670, v673)
        else
            table.insert(v670, v671)
        end
    end
    return v670
end
function v_u_1.SecretPityAt(p674) -- name: SecretPityAt
    -- upvalues: (copy) v_u_1
    local v675 = v_u_1.SecretCast
    if v675 then
        v675 = v_u_1.SecretCast.SecretPity
    end
    local v676 = v675 and (p674 and p674.Harder)
    if v676 then
        v676 = p674.Harder.Secret
    end
    if v676 then
        local v677 = v675 * v676 + 0.5
        v675 = math.floor(v677) or v675
    end
    return v675
end
for v678, v679 in ipairs(v_u_1.LuckTiers) do
    v679.Index = v678
end
function v_u_1.LuckTier(p680) -- name: LuckTier
    -- upvalues: (copy) v_u_1
    local v681 = nil
    for _, v682 in ipairs(v_u_1.LuckTiers) do
        if v682.Min > p680 then
            continue
        end
        v681 = v682
    end
    return v681
end
function v_u_1.BeastName(p683) -- name: BeastName
    -- upvalues: (copy) v_u_1
    local v_u_684 = v_u_1.BeastById[p683]
    if v_u_684 then
        local v688, v689 = pcall(function()
            -- upvalues: (copy) v_u_684
            local v685 = game:GetService("ReplicatedStorage")
            local v686 = v685:FindFirstChild("CreatureNames")
            if v686 then
                v686 = v686:GetAttribute(v_u_684.Model)
            end
            if v686 then
                return v686
            end
            local v687 = v685.Creatures:FindFirstChild(v_u_684.Model)
            if v687 then
                v687 = v687:GetAttribute("DisplayName")
            end
            return v687
        end)
        return v688 and v689 and v689 or (v_u_684.Name or p683)
    end
    local v690 = v_u_1.NestRideById
    if v690 then
        v690 = v_u_1.NestRideById[p683]
    end
    if v690 then
        p683 = v690.Name or p683
    end
    return p683
end
function v_u_1.IsDoubleCatch(p691) -- name: IsDoubleCatch
    -- upvalues: (copy) v_u_1
    local v692 = v_u_1.BeastById[p691]
    local v693
    if v692 == nil or v692.From ~= "Air" then
        v693 = false
    else
        v693 = v692.Rarity == "Secret"
    end
    return v693
end
v_u_1.DayNight = {
    ["Day"] = 600,
    ["Night"] = 300,
    ["Change"] = 1.2,
    ["DaySky"] = "Blue Sky",
    ["NightSky"] = "Simple Sunset Sky",
    ["DayLook"] = nil,
    ["DayLook"] = {
        ["Lighting"] = {
            ["Brightness"] = 2.9,
            ["Ambient"] = nil,
            ["OutdoorAmbient"] = nil,
            ["ColorShift_Top"] = nil,
            ["Ambient"] = Color3.new(0.37, 0.36, 0.38),
            ["OutdoorAmbient"] = Color3.new(0.6, 0.6, 0.63),
            ["ColorShift_Top"] = Color3.new(1, 0.95, 0.86)
        },
        ["Atmosphere"] = {
            ["Color"] = nil,
            ["Decay"] = nil,
            ["Density"] = 0.24,
            ["Haze"] = 0.6,
            ["Glare"] = 0.3,
            ["Color"] = Color3.new(0.82, 0.89, 0.98),
            ["Decay"] = Color3.new(0.58, 0.7, 0.88)
        },
        ["ColorGrade"] = {
            ["TintColor"] = nil,
            ["Saturation"] = 0.12,
            ["TintColor"] = Color3.new(1, 1, 1)
        }
    }
}
v_u_1.Clans = {
    ["MaxMembers"] = 30,
    ["BigPass"] = 2104331509,
    ["BigMore"] = 10,
    ["BigPass2"] = 2107596265,
    ["BigMore2"] = 10,
    ["AskEvery"] = 7200,
    ["AskLife"] = 43200,
    ["NameMin"] = 3,
    ["NameMax"] = 16,
    ["PowerSteps"] = {
        0,
        1000,
        10000,
        100000,
        1000000,
        10000000,
        100000000,
        1000000000,
        10000000000,
        100000000000,
        1000000000000,
        10000000000000,
        100000000000000,
        1000000000000000,
        1e16,
        1e17,
        1e18
    },
    ["CatchPoints"] = {
        ["Common"] = 1,
        ["Uncommon"] = 2,
        ["Rare"] = 3,
        ["Epic"] = 5,
        ["Legendary"] = 8,
        ["Mythic"] = 12,
        ["Secret"] = 20,
        ["Divine"] = 35,
        ["Godly"] = 50,
        ["Eternal"] = 75,
        ["Anomaly"] = 100
    },
    ["MutatedTimes"] = 2,
    ["DoubloonsPerPoint"] = 10,
    ["DoubloonsDaily"] = 5000,
    ["ActiveDays"] = 2,
    ["CastsPerMinute"] = 4.5,
    ["Crew"] = 0.7,
    ["Bounties"] = {
        {
            ["Tier"] = "Easy",
            ["Minutes"] = 25,
            ["Points"] = 30,
            ["Cash"] = 20,
            ["Least"] = 5000
        },
        {
            ["Tier"] = "Medium",
            ["Minutes"] = 60,
            ["Odds"] = 10,
            ["Points"] = 80,
            ["Cash"] = 45,
            ["Least"] = 15000,
            ["Luck"] = 15
        },
        {
            ["Tier"] = "Hard",
            ["Minutes"] = 140,
            ["Odds"] = 50,
            ["Points"] = 200,
            ["Cash"] = 90,
            ["Least"] = 40000,
            ["Bait"] = "JackpotBait",
            ["BaitCount"] = 1
        }
    },
    ["Squad"] = {
        ["Tier"] = "Squad",
        ["Minutes"] = 120,
        ["Odds"] = 30,
        ["Points"] = 150,
        ["Cash"] = 150,
        ["Least"] = 60000,
        ["Luck"] = 30,
        ["Bait"] = "JackpotBait",
        ["BaitCount"] = 2
    },
    ["TagMin"] = 2,
    ["TagMax"] = 5,
    ["RenameGold"] = 500,
    ["RenameEvery"] = 604800,
    ["Daily"] = {
        ["Min"] = 50,
        ["Worms"] = nil,
        ["Eggs"] = nil,
        ["Baits"] = nil,
        ["Extra"] = nil,
        ["Cash"] = 90,
        ["Least"] = 30000,
        ["Bait"] = "JackpotBait",
        ["BaitCount"] = 1,
        ["Played"] = 1,
        ["Worms"] = {
            10,
            6,
            5,
            4,
            3,
            2,
            2,
            2,
            2,
            2
        },
        ["Eggs"] = {
            "Abyss",
            "Abyss",
            "Abyss",
            "Deep",
            "Deep"
        },
        ["Baits"] = {
            3,
            2,
            2,
            1,
            1
        },
        ["Extra"] = {
            {
                ["DivineBait"] = 1,
                ["NeptunePearl"] = 2
            },
            {
                ["NeptunePearl"] = 2
            },
            {
                ["NeptunePearl"] = 1
            }
        }
    },
    ["Weekly"] = {
        ["Min"] = 300,
        ["Beasts"] = nil,
        ["Worms"] = nil,
        ["Eggs"] = nil,
        ["Baits"] = nil,
        ["Extra"] = nil,
        ["Cash"] = 180,
        ["Least"] = 100000,
        ["Bait"] = "JackpotBait",
        ["BaitCount"] = 1,
        ["Played"] = 3,
        ["Top100"] = nil,
        ["Beasts"] = { "Leviathan" },
        ["Worms"] = {
            40,
            30,
            25,
            20,
            15,
            8,
            8,
            6,
            6,
            6
        },
        ["Eggs"] = {
            "Secret",
            "Secret",
            "Secret",
            "Abyss",
            "Abyss",
            "Deep",
            "Deep",
            "Deep",
            "Deep",
            "Deep"
        },
        ["Baits"] = {
            5,
            4,
            3,
            2,
            2,
            1,
            1,
            1,
            1,
            1
        },
        ["Extra"] = {
            {
                ["DivineBait"] = 5,
                ["NeptunePearl"] = 5
            },
            {
                ["DivineBait"] = 4,
                ["NeptunePearl"] = 4
            },
            {
                ["DivineBait"] = 3,
                ["NeptunePearl"] = 3
            },
            {
                ["DivineBait"] = 2,
                ["NeptunePearl"] = 2
            },
            {
                ["DivineBait"] = 2,
                ["NeptunePearl"] = 2
            }
        },
        ["Top100"] = {
            ["To"] = 100,
            ["From"] = 2970,
            ["Skin"] = "WarBanner",
            ["Worms"] = 5
        }
    },
    ["Emblems"] = {
        {
            ["Id"] = "Leviathan",
            ["Beast"] = "Leviathan",
            ["Focus"] = Vector3.new(0, 0.1, -0.4),
            ["Zoom"] = 0.5
        },
        {
            ["Id"] = "Kraken",
            ["Beast"] = "Kraken",
            ["Zoom"] = 0.62
        },
        {
            ["Id"] = "Megalodon",
            ["Beast"] = "Megalodon",
            ["Focus"] = Vector3.new(0, 0, -0.25),
            ["Zoom"] = 0.58
        },
        {
            ["Id"] = "Charybdis",
            ["Beast"] = "Charybdis",
            ["Focus"] = Vector3.new(0.3, -0.12, 0),
            ["Zoom"] = 0.72
        },
        {
            ["Id"] = "Hydrax",
            ["Beast"] = "Hydrax",
            ["Focus"] = Vector3.new(0.35, -0.2, 0),
            ["Zoom"] = 0.74
        },
        {
            ["Id"] = "MechaKaiju",
            ["Beast"] = "MechaKaiju",
            ["Focus"] = Vector3.new(0, 0.15, 0),
            ["Zoom"] = 0.6
        },
        {
            ["Id"] = "Bloop",
            ["Beast"] = "Bloop",
            ["Focus"] = Vector3.new(0, 0, -0.2),
            ["Zoom"] = 0.58
        },
        {
            ["Id"] = "Gulper",
            ["Beast"] = "Gulper",
            ["Focus"] = Vector3.new(0, 0, -0.2),
            ["Zoom"] = 0.58
        },
        {
            ["Id"] = "Ningen",
            ["Beast"] = "Ningen",
            ["Focus"] = Vector3.new(0, 0.3, 0),
            ["Zoom"] = 0.55
        },
        {
            ["Id"] = "DockWatcher",
            ["Beast"] = "DockWatcher",
            ["Focus"] = Vector3.new(0, 0.4, 0),
            ["Zoom"] = 0.5
        },
        {
            ["Id"] = "BeaconWalker",
            ["Beast"] = "BeaconWalker",
            ["Focus"] = Vector3.new(0, 0.45, 0),
            ["Zoom"] = 0.46
        },
        {
            ["Id"] = "ReefStalker",
            ["Beast"] = "ReefStalker",
            ["Focus"] = Vector3.new(0, 0.35, 0),
            ["Zoom"] = 0.5
        }
    },
    ["Colors"] = {
        Color3.fromRGB(226, 62, 62),
        Color3.fromRGB(246, 140, 36),
        Color3.fromRGB(240, 200, 46),
        Color3.fromRGB(76, 196, 74),
        Color3.fromRGB(40, 190, 204),
        Color3.fromRGB(52, 114, 236),
        Color3.fromRGB(146, 82, 236),
        Color3.fromRGB(236, 92, 192)
    },
    ["Boosts"] = {
        {
            ["Days"] = 7,
            ["Product"] = 3734023496,
            ["Robux"] = 149
        },
        {
            ["Days"] = 30,
            ["Product"] = 3734023551,
            ["Robux"] = 449
        }
    },
    ["BoostBounty"] = {
        ["Tier"] = "Boost",
        ["Minutes"] = 30,
        ["Points"] = 0,
        ["Cash"] = 60,
        ["Least"] = 20000,
        ["Luck"] = 20
    },
    ["BoostLuck"] = 0.1,
    ["BoostLuckMax"] = 0.5,
    ["Blocked"] = {
        "fuck",
        "fuk",
        "fck",
        "shit",
        "bitch",
        "btch",
        "cunt",
        "dick",
        "pussy",
        "penis",
        "vagina",
        "boob",
        "tits",
        "titty",
        "porn",
        "sex",
        "nude",
        "naked",
        "slut",
        "whore",
        "nigg",
        "niga",
        "nigr",
        "fag",
        "retard",
        "killyourself",
        "suicide",
        "nazi",
        "hitler",
        "kkk",
        "isis",
        "cocaine",
        "drug",
        "bastard",
        "piss",
        "wank",
        "jizz",
        "cum",
        "dildo",
        "milf",
        "thot",
        "hentai",
        "onlyfans",
        "pedophile",
        "molest",
        "grope",
        "stfu",
        "wtf",
        "asshole",
        "roblox",
        "admin",
        "moderator",
        "official",
        "chillshark",
        "developer"
    },
    ["BlockedWords"] = {
        ["mod"] = true,
        ["mods"] = true,
        ["staff"] = true,
        ["owner"] = true,
        ["dev"] = true,
        ["devs"] = true,
        ["system"] = true,
        ["server"] = true,
        ["support"] = true,
        ["hell"] = true,
        ["ass"] = true,
        ["hoe"] = true,
        ["hoes"] = true
    }
}
v_u_1.Clans.BoostByProduct = {}
for _, v694 in ipairs(v_u_1.Clans.Boosts) do
    if v694.Product == 0 then
        continue
    end
    v_u_1.Clans.BoostByProduct[v694.Product] = v694
end
v_u_1.Pirates = {
    ["On"] = false,
    ["First"] = nil,
    ["Every"] = nil,
    ["Offset"] = 38,
    ["Coming"] = 10,
    ["Battle"] = 90,
    ["Leave"] = 8,
    ["Gap"] = 0.4,
    ["HitsBase"] = 30,
    ["HitsPerPlayer"] = 45,
    ["DoubloonsBase"] = 150,
    ["DoubloonsPerHit"] = 5,
    ["DoubloonsMax"] = 600,
    ["CashMinutes"] = 5,
    ["CashMin"] = 250,
    ["MVPBait"] = "JackpotBait",
    ["First"] = { 480, 900 },
    ["Every"] = { 1500, 2400 }
}
v_u_1.Trading = {
    ["On"] = true,
    ["Reach"] = "Cosmic",
    ["MaxItems"] = 8,
    ["Countdown"] = 5,
    ["Unfair"] = 2,
    ["WarnRarity"] = "Secret",
    ["WarnOneIn"] = 100000,
    ["Limited"] = false,
    ["RequestGap"] = 10,
    ["RequestsPerMinute"] = 6,
    ["RequestTimeout"] = 30,
    ["PromptDistance"] = 8
}
function v_u_1.TradingOn() -- name: TradingOn
    -- upvalues: (copy) v_u_1
    local v695
    if v_u_1.Update3 == true then
        v695 = v_u_1.Trading.On == true
    else
        v695 = false
    end
    return v695
end
function v_u_1.TradeOpen(p696) -- name: TradeOpen
    -- upvalues: (copy) v_u_1
    local v697 = v_u_1.Trading.Reach and v_u_1.BiomeById[v_u_1.Trading.Reach] or v_u_1.Biomes[#v_u_1.Biomes]
    return v_u_1.ReachBiome(p696).Index >= v697.Index, v697
end
function v_u_1.TradeValue(p698, p699, p700) -- name: TradeValue
    -- upvalues: (copy) v_u_1
    if p698 ~= "Pet" then
        return v_u_1.BeastValue(p699, p700) * v_u_1.SellSeconds
    end
    local v701 = v_u_1.Pets.Bonus[p699]
    return not v701 or (v701.Luck or v701.Cash) or 0
end
function v_u_1.TradeOneIn(p702, p703, p704) -- name: TradeOneIn
    -- upvalues: (copy) v_u_1
    if p702 == "Pet" then
        local v705 = v_u_1.NestRideById[p703]
        local v706
        if v705 then
            v706 = v_u_1.NestEggById[v705.Egg]
        else
            v706 = v705
        end
        if v706 and (v705.Chance or 0) > 0 then
            return (v706.OneIn or v_u_1.Nest.CatchOneIn) / v705.Chance * (v_u_1.IsShiny and v_u_1.IsShiny(p704) and (v_u_1.ShinyPetOneIn or 1) or 1)
        else
            return nil
        end
    else
        local v707 = v_u_1.BeastById[p703]
        local v708 = v707 and not v707.Exclusive
        if v708 then
            v708 = v_u_1.BiomeById[v707.Biome]
        end
        if not v708 then
            return nil
        end
        local v709, v710, v711 = v_u_1.TraitsOf(p704)
        local v712 = v_u_1.ChanceOf(v_u_1.SpeciesChances(v708, 1, v708.DisplayScale, nil, "ShowOneIn"), v707) * v_u_1.TraitOdds(v709, v710, 1, 1)
        for _, v713 in ipairs(v711 or {}) do
            v712 = v712 * ((v_u_1.EventById[v713.Event] or {}).Chance or 1)
        end
        if v710 and v710.Id == "Infinite" then
            local v714 = v_u_1.InfiniteRarer
            local v715 = string.match
            v712 = v712 / v714((tonumber(v715(p704 or "", "~([%d%.]+)"))))
        end
        return v712 > 0 and 1 / v712 or nil
    end
end
function v_u_1.TradeRarity(p716, p717) -- name: TradeRarity
    -- upvalues: (copy) v_u_1
    if p716 ~= "Pet" then
        return v_u_1.ShownRarity(p717) or v_u_1.Rarities[1]
    end
    local v718 = v_u_1.NestRideById[p717]
    return v_u_1.RarityById[v718 and v718.Rarity or ""] or v_u_1.Rarities[1]
end
require(script.Parent:WaitForChild("TrailsConfig"))(v_u_1)
require(script.Parent:WaitForChild("Update4Config"))(v_u_1)
require(script.Parent:WaitForChild("LegendConfig"))(v_u_1)
require(script.Parent:WaitForChild("FrozenConfig"))(v_u_1)
require(script.Parent:WaitForChild("AbuseEventsConfig"))(v_u_1)
function v_u_1.TrailsOn() -- name: TrailsOn
    -- upvalues: (copy) v_u_1
    local v719
    if v_u_1.Update3 == true then
        v719 = v_u_1.TrailShop.On == true
    else
        v719 = false
    end
    return v719
end
function v_u_1.PaidRandom(p720) -- name: PaidRandom
    -- upvalues: (copy) v_u_1
    if type(p720) ~= "number" or p720 == 0 then
        return false
    end
    local v721 = v_u_1.PaidRandomSet
    if not v721 then
        local v722 = {}
        local v723 = v_u_1.RainbowWormPacks
        v721 = v722
        for _, v724 in ipairs(v723 or {}) do
            local v725 = v724.Id
            if type(v725) ~= "number" or v725 == 0 then
                continue
            end
            v721[v725] = true
        end
        local v726 = v_u_1.JackpotPacks
        for _, v727 in ipairs(v726 or {}) do
            local v728 = v727.Id
            if type(v728) ~= "number" or v728 == 0 then
                continue
            end
            v721[v728] = true
        end
        local v729 = v_u_1.RainbowEgg
        if v729 then
            v729 = v_u_1.RainbowEgg.Products
        end
        for _, v730 in ipairs(v729 or {}) do
            local v731 = v730.Id
            if type(v731) ~= "number" or v731 == 0 then
                continue
            end
            v721[v731] = true
        end
        local v732 = v_u_1.EnchantedEgg
        if v732 then
            v732 = v_u_1.EnchantedEgg.Products
        end
        for _, v733 in ipairs(v732 or {}) do
            local v734 = v733.Id
            if type(v734) ~= "number" or v734 == 0 then
                continue
            end
            v721[v734] = true
        end
        local v735 = v_u_1.Egg
        if v735 then
            v735 = v_u_1.Egg.Products
        end
        for _, v736 in ipairs(v735 or {}) do
            local v737 = v736.Id
            if type(v737) ~= "number" or v737 == 0 then
                continue
            end
            v721[v737] = true
        end
        for _, v738 in ipairs(v_u_1.NestEggs or {}) do
            local v739 = v738.Products
            for _, v740 in ipairs(v739 or {}) do
                local v741 = v740.Id
                if type(v741) ~= "number" or v741 == 0 then
                    continue
                end
                v721[v741] = true
            end
        end
        for _, v742 in ipairs(v_u_1.Baits or {}) do
            local v743 = v742.Robux
            if type(v743) ~= "number" or v743 == 0 then
                continue
            end
            v721[v743] = true
        end
        for _, v744 in ipairs(v_u_1.Rods or {}) do
            local v745 = v744.Robux
            if type(v745) ~= "number" or v745 == 0 then
                continue
            end
            v721[v745] = true
        end
        local v746 = v_u_1.Boosts
        for _, v747 in ipairs(v746 or {}) do
            local v748 = v747.Id
            if type(v748) ~= "number" or v748 == 0 then
                continue
            end
            v721[v748] = true
        end
        local v749 = v_u_1.ServerBoosts
        for _, v750 in ipairs(v749 or {}) do
            local v751 = v750.Id
            if type(v751) ~= "number" or v751 == 0 then
                continue
            end
            v721[v751] = true
        end
        local v752 = v_u_1.ServerLuck
        if v752 then
            v752 = v_u_1.ServerLuck.Id
        end
        if type(v752) == "number" and v752 ~= 0 then
            v721[v752] = true
        end
        local v753 = v_u_1.EggIncense
        if v753 then
            v753 = v_u_1.EggIncense.Id
        end
        if type(v753) == "number" and v753 ~= 0 then
            v721[v753] = true
        end
        local v754 = v_u_1.StarterPack
        if v754 then
            v754 = v_u_1.StarterPack.Id
        end
        if type(v754) == "number" and v754 ~= 0 then
            v721[v754] = true
        end
        local v755 = v_u_1.LegendLure
        if v755 then
            v755 = v_u_1.LegendLure.Id
        end
        if type(v755) == "number" and v755 ~= 0 then
            v721[v755] = true
        end
        local v756 = v_u_1.SecretUpgradeShop
        local v757 = v756 and v756.Once
        if v757 then
            v757 = v756.Once.Id
        end
        if type(v757) == "number" and v757 ~= 0 then
            v721[v757] = true
        end
        local v758 = v756 and v756.Bundle
        if v758 then
            v758 = v756.Bundle.Id
        end
        if type(v758) == "number" and v758 ~= 0 then
            v721[v758] = true
        end
        local v759 = v756 and v756.Respin
        if v759 then
            v759 = v756.Respin.Id
        end
        if type(v759) == "number" and v759 ~= 0 then
            v721[v759] = true
        end
        local v760 = v_u_1.Events
        for _, v761 in ipairs(v760 or {}) do
            local v762 = v761.Product
            if type(v762) ~= "number" or v762 == 0 then
                continue
            end
            v721[v762] = true
        end
        local v763 = v_u_1.Clans
        if v763 then
            v763 = v_u_1.Clans.Boosts
        end
        for _, v764 in ipairs(v763 or {}) do
            local v765 = v764.Product
            if type(v765) ~= "number" or v765 == 0 then
                continue
            end
            v721[v765] = true
        end
        local v766 = v_u_1.Lair
        if v766 then
            v766 = v_u_1.Lair.Packs
        end
        for _, v767 in ipairs(v766 or {}) do
            local v768 = v767.Product
            if type(v768) ~= "number" or v768 == 0 then
                continue
            end
            v721[v768] = true
        end
        local v769 = v_u_1.Products
        if v769 then
            v769 = v_u_1.Products.Cash
        end
        for _, v770 in ipairs(v769 or {}) do
            local v771 = v770.Id
            if type(v771) ~= "number" or v771 == 0 then
                continue
            end
            v721[v771] = true
        end
        local v772 = v_u_1.DeadManSkin
        if v772 then
            v772 = v_u_1.DeadManSkin.Id
        end
        if type(v772) == "number" and v772 ~= 0 then
            v721[v772] = true
        end
        local v773 = v_u_1.RubberSkin
        if v773 then
            v773 = v_u_1.RubberSkin.Id
        end
        if type(v773) == "number" and v773 ~= 0 then
            v721[v773] = true
        end
        local v774 = v_u_1.PirateRaid
        if v774 then
            v774 = v_u_1.PirateRaid.Packs
        end
        for _, v775 in ipairs(v774 or {}) do
            local v776 = v775.Product
            if type(v776) ~= "number" or v776 == 0 then
                continue
            end
            v721[v776] = true
        end
        for _, v777 in ipairs({
            "DoubleLuck",
            "SecretUpgrade",
            "Trident",
            "DeadMan",
            "RubberRod",
            "PoseidonPack",
            "LaunchBundle",
            "ThanksgivingBundle",
            "Update4Bundle"
        }) do
            local v778 = v_u_1.Passes
            if v778 then
                v778 = v_u_1.Passes[v777]
            end
            if v778 then
                v778 = v778.Id
            end
            if type(v778) == "number" and v778 ~= 0 then
                v721[v778] = true
            end
            local v779 = v_u_1.PassGifts
            if v779 then
                v779 = v_u_1.PassGifts[v777]
            end
            if type(v779) ~= "number" or v779 == 0 then
                continue
            end
            v721[v779] = true
        end
        v_u_1.PaidRandomSet = v721
    end
    return v721[p720] == true
end
return v_u_1
