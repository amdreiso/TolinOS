local keymap = {
	binding = {},
}

_G.MOD 		= "lalt"
_G.SHIFT 	= "lshift"
_G.CTRL 	= "lctrl"

function keymap.set(bind, callback)
	local result = ""
	if type(bind) == "table" then
		for i=1, #bind do
			local val = bind[i]

			if i > 0 and i < #bind then
				result = result..val.."+"
			else
				result = result..val
			end
		end

	elseif type(bind) == "string" then
		result = bind
	end

	result = string.lower(result)

	keymap.binding[result] = {
		callback = callback,
	}
end

function keymap.find(bind)
	local lookup = keymap.binding[bind]
	if lookup == nil then 
		return {
			callback = function()
			end
		}
	end
	return lookup
end

keymap.set({MOD, SHIFT, "a"}, function()
	terminal.push("Hello, world!")
end)

return keymap
