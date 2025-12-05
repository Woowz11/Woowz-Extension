local Mod = RegisterMod("Woowz Extension", 1)

local TestItem = Isaac.GetItemIdByName("Woowz Extension Test Item")

function Mod:EvaluateCache(Plr, CacheF)
	if CacheF & CacheFlag.CACHE_DAMAGE == CacheFlag.CACHE_DAMAGE then
		Plr.Damage = Plr.Damage + (Plr:GetCollectibleNum(TestItem))
	end
end

Mod:AddCallback(ModCallbacks.MC_EVALUATE_CACHE, Mod.EvaluateCache)