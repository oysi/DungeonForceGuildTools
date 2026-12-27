
local NAME, env = ...

local command = env.Command("test");

function command:OnMessage(message)
	message:send("received " .. message.text);
end
