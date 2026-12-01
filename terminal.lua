local cmd = require("lib.commands")

local terminal = {
	logs = {},
}

function terminal.draw(x, y)
	for i=1, #terminal.logs do
		local log = terminal.logs[i]

		draw_text(log.str, x, y - i, log.color)
	end
end

function terminal.token(str, color)
	return {
		str = str,
		color = color,
	}
end

function terminal.pushln(str, color)
	str = string.gsub(str, "\t", "  ")
	local lines = string_split(str, "\n")
	for i=1, #lines do
		table.insert(terminal.logs, 1, terminal.token(lines[i], color or WHITE))
	end
end

function terminal.push(str, color)
	str = string.gsub(str, "\t", "    ")
	table.insert(terminal.logs, 1, terminal.token(str, color or WHITE))
end

function terminal.error(str)
	table.insert(terminal.logs, 1, terminal.token("  "..str, RED))
end

function terminal.run(str)
	local args = string_split(str, " ")
	local command = table.remove(args, 1)

	terminal.push("> " .. str, hex_to_color(0xaaaaaa))

	local lookup = cmd.get(command)

	if lookup == nil then 
		terminal.error("Command '"..command.."' not found.")
		return
	end

	lookup.callback(args)
end

return terminal
