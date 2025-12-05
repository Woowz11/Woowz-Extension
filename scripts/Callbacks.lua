function Mod:OnPreAddCollectible(Type, Charge, FirstTime, Slot, VarData, Player)
    if Type == I_TestItem then

        Game():AddPixelation(100)
        Game():GetHUD():ShowItemText("WOOWZ EXTENSION TEST ITEM -> x" .. 2 ^ (Mod:TotalCollectible(I_TestItem, Player)))

        return {Type, Charge, FirstTime, Slot, VarData}
		
    end
end
Mod:AddCallback(ModCallbacks.MC_PRE_ADD_COLLECTIBLE, Mod.OnPreAddCollectible)

function Mod:EvaluateDamageCache(Player, CacheFlagValue)
    if CacheFlagValue then
	
        Player.Damage = Player.Damage + 2 ^ (Mod:TotalCollectible(I_TestItem, Player))
		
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
	
end
Mod:AddCallback(ModCallbacks.MC_FAMILIAR_INIT, Mod.FamiliarInit, F_TestItem)

local FamSpeed = 2.5        -- Базовая скорость полёта
local TurnChance = 0.04     -- Вероятность изменить направление каждый кадр
local TurnStrength = 0.35   -- Насколько сильно меняется направление
function Mod:FamiliarUpdate(Familiar)
	local Sprite = Familiar:GetSprite()
	
	Sprite:Play("Float")
	
	local Room = Game():GetRoom()
    local Pos = Familiar.Position
    local Vel = Familiar.Velocity

    -- Случайное изменение направления
    if math.random() < TurnChance then
        local AngleAdd = (math.random() - 0.5) * 2 * 180 * TurnStrength
        Vel = Vel:Rotated(AngleAdd)
    end

    -- Нормализация скорости
    Vel = Vel:Resized(FamSpeed)

    -- Отталкивание от стен комнаты
    local Min = Room:GetTopLeftPos()
    local Max = Room:GetBottomRightPos()

    if Pos.X <= Min.X + 20 or Pos.X >= Max.X - 20 then
        Vel = Vector(-Vel.X, Vel.Y)
    end
    if Pos.Y <= Min.Y + 20 or Pos.Y >= Max.Y - 20 then
        Vel = Vector(Vel.X, -Vel.Y)
    end

    Familiar.Velocity = Vel
end
Mod:AddCallback(ModCallbacks.MC_FAMILIAR_UPDATE, Mod.FamiliarUpdate, F_TestItem)