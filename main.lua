
love.graphics.setNewFont(
	"data/BigBlueTerm437NerdFontMono-Regular.ttf", 12)
_G.FONT = love.graphics.getFont()
_G.CHAR_WIDTH = FONT:getWidth("a")
_G.CHAR_HEIGHT = FONT:getHeight()

require("lib.std")
local utf8 = require("utf8")
_G.Terminal = require("terminal")
local cs = require("colorscheme")
local input = ""

function love.load()
	love.window.setFullscreen(true)
	love.window.setTitle("TolinOS")
end

function love.update(dt)
end

function love.draw()
	local bw, bh = window_boundaries()
	love.graphics.clear(cs.background)

	Terminal.draw(0, bh-1)

	draw_text("> "..input, 0, bh, cs.text_color)
end

function love.textinput(ch)
	input = input .. ch
end

function input_trim_right()
	local byteoffset = utf8.offset(input, -1)

	if byteoffset then
		input = string.sub(input, 1, byteoffset - 1)
	end
end

function input_clear()
	input = ""
end

function love.keypressed(key)
    if key == "backspace" then
		if love.keyboard.isDown("lctrl") then
			local curr = string.sub(input, string.len(input))
			while string.len(input) > 0 do
				input_trim_right()

				curr = string.sub(input, string.len(input))
				if curr == " " then
					break
				end
			end
		else
			input_trim_right()
		end
    end
	if key == "return" then
		if input ~= "" then
			Terminal.run(input)
			input_clear()
		end
	end
end

