--[[--
	by ALA 
--]]--
----------------------------------------------------------------------------------------------------
local __addon, __private = ...;
local MT = __private.MT;
local CT = __private.CT;
local VT = __private.VT;
local DT = __private.DT;


-->		upvalue
	local _G = _G;

-->


-->		****
MT.BuildEnv("!Pig");
-->		****


MT.RegsiterAuctionModOnLoad("!Pig", function()
	if PIG then
		local _, Data = unpack(PIG)
		if Data and Data.GetAHCacheItemG then
			local mod = {  };
			local GetAHCacheItemG = Data.GetAHCacheItemG
			mod.F_QueryPriceByName = GetAHCacheItemG;
			mod.F_QueryPriceByID = function(id, num)
				local name = mod.F_QueryNameByID(id);
				if name then
					return GetAHCacheItemG(name, num)
				end
			end
			-- mod.F_OnDBUpdate = function() end
			MT.AddAuctionMod("!Pig", mod);
		end
	end
end);
