return function()
	love.window.setFullscreen(true)
	love.window.setTitle("TolinOS")

	love.graphics.setNewFont(
		"data/BigBlueTerm437NerdFontMono-Regular.ttf", 12)
	_G.FONT = love.graphics.getFont()
	_G.CHAR_WIDTH = FONT:getWidth("a")
	_G.CHAR_HEIGHT = FONT:getHeight()

	-- TODO: Load config
end
