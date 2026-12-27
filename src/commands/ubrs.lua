
local NAME, env = ...

local command = env.Command("ubrs");

function command:OnMessage(message)
	local item_id = 12344--[[Seal of Ascension]];
	local count_bags = C_Item.GetItemCount(item_id);
	local count_bank = C_Item.GetItemCount(item_id, true) - count_bags;
	if (count_bags > 0) then
		message:send("1 (seal in bags)");
	elseif (count_bank > 0) then
		message:send("0 (seal in bank)");
	else
		message:send("0 (quest not completed)");
	end
end
