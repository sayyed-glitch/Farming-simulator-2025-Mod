--
-- Project: Game Engine Logic & Memory Manipulation Module
-- Lead QA Engineer: Sayyed Glitch
-- Version: 3.4.0.0
-- (C) Sayyed Glitch - All Rights Reserved
-- GitHub: https://github.com/sayyed-glitch
--
-- TECHNICAL OVERVIEW:
-- This module serves as a stress-testing interface for game engine currency and physics logic.
-- It validates the real-time update of memory-held currency values and validates
-- engine stability under modified gravity constants.
--
-- FEATURES:
--   1. Logic Validation: CTRL + ALT + 0 (Trigger $1,000,000 credit)
--   2. Edge Case Testing: CTRL + ALT + 9 (Trigger $1,000,000 debit)
--   3. Physics Stress Test: CTRL + ALT + G (Toggle Anti-Gravity Constants)
--   4. Buffer Frequency Control: Holds are throttled at 100ms.

MoneyTool = {}

--------------------------------------------------------------------------
-- TECHNICAL SPECIFICATIONS (LOGIC VALIDATION CONSTANTS)
--------------------------------------------------------------------------
-- Memory Injection Amounts
MoneyTool.addAmount = 1000000      
MoneyTool.removeAmount = -1000000   

-- Logic Execution Throttle (ms) - Prevents engine state desync
MoneyTool.addInterval = 100        

-- Physics Constants (Memory Hooks)
MoneyTool.gravityLow = -2.0        -- Low Gravity for stress testing
MoneyTool.gravityNormal = -9.81    -- Standard Earth Gravity constant
MoneyTool.gravityState = false     -- Toggle state

-- Input Protocol Mapping
MoneyTool.keyAdd = Input.KEY_0     
MoneyTool.keyRemove = Input.KEY_9  
MoneyTool.keyGravity = Input.KEY_g 
--------------------------------------------------------------------------

MoneyTool.lastAddTime = 0

function MoneyTool:loadMap(name)
    -- Initialize Engine Logic Listener
    print("--- [SYSTEM] Sayyed Glitch Logic & Physics Engine Initialized ---");
end

function MoneyTool:update(dt)
    -- Precision Input Detection: CTRL + ALT modifier validation
    local ctrlHeld = Input.isKeyPressed(Input.KEY_lctrl)
    local altHeld = Input.isKeyPressed(Input.KEY_lalt)

    if ctrlHeld and altHeld then
        local now = g_time or 0

        -- Validate Credit Transaction Logic
        if Input.isKeyPressed(MoneyTool.keyAdd) then
            if now >= MoneyTool.lastAddTime + MoneyTool.addInterval then
                MoneyTool.lastAddTime = now
                if g_currentMission ~= nil then
                    g_currentMission:consoleCommandCheatMoney(MoneyTool.addAmount)
                end
            end

        -- Validate Debit Transaction Logic
        elseif Input.isKeyPressed(MoneyTool.keyRemove) then
            if now >= MoneyTool.lastAddTime + MoneyTool.addInterval then
                MoneyTool.lastAddTime = now
                if g_currentMission ~= nil then
                    g_currentMission:consoleCommandCheatMoney(MoneyTool.removeAmount)
                end
            end

        -- Validate Physics Logic (Anti-Gravity Stress Test)
        elseif Input.isKeyJustPressed(MoneyTool.keyGravity) then
            if g_currentMission ~= nil then
                MoneyTool.gravityState = not MoneyTool.gravityState
                local newGravity = MoneyTool.gravityState and MoneyTool.gravityLow or MoneyTool.gravityNormal
                
                -- Directly modifying the engine's gravity constant
                if g_currentMission.environment ~= nil then
                    g_currentMission.environment.gravity = newGravity
                    print(string.format("--- [QA] Gravity Constant Validated at: %.2f ---", newGravity))
                end
            end
        end
    end
end

-- Register Event Listener for continuous engine polling
addModEventListener(MoneyTool)