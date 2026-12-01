-- Overrides for ~/.config/hypr/variables.lua. Applied before the hypr configs
-- load, so binds, gaps and execs pick these up.
return {
	-- Apps
	terminal = "kitty",
	browser = "google-chrome",
	editor = "code",
	fileExplorer = "nautilus",

	-- Gaps
	workspaceGaps = 10,
	singleWindowGapsOut = 10,

	-- Cursor
	cursorTheme = "Bibata-Modern-Classic",

	-- Keybinds
	kbTerminal = "SUPER + Return",
}
