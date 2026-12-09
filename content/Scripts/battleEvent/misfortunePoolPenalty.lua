local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script
local key = "asylumMisfortunePoolLuck"
function Script:applyPenalty(server, battle, unit)
    if unit:getSide() ~= ENUM.BattleSide.attacker or not unit:isAlive() then return end
    local existing = unit:getBonuses({type="LUCK"}):filter(function(b) return b:getStacking() == key end)
    if existing:size() > 0 then return end
    server:addUnitBonus(battle, unit, {type="LUCK", val=self.val, duration="ONE_BATTLE", sourceType="OTHER", stacking=key}, true)
end
function Script:onBattleSetup(server, battle, unit, other)
    self:applyPenalty(server, battle, unit)
end
return Script
