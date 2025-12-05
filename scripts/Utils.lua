WE = {}

function WE:TotalCollectible(Collectible, Player)
	return Player:GetEffects():GetCollectibleEffectNum(Collectible) + Player:GetCollectibleNum(Collectible)
end

function WE:FindItem(Name)
	local R = Isaac.GetItemIdByName(Name)
	if(R == -1)then error("WE: Not found Item [" .. Name .. "]!") end
	return R
end

function WE:FindEntity(Name)
	local R = Isaac.GetEntityVariantByName(Name)
	if(R == -1)then error("WE: Not found Entity [" .. Name .. "]!") end
	return R
end