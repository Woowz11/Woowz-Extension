I_TestItem = WE:FindItem("Woowz Extension Test Item")
I_TestItem_Config = ItemConfig:GetCollectible(I_TestItem)

F_TestItem = WE:FindEntity("Woowz Extension Test Item")

Mod_TestItem = {}

local FamSpeed     = 2.5
local TurnChance   = 0.04
local TurnStrength = 0.35

Mod:AddCallback(ModCallbacks.MC_FAMILIAR_UPDATE, function(_, Familiar)
	local Sprite = Familiar:GetSprite()
	
	Sprite:Play("Float")
	
	local Room = Game():GetRoom()
    local Pos = Familiar.Position
    local Vel = Familiar.Velocity

    --[[if math.random() < TurnChance then
        local AngleAdd = (math.random() - 0.5) * 2 * 180 * TurnStrength
        Vel = Vel:Rotated(AngleAdd)
    end

    Vel = Vel:Resized(FamSpeed)

    local Min = Room:GetTopLeftPos()
    local Max = Room:GetBottomRightPos()

    if Pos.X <= Min.X + 20 or Pos.X >= Max.X - 20 then
        Vel = Vector(-Vel.X, Vel.Y)
    end
    if Pos.Y <= Min.Y + 20 or Pos.Y >= Max.Y - 20 then
        Vel = Vector(Vel.X, -Vel.Y)
    end]]

    Familiar.Velocity = Vector(5,0)--Vel

end, F_TestItem)

function Mod_TestItem:Add(Type, Charge, FirstTime, Slot, VarData, Player)
	Game():AddPixelation(100)
	Game():GetHUD():ShowItemText("WOOWZ EXTENSION TEST ITEM -> x" .. 2 ^ (WE:TotalCollectible(I_TestItem, Player)))
end

function Mod_TestItem:CacheDamage(Player, CacheFlagValue)
	Player.Damage = Player.Damage + 2 ^ (WE:TotalCollectible(I_TestItem, Player))
end

function Mod_TestItem:CacheFamiliars(Player, CacheFlagValue)
	local Amount = Player:GetCollectibleNum(I_TestItem)
	Player:CheckFamiliar(F_TestItem, Amount, RNG(), I_TestItem_Config)
end