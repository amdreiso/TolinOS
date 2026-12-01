
local cmd = {
	list = {},
}

function cmd.set(name, fn, argc)
	cmd.list[name] = {
		callback = fn,
		argc = argc or 0
	}
end

function cmd.get(name)
	return cmd.list[name]
end

-- Built-ins
cmd.set("exit", function(args)
	os.exit()
end)

cmd.set("whoami", function(args)
	terminal.pushln("andy")
end)

cmd.set("echo", function(args)
	local final = ""
	for _, arg in ipairs(args) do
		final = final .. arg .." "
	end
	terminal.pushln(final)
end)

cmd.set("clear", function(args)
	terminal.logs = {}
end)

cmd.set("greeting", function(args)
	terminal.push("	     .->    (`-')  _                             <-. (`-')   (`-')  _    (`-')               ", 	 hsv_to_rgb(0,   255, 255));
	terminal.push(" (`(`-')/`) ( OO).-/  <-.    _             .->      \\(OO )_  ( OO).-/    ( OO).->       .->   ", 	 hsv_to_rgb(16,  255, 255));
	terminal.push(",-`( OO).',(,------.,--. )   \\-,-----.(`-')----. ,--./  ,-.)(,------.    /    '._  (`-')----. ", 	 hsv_to_rgb(32,  255, 255));
	terminal.push("|  |\\  |  | |  .---'|  (`-')  |  .--./( OO).-.  '|   `.'   | |  .---'    |'--...__)( OO).-.  '", 	 hsv_to_rgb(48,  255, 255));
	terminal.push("|  | '.|  |(|  '--. |  |OO ) /_) (`-')( _) | |  ||  |'.'|  |(|  '--.     `--.  .--'( _) | |  |", 	 hsv_to_rgb(64,  255, 255));
	terminal.push("|  |.'.|  | |  .--'(|  '__ | ||  |OO ) \\|  |)|  ||  |   |  | |  .--'        |  |    \\|  |)|  |", 	 hsv_to_rgb(80,  255, 255));
	terminal.push("|   ,'.   | |  `---.|     |'(_'  '--'\\  '  '-'  '|  |   |  | |  `---.       |  |     '  '-'  '", 	 hsv_to_rgb(96,  255, 255));
	terminal.push("`--'   '--' `------'`-----'    `-----'   `-----' `--'   `--' `------'       `--'      `-----' ", 	 hsv_to_rgb(112, 255, 255));
	terminal.push("                                 <-. (`-')_  (`-').->                    (`-')  _             ", 	 hsv_to_rgb(128, 255, 255));
	terminal.push("             _             .->      \\( OO) ) ( OO)_      .->      <-.    ( OO).-/             ", 	 hsv_to_rgb(144, 255, 255));
	terminal.push("             \\-,-----.(`-')----. ,--./ ,--/ (_)--\\_)(`-')----.  ,--. )  (,------.             ", 	 hsv_to_rgb(160, 255, 255));
	terminal.push("              |  .--./( OO).-.  '|   \\ |  | /    _ /( OO).-.  ' |  (`-') |  .---'             ", 	 hsv_to_rgb(176, 255, 255));
	terminal.push("             /_) (`-')( _) | |  ||  . '|  |)\\_..`--.( _) | |  | |  |OO )(|  '--.              ", 	 hsv_to_rgb(192, 255, 255));
	terminal.push("             ||  |OO ) \\|  |)|  ||  |\\    | .-._)   \\\\|  |)|  |(|  '__ | |  .--'              ",  hsv_to_rgb(208, 255, 255));
	terminal.push("            (_'  '--'\\  '  '-'  '|  | \\   | \\       / '  '-'  ' |     |' |  `---.             ", 	 hsv_to_rgb(224, 255, 255));
	terminal.push("               `-----'   `-----' `--'  `--'  `-----'   `-----'  `-----'  `------'             ", 	 hsv_to_rgb(240, 255, 255));
end)

cmd.set("cat", function(args)
	local f = io.open(args[1], "r")
	if not f then
		terminal.error("File '"..args[1].."' not found.")
		return
	end
	local content = f:read("*a")
	f:close()
	terminal.pushln(content)
end)

cmd.set("touch", function(args)
	local f = io.open(args[1], "w")
	f:write("")
	f:close()
end)

cmd.set("ls", function(args)
	for file in lfs.dir(lfs.currentdir()) do
		if file ~= "." and file ~= ".." then
			local name = file:gsub("%..*$", "")
			terminal.push(file)
		end
	end
end)

return cmd 

