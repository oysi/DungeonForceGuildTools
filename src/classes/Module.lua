
local NAME, env = ...;

local Module = {};
env.Module = Module;

--[==============================================[
	init
]==============================================]--

function Module:init()
	-- handlers
	if (self.OnEvent) then
		self:SetScript("OnEvent", self.OnEvent);
	end
	if (self.OnUpdate) then
		self:SetScript("OnUpdate", self.OnUpdate);
	end
	
	-- events
	for i, v in pairs(self) do
		if (env.is_event(i)) then
			self:RegisterEvent(i);
		end
	end
	
	-- init
	if (self.OnInit) then
		self:OnInit();
	end
end

--[==============================================[
	handlers
]==============================================]--

function Module:OnEvent(event, ...)
	local func = self[event];
	if (not func) then
		error(self.name .. ": event does not exist " .. event);
	end
	func(self, ...);
end

--[==============================================[
	static
]==============================================]--

setmetatable(Module, {
	__call = function(this)
		local self = CreateFrame("Frame");
		
		Mixin(self, Module);
		
		return self;
	end,
});
