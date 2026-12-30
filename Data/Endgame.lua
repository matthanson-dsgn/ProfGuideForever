-- Endgame.lua
-- "What's next at 300": useful recipes to learn once a profession is
-- maxed, and where to get them. Content only, no logic.
--
-- Sources (checked 30/12/2026):
--   wow-professions.com (Merchant's Favor recipes, skill, cost, vendors)
--   conquestcapped.com (new Forever recipes, drops, Aisarra Nightmeadow)
--   overgear.com / gameleap.com (supply camp locations)
--
-- Each entry:
--   recipe  = name as it appears in the profession window
--             (used to tick it off when you've learned it)
--   skill   = skill needed
--   cost    = short label for the right-hand side of the row
--   where   = { Horde = "...", Alliance = "..." } or { Both = "..." }
--   rep     = reputation needed (optional)
--   group   = true for a family of recipes (e.g. tier sets), which
--             can't be ticked off as one recipe
--   note    = extra line for the tooltip (optional)

local _, ns = ...

-- Each faction's supply camp, where Merchant's Favor recipes are sold.
local CAMP_H = "Durotar Supply camp, outside Crossroads (The Barrens)"
local CAMP_A = "Azeroth Commerce camp, Three Corners (Redridge Mountains)"
-- Shown at the top of the "What's next at 300" view.
ns.EndgameCamps = { Horde = CAMP_H, Alliance = CAMP_A }
local HONORED_H = "Honored with Durotar Supply and Logistics"
local HONORED_A = "Honored with Azeroth Commerce Authority"

-- A recipe sold at both camps for Merchant's Favor.
local function Favor(recipe, skill, favor, hordeVendor, allianceVendor)
    return {
        recipe = recipe, skill = skill, cost = favor .. " Favor",
        where = { Horde = hordeVendor .. ", " .. CAMP_H, Alliance = allianceVendor .. ", " .. CAMP_A },
        rep = { Horde = HONORED_H, Alliance = HONORED_A },
        note = "Costs " .. favor .. " Merchant's Favor. Earn it by filling Waylaid Crates and handing them in at your camp.",
    }
end

-- Tier set recipes from Aisarra Nightmeadow (Blacksmithing,
-- Leatherworking and Tailoring).
local function TierSets(text)
    return {
        recipe = "Tier set recipes", group = true, skill = 300, cost = "Essence",
        where = { Both = "Aisarra Nightmeadow, Mount Hyjal" },
        rep = { Both = "Guardians of Hyjal reputation" },
        note = text .. " Each recipe costs 6 or 8 Malleable Essence of Nature, which comes from disenchanting gear from the Hyjal Summit and Barrow Deeps raids.",
    }
end

ns.Endgame = {
    Alchemy = {
        Favor("Elixir of the Grizzly", 300, 240, "Apothecary Durelle", "Nina Surefire"),
        Favor("Major Frenzy Potion", 290, 240, "Apothecary Durelle", "Nina Surefire"),
        Favor("Major Spellblasting Potion", 285, 180, "Apothecary Durelle", "Nina Surefire"),
        Favor("Elixir of Nature Power", 285, 180, "Apothecary Durelle", "Nina Surefire"),
        Favor("Elixir of Wicked Regeneration", 285, 180, "Apothecary Durelle", "Nina Surefire"),
        Favor("Major Mender's Potion", 280, 180, "Apothecary Durelle", "Nina Surefire"),
        Favor("Elixir of the Owl", 280, 180, "Apothecary Durelle", "Nina Surefire"),
        Favor("Potion of Elemental Purging", 280, 180, "Apothecary Durelle", "Nina Surefire"),
    },
    Blacksmithing = {
        Favor("Legionite Glaive", 300, 120, "Gor'mak", "Stondry Darkhammer"),
        Favor("Enriched Thorium Breastplate", 300, 120, "Gor'mak", "Stondry Darkhammer"),
        Favor("Enriched Thorium Helm", 300, 120, "Gor'mak", "Stondry Darkhammer"),
        Favor("Enriched Thorium Leggings", 300, 120, "Gor'mak", "Stondry Darkhammer"),
        TierSets("20 plate recipes for Paladins and Warriors, such as Justice Armor and Battlegear of Glory."),
    },
    Enchanting = {
        Favor("Enchant Cloak - Agility", 300, 240, "Beneris", "Alynsia"),
        Favor("Enchant Gloves - Superior Strength", 300, 240, "Beneris", "Alynsia"),
        Favor("Enchant Bracer - Greater Spellpower", 300, 240, "Beneris", "Alynsia"),
        Favor("Enchant Bracer - Superior Intellect", 300, 240, "Beneris", "Alynsia"),
        Favor("Enchant Bracer - Superior Deflection", 300, 240, "Beneris", "Alynsia"),
        Favor("Enchant 2H Weapon - Mighty Spell Power", 300, 240, "Beneris", "Alynsia"),
        Favor("Enchant 2H Weapon - Mighty Healing Power", 300, 240, "Beneris", "Alynsia"),
        Favor("Enchant Off-Hand - Wisdom", 300, 240, "Beneris", "Alynsia"),
        Favor("Brilliant Wand", 275, 180, "Beneris", "Alynsia"),
    },
    Engineering = {
        Favor("Ultralight Goblin Glider", 300, 360, "Fizzlefuse", "Fritz Fizzle"),
        Favor("Gnomish Poultryizer", 300, 360, "Fizzlefuse", "Fritz Fizzle"),
        Favor("Stealthman 52", 300, 360, "Fizzlefuse", "Fritz Fizzle"),
        Favor("Ultrasafe Rechargeable Battery", 300, 360, "Fizzlefuse", "Fritz Fizzle"),
        Favor("Satchel of Dark Iron Bombs", 285, 270, "Fizzlefuse", "Fritz Fizzle"),
        {
            recipe = "Dimensional Transporter - Mt. Hyjal", skill = 300, cost = "10g",
            where = { Both = "Pexmit, a rare demon on Mount Hyjal" },
            note = "Sold for 10 gold. Pexmit is a rare spawn, so you may need to wait for him.",
        },
    },
    Leatherworking = {
        TierSets("36 leather and mail recipes for Druids, Shamans, Hunters and Rogues, such as the Grovekeeper and Spiritcaller sets."),
    },
    Tailoring = {
        {
            recipe = "Swarmtender's Gloves", skill = 285, cost = "~7g 50s",
            where = { Both = "Mishta, Cenarion Hold (Silithus)" },
            rep = { Both = "Friendly or Honored with Cenarion Circle" },
        },
        {
            recipe = "Venomspew pieces", group = true, skill = 285, cost = "~7g 50s",
            where = { Both = "Mishta, Cenarion Hold (Silithus)" },
            rep = { Both = "Friendly or Honored with Cenarion Circle" },
            note = "Several Venomspew patterns, about 7g 50s each.",
        },
        TierSets("16 cloth recipes, such as the Demonheart and Manaflare sets."),
    },
    Cooking = {
        {
            recipe = "Flank au Poivre", skill = 275, cost = "Drop",
            where = { Both = "Ghostfang Alpha, Mount Hyjal (about 9% drop)" },
        },
        {
            recipe = "Swiftstrike Steak", skill = 275, cost = "Drop",
            where = { Both = "Frostsaber Pride Watcher, Winterspring (about 7% drop)" },
        },
        {
            recipe = "Sweetpaw Jam", skill = 275, cost = "Vendor",
            where = { Both = "Dala Fairmaw, Mount Hyjal" },
            rep = { Both = "Friendly with Barkskin Burrow" },
        },
    },
    ["First Aid"] = {
        {
            recipe = "Major Healing Potion", skill = 275, cost = "8g",
            where = { Both = "Pexmit, a rare demon on Mount Hyjal" },
            note = "Sold for 8 gold. Pexmit is a rare spawn, so you may need to wait for him.",
        },
    },
}
