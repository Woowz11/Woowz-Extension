Mod = RegisterMod("Woowz Extension", 1)
ItemConfig = Isaac.GetItemConfig()

--[[ Предметы ]]
I_TestItem = Isaac.GetItemIdByName("Woowz Extension Test Item")
I_TestItem_Config = ItemConfig:GetCollectible(I_TestItem)

--[[Фамильяры]]
F_TestItem = Isaac.GetEntityVariantByName("Woowz Extension Test Item")

include("scripts/Callbacks")

-- /* ======================================================== */

function Mod:TotalCollectible(Collectible, Player)
	return Player:GetEffects():GetCollectibleEffectNum(Collectible) + Player:GetCollectibleNum(Collectible)
end

-- /* ======================================================== */

return Mod