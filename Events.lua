local Addon = Statsy
local frame = Addon.frame

frame:SetScript("OnMouseDown", function(self, button)
    if button == "LeftButton" and not Addon.db.locked then
        self:StartMoving()
    end
end)

frame:SetScript("OnMouseUp", function(self, button)
    if button == "LeftButton" then
        self:StopMovingOrSizing()
        Addon:SavePosition()
    end
end)

frame:SetScript("OnEvent", function(self, event)
    if event == "PLAYER_LOGIN" then
        -- SavedVariables are available by PLAYER_LOGIN. Re-read them and
        -- apply visibility before the first stats refresh.
        Addon:EnsureVisibilitySettings()
        Addon:SetEditMode(Addon.db.editMode == true)
        Addon:RestorePosition()
        Addon:UpdateLayout()
        Addon:UpdateLockIndicator()
        Addon:UpdateStats()
    elseif event == "PLAYER_LOGOUT" then
        Addon:SaveSettings()
        Addon:SavePosition()
    else
        Addon:UpdateStats()
    end
end)

-- Some temporary effects do not reliably emit a stat-change event on every client build.
-- Refresh periodically while visible so the window stays in sync with the character sheet.
frame:SetScript("OnUpdate", function(self, elapsed)
    self.updateTimer = (self.updateTimer or 0) + elapsed
    if self.updateTimer >= 0.5 then
        self.updateTimer = 0
        if self:IsShown() then Addon:UpdateStats() end
    end
end)

for _, event in ipairs(Addon.events) do
    frame:RegisterEvent(event)
end

frame:Show()
