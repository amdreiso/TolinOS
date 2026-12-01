
local Command = require("lib.commands")

local Terminal = {
	logs = {},
}

function Terminal.draw(x, y)
	for i=1, #Terminal.logs do
		local log = Terminal.logs[i]

		draw_text(log.str, x, y - i, log.color)
	end
end

function Terminal.token(str, color)
	return {
		str = str,
		color = color,
	}
end

function Terminal.pushln(str, color)
	str = string.gsub(str, "\t", "  ")
	local lines = string_split(str, "\n")
	for i=1, #lines do
		table.insert(Terminal.logs, 1, Terminal.token(lines[i], color or WHITE))
	end
end

function Terminal.push(str, color)
	string.gsub(str, "\t", "    ")

	table.insert(Terminal.logs, 1, Terminal.token(str, color or WHITE))
end

function Terminal.error(str)
	table.insert(Terminal.logs, 1, Terminal.token("  "..str, RED))
end

function Terminal.run(str)
	local args = string_split(str, " ")
	local cmd = table.remove(args, 1)

	Terminal.push("> " .. str, hex_to_color(0xaaaaaa))

	local lookup = Command.get(cmd)

	if lookup == nil then 
		Terminal.error("Command '"..cmd.."' not found.")
		return
	end

	lookup.call(args)
end

return Terminal

