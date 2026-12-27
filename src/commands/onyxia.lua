
local NAME, env = ...

local command = env.Command("onyxia");

function command:OnMessage(message)
	local item_id = 16309--[[Drakefire Amulet]];
	local count_bags = C_Item.GetItemCount(item_id);
	local count_bank = C_Item.GetItemCount(item_id, true) - count_bags;
	if (count_bags > 0) then
		message:send("1 (amulet in bags)");
	elseif (count_bank > 0) then
		message:send("0 (amulet in bank)");
	else
		message:send("0 (not attuned)");
	end
end
