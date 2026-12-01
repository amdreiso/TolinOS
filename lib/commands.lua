
local Command = {
	list = {},
}

function Command.set(name, fn, argc)
	Command.list[name] = {
		call = fn,
		argc = argc or 0
	}
end

function Command.get(name)
	return Command.list[name]
end

-- Built-ins
Command.set("exit", function(args)
	os.exit()
end)

Command.set("whoami", function(args)
	Terminal.pushln("andy")
end)

Command.set("echo", function(args)
	local final = ""
	for _, arg in ipairs(args) do
		final = final .. arg .." "
	end
	Terminal.pushln(final)
end)

Command.set("clear", function(args)
	Terminal.logs = {}
end)

Command.set("greeting", function(args)
	Terminal.push("	     .->    (`-')  _                             <-. (`-')   (`-')  _    (`-')               ", 	 hsv_to_rgb(0,   255, 255));
	Terminal.push(" (`(`-')/`) ( OO).-/  <-.    _             .->      \\(OO )_  ( OO).-/    ( OO).->       .->   ", 	 hsv_to_rgb(16,  255, 255));
	Terminal.push(",-`( OO).',(,------.,--. )   \\-,-----.(`-')----. ,--./  ,-.)(,------.    /    '._  (`-')----. ", 	 hsv_to_rgb(32,  255, 255));
	Terminal.push("|  |\\  |  | |  .---'|  (`-')  |  .--./( OO).-.  '|   `.'   | |  .---'    |'--...__)( OO).-.  '", 	 hsv_to_rgb(48,  255, 255));
	Terminal.push("|  | '.|  |(|  '--. |  |OO ) /_) (`-')( _) | |  ||  |'.'|  |(|  '--.     `--.  .--'( _) | |  |", 	 hsv_to_rgb(64,  255, 255));
	Terminal.push("|  |.'.|  | |  .--'(|  '__ | ||  |OO ) \\|  |)|  ||  |   |  | |  .--'        |  |    \\|  |)|  |", 	 hsv_to_rgb(80,  255, 255));
	Terminal.push("|   ,'.   | |  `---.|     |'(_'  '--'\\  '  '-'  '|  |   |  | |  `---.       |  |     '  '-'  '", 	 hsv_to_rgb(96,  255, 255));
	Terminal.push("`--'   '--' `------'`-----'    `-----'   `-----' `--'   `--' `------'       `--'      `-----' ", 	 hsv_to_rgb(112, 255, 255));
	Terminal.push("                                 <-. (`-')_  (`-').->                    (`-')  _             ", 	 hsv_to_rgb(128, 255, 255));
	Terminal.push("             _             .->      \\( OO) ) ( OO)_      .->      <-.    ( OO).-/             ", 	 hsv_to_rgb(144, 255, 255));
	Terminal.push("             \\-,-----.(`-')----. ,--./ ,--/ (_)--\\_)(`-')----.  ,--. )  (,------.             ", 	 hsv_to_rgb(160, 255, 255));
	Terminal.push("              |  .--./( OO).-.  '|   \\ |  | /    _ /( OO).-.  ' |  (`-') |  .---'             ", 	 hsv_to_rgb(176, 255, 255));
	Terminal.push("             /_) (`-')( _) | |  ||  . '|  |)\\_..`--.( _) | |  | |  |OO )(|  '--.              ", 	 hsv_to_rgb(192, 255, 255));
	Terminal.push("             ||  |OO ) \\|  |)|  ||  |\\    | .-._)   \\\\|  |)|  |(|  '__ | |  .--'              ",  hsv_to_rgb(208, 255, 255));
	Terminal.push("            (_'  '--'\\  '  '-'  '|  | \\   | \\       / '  '-'  ' |     |' |  `---.             ", 	 hsv_to_rgb(224, 255, 255));
	Terminal.push("               `-----'   `-----' `--'  `--'  `-----'   `-----'  `-----'  `------'             ", 	 hsv_to_rgb(240, 255, 255));
end)

Command.set("cat", function(args)
	local f = io.open(args[1], "r")
	if not f then
		Terminal.error("File '"..args[1].."' not found.")
		return
	end
	local content = f:read("*a")
	f:close()
	Terminal.pushln(content)
end)

Command.set("touch", function(args)
	local f = io.open(args[1], "w")
	f:write("")
	f:close()
end)

return Command

