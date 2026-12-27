
--! Copied from OysiUGuildWA
--! TODO: REWRITE

local NAME, env = ...

local command = env.Command("rep");

local function get_rep_text(factionID)
	-- major faction
	local info = C_MajorFactions.GetMajorFactionData(factionID);
	if (info and info.name) then
		if (not info.renownLevelThreshold) then
			return info.name .. ": Renown " .. info.renownLevel
		end
		local cur = info.renownReputationEarned;
		local max = info.renownLevelThreshold;
		return
			info.name .. ": Renown " .. info.renownLevel
			.. " (" .. BreakUpLargeNumbers(cur) .. " / " .. BreakUpLargeNumbers(max) .. ")";
	end
	
	-- friendship
	local info = C_GossipInfo.GetFriendshipReputation(factionID);
	if (info and info.name) then
		if (not info.nextThreshold) then
			return info.name .. ": " .. info.reaction
		end
		local cur = info.standing - info.reactionThreshold;
		local max = info.nextThreshold - info.reactionThreshold;
		return
			info.name .. ": " .. info.reaction
			.. " (" .. BreakUpLargeNumbers(cur) .. " / " .. BreakUpLargeNumbers(max) .. ")";
	end
	
	-- local name, _, standingID, bar_min, bar_max, bar_val = GetFactionInfoByID(factionID)
	-- if not name then
	-- 	return
	-- end
	
	local factionData = C_Reputation.GetFactionDataByID(factionID)
	if not factionData then
		return
	end
	local name = factionData.name
	local standingID = factionData.reaction
	local bar_min = factionData.currentReactionThreshold
	local bar_max = factionData.nextReactionThreshold
	local bar_val = factionData.currentStanding
	
	local min = bar_val - bar_min
	local max = bar_max - bar_min
	
	local friendID, _, _, friendName, _, _, friendTextLevel = C_GossipInfo.GetFriendshipReputation(factionID)
	
	local disp_name = friendID and friendName or name
	local disp_standing = friendID and friendTextLevel or _G["FACTION_STANDING_LABEL" .. standingID] or standingID
	
	local str = ""
	str = str .. disp_name .. ": " .. disp_standing
	if not (min == 0 and max == 0) then
		str = str .. " (" .. BreakUpLargeNumbers(min) .. " / " .. BreakUpLargeNumbers(max) .. ")"
	end
	return str
end

function command:OnMessage(message)
	local list = {}
	
	for i = 1, 10000 do
		-- local name, _, _, _, _, _, _, _, _, _, _, _, _, id = GetFactionInfo(i)
		local factionData = C_Reputation.GetFactionDataByIndex(i);
		if (factionData) then
			local name = factionData.name;
			local id = factionData.factionID;
			if not name then
				break
			end
			table.insert(list, {
				name = name;
				id = id;
			})
		end
	end
	
	local msg = message.textl:gsub("[%p%s]", "")
	
	for _, info in pairs(list) do
		local name = info.name:lower():gsub("[%p%s]", "")
		local match = name:match(msg)
		info.correct = 0
		info.early = false
		if match then
			info.correct = #match / #name
			if name:sub(1, #match) == match then
				info.early = true
			end
		end
	end
	
	table.sort(list, function(a, b)
		if a.early ~= b.early then
			return a.early and not b.early
		elseif a.correct ~= b.correct then
			return a.correct > b.correct
		else
			return a.name < b.name
		end
	end)
	
	local info = list[1]
	if info and info.correct > 0 then
		message:send(get_rep_text(info.id));
	end
end
