
function _G.merge(a, b)
	for key, val in pairs(b) do
		a[key] = val
	end
end

function _G.print_keys(t)
	for key, _ in pairs(t) do
		print(key)
	end
end

function _G.draw_rect(fill, x, y, w, h, color)
	love.graphics.setColor(unpack(color or {1, 1, 1, 1}))
	love.graphics.rectangle(fill, x-w/2, y-h/2, w, h)
	love.graphics.setColor(unpack({1, 1, 1, 1}))
end

function _G.hex_to_color(hex)
    local r = math.floor(hex / 65536) % 256
    local g = math.floor(hex / 256) % 256
    local b = hex % 256
	return {r/255, g/255, b/255}
end

function _G.window_boundaries()
	local w, h = love.window.getMode()
	local width = w / CHAR_WIDTH
	local height = h / CHAR_HEIGHT
	return width-1, height-1
end

function _G.draw_text(str, x, y, color)
	local xx = x * CHAR_WIDTH
	local yy = y * CHAR_HEIGHT

	love.graphics.setColor(color or {0, 0, 0})
	love.graphics.print(str, xx, yy)
end

--function string_split(str, delim)
--	local i = 1
--	local word = ""
--	local t = {}
--	local len = string.len(str)
--	local dlen = string.len(delim)
--
--	while i <= len do
--		local ch = string.sub(str, i, i)
--
--		if ch == delim then
--			i = i + dlen
--			table.insert(t, word)
--			word = ""
--			goto continue
--		end
--
--		word = word .. ch
--		i = i + dlen
--
--		::continue::
--	end
--
--	if string.len(word) > 0 then
--		table.insert(t, word)
--		word = ""
--	end
--
--	return t
--end

function _G.string_split(str, delim)
    assert(delim ~= "", "Delimiter cannot be empty")

    local t = {}
    local start = 1

    while true do
        local pos = string.find(str, delim, start, true)

        if not pos then
            table.insert(t, string.sub(str, start))
            break
        end

        table.insert(t, string.sub(str, start, pos - 1))
        start = pos + #delim
    end

    return t
end

function _G.hsv_to_rgb(h, s, v)
    h = (h % 360) / 60
    s = math.max(0, math.min(1, s))
    v = math.max(0, math.min(1, v))

    local c = v * s
    local x = c * (1 - math.abs(h % 2 - 1))
    local m = v - c

    local r, g, b

    if h < 1 then
        r, g, b = c, x, 0
    elseif h < 2 then
        r, g, b = x, c, 0
    elseif h < 3 then
        r, g, b = 0, c, x
    elseif h < 4 then
        r, g, b = 0, x, c
    elseif h < 5 then
        r, g, b = x, 0, c
    else
        r, g, b = c, 0, x
    end

    return {
		r + m,
		g + m,
		b + m
    }
end

