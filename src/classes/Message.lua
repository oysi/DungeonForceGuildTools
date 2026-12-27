
local NAME, env = ...;

local Message = {};
env.Message = Message;

--[==============================================[
	methods
]==============================================]--

function Message:send(result)
	if (type(result) == "string") then
		result = {result};
	end
	if (type(result) ~= "table") then
		return;
	end
	local output = {};
	for i = 1, #result do
		local val = tostring(result[i]);
		if (#val <= 255) then
			table.insert(output, val);
		else
			local s = 255 + 1 - (val:sub(1, 255):reverse():find(" ") or 1);
			table.insert(output, val:sub(1, s));
			table.insert(output, val:sub(s + 1));
		end
	end
	for i, str in ipairs(output) do
		C_Timer.After((i - 1)*0.1, function()
			C_ChatInfo.SendChatMessage(str, self.channel);
		end);
	end
end

--[==============================================[
	handlers
]==============================================]--

function Message:OnEvent(event, ...)
	local func = self[event];
	if (not func) then
		error(self.name .. ": event does not exist " .. event);
	end
	func(self, ...);
end

--[==============================================[
	static
]==============================================]--

setmetatable(Message, {
	__call = function(this, channel, text)
		local self = {};
		
		self.channel = channel;
		self.text = text;
		self.textl = text:lower();
		
		Mixin(self, Message);
		
		return self;
	end,
});
