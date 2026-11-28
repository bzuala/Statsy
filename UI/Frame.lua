local Addon = Statsy
local db = Addon.db

Addon.frame = CreateFrame("Frame", "StatsyFrame", UIParent)
local frame = Addon.frame
frame:SetWidth(240)
frame:SetHeight(206)
frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
frame:SetMovable(true)
frame:EnableMouse(true)
frame:SetClampedToScreen(true)
frame:SetAlpha(0.88)

if frame.SetBackdrop then
    frame:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        tile = true,
        tileSize = 16,
        edgeSize = 12,
        insets = { left = 3, right = 3, top = 3, bottom = 3 },
    })
    frame:SetBackdropColor(0.02, 0.02, 0.02, 0.72)
    frame:SetBackdropBorderColor(0.45, 0.32, 0.12, 0.85)
end

local header = CreateFrame("Frame", nil, frame)
header:SetPoint("TOPLEFT", frame, "TOPLEFT", 10, -5)
header:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -10, -5)
header:SetHeight(25)

local title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
title:SetPoint("CENTER", header, "CENTER", 0, 0)
title:SetText("Statsy")
title:SetTextColor(1, 0.82, 0.25)

local lockIndicator = CreateFrame("Frame", nil, header)
lockIndicator:SetSize(10, 10)
lockIndicator:SetPoint("LEFT", title, "RIGHT", 6, 0)
lockIndicator:EnableMouse(true)

local lockCircle = lockIndicator:CreateTexture(nil, "OVERLAY")
lockCircle:SetAllPoints()
lockCircle:SetTexture("Interface\\COMMON\\Indicator-Red")

lockIndicator:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText(Addon.db.locked and "Locked" or "Unlocked")
    GameTooltip:Show()
end)
lockIndicator:SetScript("OnLeave", function()
    GameTooltip:Hide()
end)

local editMode = db.editMode == true

function Addon:UpdateLockIndicator()
    local locked = self.db.locked ~= false
    self.db.locked = locked
    frame:SetMovable(not locked)

    if locked then
        lockIndicator:Hide()
    else
        lockCircle:SetVertexColor(0.2, 1, 0.2, 1)
        lockIndicator:Show()
    end
end

function Addon:SetLocked(locked)
    self.db.locked = locked == true
    self:UpdateLockIndicator()
end

function Addon:SetEditMode(enabled)
    editMode = enabled == true
    self.db.editMode = editMode
end

function Addon:SaveSettings()
    -- Keep the saved-variable table in sync before WoW serializes it on logout.
    -- Visibility is edited through the checkboxes, so persist their current
    -- states explicitly instead of relying on a possibly stale local table.
    self:EnsureVisibilitySettings()
    for _, row in ipairs(self.rows) do
        self.db.visible[row.key] = row.checkbox:GetChecked() and true or false
    end
    StatsyDB = self.db

    if self.db.locked == nil then
        self.db.locked = true
    end
    self.db.editMode = editMode
end

function Addon:EnsureVisibilitySettings()
    self.db = StatsyDB or {}
    self.db.visible = self.db.visible or {}
    db = self.db
end

for index, row in ipairs(Addon.rows) do
    local yOffset = -28 - ((index - 1) * 20)
    local label = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    label:SetPoint("TOPLEFT", frame, "TOPLEFT", 32, yOffset)
    label:SetText(row.label .. ":")
    label:SetTextColor(0.85, 0.85, 0.85)
    row.label = label

    row.value = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    row.value:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -14, yOffset)
    row.value:SetTextColor(1, 1, 1)

    row.checkbox = CreateFrame("CheckButton", nil, frame, "UICheckButtonTemplate")
    row.checkbox:SetSize(22, 22)
    row.checkbox:SetPoint("TOPLEFT", frame, "TOPLEFT", 7, -25 - ((index - 1) * 20))
    row.checkbox:SetScript("OnClick", function(self)
        Addon:EnsureVisibilitySettings()
        db.visible[row.key] = self:GetChecked() and true or false
        Addon:UpdateLayout()
    end)
end

local doneButton = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
doneButton:SetSize(60, 22)
doneButton:SetText("Done")
doneButton:SetScript("OnClick", function()
    Addon:SetEditMode(false)
    Addon:UpdateLayout()
end)

function Addon:UpdateLayout()
    self:EnsureVisibilitySettings()
    local shownCount = 0

    for _, row in ipairs(self.rows) do
        local visible = editMode or db.visible[row.key] ~= false
        row.checkbox:SetChecked(db.visible[row.key] ~= false)

        if visible then
            shownCount = shownCount + 1
            local yOffset = -28 - ((shownCount - 1) * 20)
            row.label:ClearAllPoints()
            row.label:SetPoint("TOPLEFT", frame, "TOPLEFT", 32, yOffset)
            row.value:ClearAllPoints()
            row.value:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -14, yOffset)
            row.label:Show()
            row.value:Show()
        else
            row.label:Hide()
            row.value:Hide()
        end

        if editMode then row.checkbox:Show() else row.checkbox:Hide() end
    end
    
    if editMode then
        doneButton:Show()
        doneButton:ClearAllPoints()
        doneButton:SetPoint("BOTTOM", frame, "BOTTOM", 0, 8)
    else
        doneButton:Hide()
    end

    frame:SetHeight(48 + (shownCount * 20) + (editMode and 30 or 0))
end

function Addon:SavePosition()
    local point, _, relativePoint, x, y = frame:GetPoint(1)
    db.point = point
    db.relativePoint = relativePoint
    db.x = x
    db.y = y
end

function Addon:RestorePosition()
    frame:SetAlpha(db.alpha or 0.88)
    if db.point and db.relativePoint then
        frame:ClearAllPoints()
        frame:SetPoint(db.point, UIParent, db.relativePoint, db.x or 0, db.y or 0)
    end
end

Addon:UpdateLayout()
Addon:UpdateLockIndicator()
