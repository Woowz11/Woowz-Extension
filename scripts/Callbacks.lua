function Mod:OnPreAddCollectible(Type, Charge, FirstTime, Slot, VarData, Player)
    if Type == I_TestItem then
	
        local Amount = Player:GetCollectibleNum(I_TestItem)
        local NewDamage = (Amount + 1) ^ 2

        Game():AddPixelation(100)
        Game():GetHUD():ShowItemText("WOOWZ EXTENSION TEST ITEM -> x" .. Player:GetCollectibleNum(I_TestItem) .. " | " .. Player:GetCollectibleNum(I_TestItem, true))

        return {Type, Charge, FirstTime, Slot, VarData}
		
    end
end
Mod:AddCallback(ModCallbacks.MC_PRE_ADD_COLLECTIBLE, Mod.OnPreAddCollectible)

function Mod:EvaluateDamageCache(Player, CacheFlagValue)
    if CacheFlagValue then
	
        local Amount = Player:GetCollectibleNum(I_TestItem)
        Player.Damage = Player.Damage + (Amount + 1) ^ 2
		
    end
end
Mod:AddCallback(ModCallbacks.MC_EVALUATE_CACHE, Mod.EvaluateDamageCache, CacheFlag.CACHE_DAMAGE)

function Mod:EvaluateFamiliarsCache(Player, CacheFlagValue)
	if CacheFlagValue then
	
        local Amount = Player:GetCollectibleNum(I_TestItem)
		Player:CheckFamiliar(F_TestItem, Amount, RNG(), I_TestItem_Config)
		
    end
end
Mod:AddCallback(ModCallbacks.MC_EVALUATE_CACHE, Mod.EvaluateFamiliarsCache, CacheFlag.CACHE_FAMILIARS)

function Mod:FamiliarInit(Familiar)
	Familiar:AddToFollowers()
end
Mod:AddCallback(ModCallbacks.MC_FAMILIAR_INIT, Mod.FamiliarInit, F_TestItem)

function Mod:FamiliarUpdate(Familiar)
	local Sprite = Familiar:GetSprite()
	
	Sprite:Play("Float")
	
	Familiar:FollowParent()
end
Mod:AddCallback(ModCallbacks.MC_FAMILIAR_UPDATE, Mod.FamiliarUpdate, F_TestItem)