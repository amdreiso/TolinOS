

local c = {}
local hc = hex_to_color

_G.WHITE = hc(0xFFFFFF)
_G.BLACK = hc(0x000000)
_G.RED = hc(0xFF5555)
_G.GREEN = hc(0x55FF55)
_G.BLUE = hc(0x5555FF)
_G.YELLOW = hc(0xFFFF55)
_G.MAGENTA = hc(0xFF55FF)
_G.AQUA = hc(0x55FFFF)

c.background = hc(0x181818)
c.text_color = hc(0xffffff)

return c

