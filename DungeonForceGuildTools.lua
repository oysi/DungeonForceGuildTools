
local NAME, env = ...

env.MAJOR = "DungeonForceGuildTools";
env.MINOR = 0;

local module = env.Module()

--[==============================================[
	init
]==============================================]--

function module:OnInit()
	self.last_time = GetServerTime();
end

--[==============================================[
	handlers
]==============================================]--

function module:OnChat(channel, text, _, _, _, _, _, _, _, _, _, _, guid)
	if (issecurevalue(text) or issecurevalue(guid)) then
		return;
	end
	
	if ((GetServerTime() - self.last_time) < 1) then
		return;
	end
	
	local name, args = text:match("^!(%a+) ?(.*)$");
	if (not name) then
		return;
	end
	
	name = name:lower();
	
	local is_self = guid == UnitGUID("player");
	
	if (name:sub(1, 2) == "my") then
		if (not is_self) then
			return;
		end
		name = name:sub(3);
	end
	
	local command = env.commands[name];
	if (not command) then
		return;
	end
	
	if (command.self_only and not is_self) then
		return;
	end
	
	local message = env.Message(channel, args);
	
	command:OnMessage(message);
	
	self.last_time = GetServerTime();
end

--[==============================================[
	events
]==============================================]--

-- function module:CHAT_MSG_SAY(...)
-- 	self:OnChat("SAY", ...);
-- end

function module:CHAT_MSG_PARTY(...)
	self:OnChat("PARTY", ...);
end

function module:CHAT_MSG_PARTY_LEADER(...)
	self:OnChat("PARTY", ...);
end

function module:CHAT_MSG_RAID(...)
	self:OnChat("RAID", ...);
end

function module:CHAT_MSG_RAID_LEADER(...)
	self:OnChat("RAID", ...);
end

function module:CHAT_MSG_GUILD(...)
	self:OnChat("GUILD", ...);
end

--[==============================================[
	init
]==============================================]--

module:init();
