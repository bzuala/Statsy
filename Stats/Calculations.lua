
local Addon = Statsy

Addon.hitCache = Addon.hitCache or {}

--------------------------------------------------
-- Melee / ranged hit (cached)
--------------------------------------------------

function Addon:GetHitPercent(ratingType)
    if not ratingType then return 0 end

    local ratingBonus = 0
    local modifier = 0

    if GetCombatRatingBonus then
        ratingBonus = GetCombatRatingBonus(ratingType)
    end

    if ratingType == self.hitMeleeRating and GetHitModifier then
        modifier = GetHitModifier()
    elseif ratingType == self.hitRangedRating and GetRangedHitModifier then
        modifier = GetRangedHitModifier()
    end

    if self:IsSecretValue(ratingBonus)
        or self:IsSecretValue(modifier) then
        return self.hitCache[ratingType] or 0
    end

    local total = (ratingBonus or 0) + (modifier or 0)

    self.hitCache[ratingType] = total

    return total
end

--------------------------------------------------
-- Spell hit (cached)
--------------------------------------------------

function Addon:GetSpellHitPercent()
    local ratingBonus = 0
    local modifier = 0

    if GetCombatRatingBonus and self.hitSpellRating then
        ratingBonus = GetCombatRatingBonus(self.hitSpellRating)
    end

    if GetSpellHitModifier then
        modifier = GetSpellHitModifier()
    end

    if self:IsSecretValue(ratingBonus)
        or self:IsSecretValue(modifier) then
        return self.hitCache.spell or 0
    end

    local total = (ratingBonus or 0) + (modifier or 0)

    self.hitCache.spell = total

    return total
end

--------------------------------------------------
-- Spell crit
--------------------------------------------------

function Addon:GetSpellCrit()
    if not GetSpellCritChance then return 0 end

    local crit = GetSpellCritChance()
    if crit then return crit end

    -- Some client builds require a school. Use the lowest school value,
    -- matching the value shown by the default character sheet.
    local lowest
    for school = 2, 7 do
        crit = GetSpellCritChance(school)
        if crit and (not lowest or crit < lowest) then
            lowest = crit
        end
    end

    return lowest or 0
end

--------------------------------------------------
-- Melee / ranged damage
--------------------------------------------------

function Addon:GetDamageText(isRanged)
    local minDamage, maxDamage

    if isRanged and UnitRangedDamage then
        -- UnitRangedDamage returns speed first, followed by min and max damage.
        _, minDamage, maxDamage = UnitRangedDamage("player")
    elseif not isRanged and UnitDamage then
        minDamage, maxDamage = UnitDamage("player")
    end

    if not minDamage or not maxDamage then return "n/a" end
    return string.format("%d - %d", minDamage, maxDamage)
end

--------------------------------------------------
-- Spell damage
--------------------------------------------------

function Addon:GetSpellDamage()
    if not GetSpellBonusDamage then return 0 end

    -- Spell damage is school-specific; show the highest applicable school bonus.
    local highest = 0
    for school = 1, 6 do
        local bonus = GetSpellBonusDamage(school) or 0
        if self:IsSecretValue(bonus) then return bonus end
        if bonus > highest then highest = bonus end
    end

    return highest
end

--------------------------------------------------
-- Spell healing
--------------------------------------------------

function Addon:GetSpellHealing()
    if GetSpellBonusHealing then
        return GetSpellBonusHealing() or 0
    end

    return 0
end

--------------------------------------------------
-- Update statistics
--------------------------------------------------

function Addon:UpdateStats()
    local meleeCrit = GetCritChance and GetCritChance() or 0
    local rangedCrit = GetRangedCritChance and GetRangedCritChance() or meleeCrit
    local rows = self.rows

    rows[1].value:SetText(self:GetDamageText(false))
    rows[2].value:SetText(self:GetDamageText(true))
    rows[3].value:SetText(string.format("%d", self:Round(self:GetSpellDamage())))
    rows[4].value:SetText(string.format("%d", self:Round(self:GetSpellHealing())))
    rows[5].value:SetText(self:FormatPercent(meleeCrit))
    rows[6].value:SetText(self:FormatPercent(rangedCrit))
    rows[7].value:SetText(self:FormatPercent(self:GetSpellCrit()))
    rows[8].value:SetText(self:FormatPercent(self:GetHitPercent(self.hitMeleeRating)))
    rows[9].value:SetText(self:FormatPercent(self:GetHitPercent(self.hitRangedRating)))
    rows[10].value:SetText(self:FormatPercent(self:GetSpellHitPercent()))
end
