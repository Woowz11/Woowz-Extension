local Mod = RegisterMod("Woowz Extension", 1)

local TestItem = Isaac.GetItemIdByName("Woowz Extension Test Item")

function Mod:OnPreAddCollectible(Type, Charge, FirstTime, Slot, VarData, Player)
	print(Type)

    if Type == TestItem then
        local Amount = Player:GetCollectibleNum(TestItem)
        local NewDamage = (Amount + 1) ^ 2   -- +1 потому что предмет ещё не добавлен

        Game():AddPixelation(20)
        Game():GetHUD():ShowItemText("WOOWZ EXTENSION TEST ITEM -> x" .. NewDamage)

        -- Важно: вернуть ВСЕ параметры назад если не хочешь что-то менять
        return {Type, Charge, FirstTime, Slot, VarData}
    end
end

Mod:AddCallback(ModCallbacks.MC_PRE_ADD_COLLECTIBLE, Mod.OnPreAddCollectible)


-- Нормальная обработка кеша, без визуальных эффектов
function Mod:EvaluateCache(Player, CacheFlagValue)
    if CacheFlagValue & CacheFlag.CACHE_DAMAGE == CacheFlag.CACHE_DAMAGE then
        local Amount = Player:GetCollectibleNum(TestItem)
        Player.Damage = Player.Damage + (Amount * Amount)
    end
end

Mod:AddCallback(ModCallbacks.MC_EVALUATE_CACHE, Mod.EvaluateCache)