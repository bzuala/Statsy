local addonName = ...

Statsy = Statsy or {}

local Addon = Statsy

Addon.name = addonName
Addon.db = StatsyDB or {}
StatsyDB = Addon.db
Addon.db.visible = Addon.db.visible or {}

function Addon:IsSecretValue(value)
    return issecretvalue and issecretvalue(value)
end

function Addon:Round(value, decimals)
    if not value then return 0 end
    if self:IsSecretValue(value) then return value end

    local multiplier = 10 ^ (decimals or 0)
    return math.floor(value * multiplier + 0.5) / multiplier
end

function Addon:FormatPercent(value)
    if self:IsSecretValue(value) then
        return string.format("%.2f%%", value)
    end

    return string.format("%.2f%%", self:Round(value or 0, 2))
end

-- Forever uses these combat-rating indices even when the global constants are unavailable.
Addon.hitMeleeRating = CR_HIT_MELEE or 6
Addon.hitRangedRating = CR_HIT_RANGED or 7
Addon.hitSpellRating = CR_HIT_SPELL or 8

Addon.rows = {
    { key = "meleeDamage", label = "Melee Damage" },
    { key = "rangedDamage", label = "Ranged Damage" },
    { key = "spellDamage", label = "Spell Damage" },
    { key = "spellHealing", label = "Spell Healing" },
    { key = "meleeCrit", label = "Melee Crit" },
    { key = "rangedCrit", label = "Ranged Crit" },
    { key = "spellCrit", label = "Spell Crit" },
    { key = "meleeHit", label = "Melee Hit Rating" },
    { key = "rangedHit", label = "Ranged Hit Rating" },
    { key = "spellHit", label = "Spell Hit Rating" },
}

Addon.events = {
    "PLAYER_LOGIN",
    "UNIT_DAMAGE",
    "UNIT_RANGEDDAMAGE",
    "UNIT_STATS",
    "UNIT_ATTACK_POWER",
    "UNIT_ATTACK_SPEED",
    "PLAYER_TARGET_CHANGED",
    "PLAYER_EQUIPMENT_CHANGED",
    "UNIT_AURA",
    "PLAYER_TALENT_UPDATE",
    "ACTIVE_TALENT_GROUP_CHANGED",
    "UPDATE_SHAPESHIFT_FORM",
    "SPELLS_CHANGED",
    "PLAYER_LOGOUT",
}
