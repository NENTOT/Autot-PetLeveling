--[[
    Auto Leveling Pet UI — Rayfield Edition
    Matches the collapsible section style with right-side toggles
    shown in the reference screenshot.
--]]

-- ─── Rayfield loader ────────────────────────────────────────────────────────
local Rayfield = loadstring(game:HttpGet(
    'https://sirius.menu/rayfield'
))()
-- ────────────────────────────────────────────────────────────────────────────

-- ─── Shared options ─────────────────────────────────────────────────────────
local SlotOptions = { 'None', 'Slot 1', 'Slot 2', 'Slot 3', 'Slot 4', 'Slot 5' }

-- ─── Helper: scan backpack for pet tool names ────────────────────────────────
local function getPetNames()
    local names = { 'None' }
    local seen  = {}
    local player = game.Players.LocalPlayer
    for _, tool in ipairs(player.Backpack:GetChildren()) do
        if tool:IsA('Tool') and tool:GetAttribute('b') == 'l' then
            local base = tool.Name:gsub('%b[]', ''):gsub('^%s*(.-)%s*$', '%1')
            if base ~= '' and not seen[base] then
                seen[base] = true
                table.insert(names, base)
            end
        end
    end
    return names
end

-- ─── Settings table ──────────────────────────────────────────────────────────
_G.PetSettings = {
    -- Auto Weight Boost
    ['Auto Weight Boost']                                        = false,
    ['Select Pet (Weight Boost)']                                = 'None',
    ['Select Slot (For EXP Farm) [WB]']                          = 'None',
    ['Select Slot (Weight Boost)']                               = 'None',
    ['Select Slot (Proceed to Age 100 When Max Weight Reached)'] = 'None',

    -- Auto NM
    ['Auto NM']                         = false,
    ['Select Pet (NM)']                 = 'None',
    ['Select Slot (For EXP Farm) [NM]'] = 'None',
    ['Select Slot (NM Mutation)']       = 'None',

    -- Auto Mutate Pets
    ['Auto Mutate Pets']                         = false,
    ['Select Pet (Mutate)']                      = 'None',
    ['Select Pets Mutations']                    = {},
    ['Prevent Mutations Pets']                   = {},
    ['Select Slot (For EXP Farm) [Mutate]']      = 'None',
    ['Select Slot (For EXP Farm)']               = 'None',
    ['Select Slot (For Mutation Chamber Boost)'] = 'None',
    ['Select Slot (For Phoenix Team)']           = 'None',

    -- Compat aliases read by the original logic
    ['Allows Switch Loadouts'] = false,
    ['Auto Mutations Pets']    = false,
}

-- ─── Window ──────────────────────────────────────────────────────────────────
local Window = Rayfield:CreateWindow({
    Name             = 'Pet Leveling',
    LoadingTitle     = 'Pet Leveling',
    LoadingSubtitle  = 'Auto Leveling Pet',
    ConfigurationSaving = {
        Enabled  = true,
        FileName = 'PetLevelingConfig',
    },
    KeySystem = false,
})

-- ─── Tabs ─────────────────────────────────────────────────────────────────────
local MainTab     = Window:CreateTab('Auto Leveling Pet', 4483362458)
local SettingsTab = Window:CreateTab('Settings',          4483362458)

-- ═════════════════════════════════════════════════════════════════════════════
--  SECTION 1 — Auto Weight Boost
-- ═════════════════════════════════════════════════════════════════════════════
MainTab:CreateSection('Auto Weight Boost')

MainTab:CreateToggle({
    Name         = 'Enable Auto Weight Boost',
    CurrentValue = false,
    Flag         = 'AutoWeightBoost',
    Callback     = function(val)
        _G.PetSettings['Auto Weight Boost'] = val
    end,
})

MainTab:CreateDropdown({
    Name            = 'Select Pet',
    Options         = getPetNames(),
    CurrentOption   = { 'None' },
    MultipleOptions = false,
    Flag            = 'SelectPet_WB',
    Callback        = function(opt)
        _G.PetSettings['Select Pet (Weight Boost)'] = opt
    end,
})

MainTab:CreateButton({
    Name     = 'Refresh Pet List',
    Callback = function()
        Rayfield:Notify({
            Title    = 'Pet List',
            Content  = 'Close and reopen the Select Pet dropdown to see updated pets.',
            Duration = 4,
        })
    end,
})

