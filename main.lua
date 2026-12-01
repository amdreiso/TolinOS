_G.lfs = require("lfs")

function love.load()
	require("load")()
end

require("lib.std")
local utf8 		= require("utf8")
_G.terminal 	= require("terminal")
local cs 		= require("colorscheme")
local keymap 	= require("keymap")
local input 	= ""

terminal.run("greeting")

function love.update(dt)
end

function love.draw()
	local bw, bh = window_boundaries()
	love.graphics.clear(cs.background)

	terminal.draw(0, bh-1)
	draw_text("> "..input, 0, bh, cs.text_color)
end

function love.textinput(ch)
	input = input..ch
end

function input_trim_right()
	local byteoffset = utf8.offset(input, -1)
	if byteoffset then
		input = string.sub(input, 1, byteoffset - 1)
	end
end

function input_clear() input = "" end

function love.keypressed(key)
	local alt = love.keyboard.isDown("lalt")
	local ctrl = love.keyboard.isDown("lctrl")
	local shift = love.keyboard.isDown("lshift")

	local bind = (alt and "lalt+" or "") .. (ctrl and "lctrl+" or "") .. (shift and "lshift+" or "") .. key
	keymap.find(bind).callback()

    if key == "backspace" then
		if ctrl then
			local curr = string.sub(input, string.len(input))
			while string.len(input) > 0 do
				input_trim_right()
				curr = string.sub(input, string.len(input))
				if curr == " " then break end
			end
		else
			input_trim_right()
		end
    end
	if key == "return" then
		if input ~= "" then
			terminal.run(input)
			input_clear()
		end
	end
end
