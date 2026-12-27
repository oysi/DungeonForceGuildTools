
local NAME, env = ...;

do
	local frame = CreateFrame("Frame");
	
	local cache_event = {};
	local cache_uevent = {};
	
	function env.is_event(event)
		local bool = cache_event[event];
		if (bool == nil) then
			bool = pcall(frame.RegisterEvent, frame, event);
			cache_event[event] = bool;
			frame:UnregisterAllEvents();
		end
		return bool;
	end
	
	function env.is_unit_event(event)
		local bool = cache_uevent[event];
		if (bool == nil) then
			bool = pcall(frame.RegisterUnitEvent, frame, event, "player");
			cache_uevent[event] = bool;
			frame:UnregisterAllEvents();
		end
		return bool;
	end
end