MainTab:CreateDropdown({
    Name            = 'Select Slot — EXP Farm',
    Options         = SlotOptions,
    CurrentOption   = { 'None' },
    MultipleOptions = false,
    Flag            = 'SlotEXPFarm_WB',
    Callback        = function(opt)
        _G.PetSettings['Select Slot (For EXP Farm) [WB]'] = opt
    end,
})

MainTab:CreateDropdown({
    Name            = 'Select Slot — Weight Boost',
    Options         = SlotOptions,
    CurrentOption   = { 'None' },
    MultipleOptions = false,
    Flag            = 'SlotWeightBoost',
    Callback        = function(opt)
        _G.PetSettings['Select Slot (Weight Boost)'] = opt
    end,
})

MainTab:CreateDropdown({
    Name            = 'Select Slot — Proceed to Age 100 When Max Weight Reached',
    Options         = SlotOptions,
    CurrentOption   = { 'None' },
    MultipleOptions = false,
    Flag            = 'SlotAge100',
    Callback        = function(opt)
        _G.PetSettings['Select Slot (Proceed to Age 100 When Max Weight Reached)'] = opt
    end,
})

-- ═════════════════════════════════════════════════════════════════════════════
--  SECTION 2 — Auto NM
-- ═════════════════════════════════════════════════════════════════════════════
MainTab:CreateSection('Auto NM')

MainTab:CreateToggle({
    Name         = 'Enable Auto NM',
    CurrentValue = false,
    Flag         = 'AutoNM',
    Callback     = function(val)
        _G.PetSettings['Auto NM'] = val
    end,
})

MainTab:CreateDropdown({
    Name            = 'Select Pet',
    Options         = getPetNames(),
    CurrentOption   = { 'None' },
    MultipleOptions = false,
    Flag            = 'SelectPet_NM',
    Callback        = function(opt)
        _G.PetSettings['Select Pet (NM)'] = opt
    end,
})

MainTab:CreateDropdown({
    Name            = 'Select Slot — EXP Farm',
    Options         = SlotOptions,
    CurrentOption   = { 'None' },
    MultipleOptions = false,
    Flag            = 'SlotEXPFarm_NM',
    Callback        = function(opt)
        _G.PetSettings['Select Slot (For EXP Farm) [NM]'] = opt
    end,
})

MainTab:CreateDropdown({
    Name            = 'Select Slot — NM Mutation',
    Options         = SlotOptions,
    CurrentOption   = { 'None' },
    MultipleOptions = false,
    Flag            = 'SlotNMMutation',
    Callback        = function(opt)
        _G.PetSettings['Select Slot (NM Mutation)'] = opt
    end,
})

-- ═════════════════════════════════════════════════════════════════════════════
--  SECTION 3 — Auto Mutate Pets
-- ═════════════════════════════════════════════════════════════════════════════
MainTab:CreateSection('Auto Mutate Pets')

MainTab:CreateToggle({
    Name         = 'Enable Auto Mutate Pets',
    CurrentValue = false,
    Flag         = 'AutoMutatePets',
    Callback     = function(val)
        _G.PetSettings['Auto Mutate Pets']       = val
        _G.PetSettings['Auto Mutations Pets']    = val
        _G.PetSettings['Allows Switch Loadouts'] = val
    end,
})

MainTab:CreateDropdown({
    Name            = 'Select Pet',
    Options         = getPetNames(),
    CurrentOption   = { 'None' },
    MultipleOptions = false,
    Flag            = 'SelectPet_Mutate',
    Callback        = function(opt)
        _G.PetSettings['Select Pet (Mutate)'] = opt
    end,
})

MainTab:CreateDropdown({
    Name            = 'Select Pet Mutations',
    Options         = { 'Normal', 'Shiny', 'Mythic', 'Huge', 'Titanic', 'Exclusive', 'Secret', 'Limited' },
    CurrentOption   = {},
    MultipleOptions = true,
    Flag            = 'SelectPetMutations',
    Callback        = function(opts)
        _G.PetSettings['Select Pets Mutations'] = opts
    end,
})

MainTab:CreateDropdown({
    Name            = 'Prevent Mutations Pets',
    Options         = { 'N/A', 'Gold', 'Rainbow', 'Dark Matter', 'Evolved', 'Ultra', 'Omega' },
    CurrentOption   = {},
    MultipleOptions = true,
    Flag            = 'PreventMutationsPets',
    Callback        = function(opts)
        _G.PetSettings['Prevent Mutations Pets'] = opts
    end,
})

