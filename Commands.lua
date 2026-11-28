local Addon = Statsy
local frame = Addon.frame

SLASH_STATSY1 = "/statsy"

SlashCmdList.STATSY = function(message)
    local command = string.lower(message or "")

    if command == "reset" then
        Addon.db.point = nil
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
        Addon:SavePosition()
        print("Statsy: position reset.")
    elseif command == "hide" then
        frame:Hide()
    elseif command == "show" then
        frame:Show()
        Addon:UpdateStats()
    elseif command == "edit" then
        Addon:SetEditMode(not (Addon.db.editMode == true))
        frame:Show()
        Addon:UpdateLayout()
    elseif command == "unlock" then
        Addon:SetLocked(false)
        print("Statsy: frame unlocked.")
    elseif command == "lock" then
        Addon:SetLocked(true)
        print("Statsy: frame locked.")
    elseif command:match("^alpha%s+") then
        local alpha = tonumber(command:match("^alpha%s+(%d?%.?%d+)"))
        if alpha then
            frame:SetAlpha(math.max(0.1, math.min(alpha, 1)))
            Addon.db.alpha = frame:GetAlpha()
        end
    else
        if frame:IsShown() then
            frame:Hide()
        else
            frame:Show()
            Addon:UpdateStats()
        end
    end
end
