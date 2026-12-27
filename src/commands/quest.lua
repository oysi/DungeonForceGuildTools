
local NAME, env = ...

local command = env.Command("quest");

function command:OnMessage(message)
	local quest_id, quest_title = self:get_quest_info(message.text);
	if (C_QuestLog.IsQuestFlaggedCompleted(quest_id)) then
		message:send("Done " .. quest_title);
	elseif (C_QuestLog.IsOnQuest(quest_id)) then
		message:send("In Progress " .. quest_title);
	else
		message:send("Not Done " .. quest_title);
	end
end

function command:get_quest_info(text)
	-- try pure quest id
	local quest_id = tonumber(text);
	if (quest_id) then
		return quest_id, "[" .. C_QuestLog.GetTitleForQuestID(quest_id) .. "]";
	end
	
	-- try quest link
	local quest_link = text:match("|c........|Hquest.-|h.-|h|r");
	if (not quest_link) then
		return;
	end
	local quest_id = tonumber(quest_link:match("|Hquest:(%d+)"));
	if (not quest_id) then
		return;
	end
	return quest_id, quest_link;
end