MainTab:CreateDropdown({
    Name            = 'Select Slot — EXP Farm',
    Options         = SlotOptions,
    CurrentOption   = { 'None' },
    MultipleOptions = false,
    Flag            = 'SlotEXPFarm_Mutate',
    Callback        = function(opt)
        _G.PetSettings['Select Slot (For EXP Farm) [Mutate]'] = opt
        _G.PetSettings['Select Slot (For EXP Farm)']          = opt
    end,
})

MainTab:CreateDropdown({
    Name            = 'Select Slot — Mutation Chamber Boost',
    Options         = SlotOptions,
    CurrentOption   = { 'None' },
    MultipleOptions = false,
    Flag            = 'SlotMutationChamber',
    Callback        = function(opt)
        _G.PetSettings['Select Slot (For Mutation Chamber Boost)'] = opt
    end,
})

MainTab:CreateDropdown({
    Name            = 'Select Slot — Phoenix Team',
    Options         = SlotOptions,
    CurrentOption   = { 'None' },
    MultipleOptions = false,
    Flag            = 'SlotPhoenixTeam',
    Callback        = function(opt)
        _G.PetSettings['Select Slot (For Phoenix Team)'] = opt
    end,
})

-- ═════════════════════════════════════════════════════════════════════════════
--  SETTINGS TAB — Close button
-- ═════════════════════════════════════════════════════════════════════════════
SettingsTab:CreateSection('Script')

SettingsTab:CreateButton({
    Name     = 'Close Script & UI',
    Callback = function()
        _G.PetSettings['Auto Weight Boost']      = false
        _G.PetSettings['Auto NM']                = false
        _G.PetSettings['Auto Mutate Pets']       = false
        _G.PetSettings['Auto Mutations Pets']    = false
        _G.PetSettings['Allows Switch Loadouts'] = false

        _G.PetLevelingRunning = false

        task.wait(0.2)

        Rayfield:Destroy()

        _G.PetSettings        = nil
        _G.PetLevelingRunning = nil
        _G.SlotSwitcher       = nil
    end,
})

-- ═════════════════════════════════════════════════════════════════════════════
--  BACKGROUND LOGIC — Age-50 / max-weight watcher
-- ═════════════════════════════════════════════════════════════════════════════
_G.PetLevelingRunning = true
local age50Timers     = {}

local function runWeightBoostWatcher()
    while _G.PetLevelingRunning do
        task.wait(5)

        if not _G.PetSettings or not _G.PetSettings['Auto Weight Boost'] then continue end

        local slotAge100 = _G.PetSettings['Select Slot (Proceed to Age 100 When Max Weight Reached)']
        if not slotAge100 or slotAge100 == 'None' then continue end

        local player    = game.Players.LocalPlayer
        local targetPet = _G.PetSettings['Select Pet (Weight Boost)']

        for _, tool in ipairs(player.Backpack:GetChildren()) do
            if not tool:IsA('Tool') then continue end
            if tool:GetAttribute('b') ~= 'l'  then continue end
            if tool:GetAttribute('d') then continue end

            if targetPet and targetPet ~= 'None' then
                local base = tool.Name:gsub('%b[]', ''):gsub('^%s*(.-)%s*$', '%1')
                if base ~= targetPet then continue end
            end

            local uuid   = tool:GetAttribute('PET_UUID')
            if not uuid then continue end

            local age    = tonumber(tool.Name:match('%[Age (%d+)%]')    or '0')
            local weight = tonumber(tool.Name:match('%[([%d%.]+) KG%]') or '0')

            local MAX_WEIGHT  = 999  -- change to actual max weight cap
            local atMaxWeight = weight >= MAX_WEIGHT
            local atAge50     = age == 50

            if atAge50 and atMaxWeight then
                if not age50Timers[uuid] then
                    age50Timers[uuid] = tick()
                elseif tick() - age50Timers[uuid] >= 60 then
                    if _G.SlotSwitcher and not _G.SlotSwitcher:IsSwitchingActive() then
                        _G.SlotSwitcher:FireSlotLoadout(slotAge100, 'Delay To Switch')
                        age50Timers[uuid] = nil
                    end
                end
            else
                age50Timers[uuid] = nil
            end
        end
    end
end

task.spawn(runWeightBoostWatcher)

Rayfield:Notify({
    Title    = 'Pet Leveling',
    Content  = 'UI loaded. Close via the Settings tab.',
    Duration = 4,
})