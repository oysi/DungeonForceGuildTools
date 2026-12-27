
local NAME, env = ...;

local Command = {};
env.Command = Command;
env.commands = {};

--[==============================================[
	events
]==============================================]--

setmetatable(Command, {
	__call = function(this, name)
		if (env.commands[name]) then
			error("command already exists: '" .. tostring(name) .. "'");
		end
		
		local self = env.Module();
		
		self.name = name;
		
		Mixin(self, Command);
		
		env.commands[name] = self;
		
		return self;
	end,
});
