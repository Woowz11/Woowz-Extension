function Mod:OnPreAddCollectible(Type, Charge, FirstTime, Slot, VarData, Player)

	if Type == I_TestItem then Mod_TestItem:Add(Type, Charge, FirstTime, Slot, VarData, Player) end
	
	return {Type, Charge, FirstTime, Slot, VarData}
end
Mod:AddCallback(ModCallbacks.MC_PRE_ADD_COLLECTIBLE, Mod.OnPreAddCollectible)

function Mod:EvaluateDamageCache(Player, CacheFlagValue)
	if CacheFlagValue then
	
		Mod_TestItem:CacheDamage(Player, CacheFlagValue)
		
	end
end
Mod:AddCallback(ModCallbacks.MC_EVALUATE_CACHE, Mod.EvaluateDamageCache, CacheFlag.CACHE_DAMAGE)

function Mod:EvaluateFamiliarsCache(Player, CacheFlagValue)
	if CacheFlagValue then
		
		Mod_TestItem:CacheFamiliars(Player, CacheFlagValue)
		
	end
end
Mod:AddCallback(ModCallbacks.MC_EVALUATE_CACHE, Mod.EvaluateFamiliarsCache, CacheFlag.CACHE_FAMILIARS)