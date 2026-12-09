local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script
local key = "asylumMisfortunePoolLuck"
local subtype = "asylum-town:misfortunePoolPenalty"
function Script:onBattleSetup(server, battle, unit, other)
    local town = battle:getDefendedTown()
    if not town or town:getFaction():getJsonKey() ~= "asylum-town:asylum" then return end
    if unit:getSide() ~= ENUM.BattleSide.defender then return end
    local hasPool = false
    for _, building in ipairs(town:getBuildings()) do
        if building:getBuildingType() == "special2" then hasPool = true; break end
    end
    if not hasPool then return end
    if unit:hasBonuses({type="BATTLE_EVENT_TRIGGER", subtype=subtype}) then return end
    server:addBattleBonus(battle,{type="BATTLE_EVENT_TRIGGER",subtype=subtype,val=self.val, duration="ONE_BATTLE",sourceType="OTHER", hidden=true,stacking="asylumMisfortunePoolEvent"})
    for _, target in ipairs(battle:getUnitsIf(function(u) return u:isAlive() and u:getSide() == ENUM.BattleSide.attacker end)) do
        if target:getBonuses({type="LUCK"}):filter(function(b) return b:getStacking() == key end):size() == 0 then
            server:addUnitBonus(battle,target,{type="LUCK",val=self.val,duration="ONE_BATTLE",sourceType="OTHER",stacking=key},true)
        end
    end
end
return Script
