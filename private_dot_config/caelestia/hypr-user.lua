-- Personal Hyprland rules. Loaded last by ~/.config/hypr/hyprland.lua, so it
-- survives caelestia dotfile updates — unlike ~/.config/hypr/hyprland/rules.lua.
hl.dispatch(hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/hold_clicker.py"))

hl.window_rule({
	match = { class = "^(chatgpt)$", title = "^(Codex)$" },
	border_size = 0,
	no_blur = true,
	no_shadow = true,
})

-- CodexBar Linux GUI (dev build from ~/repos/CodexBar/linux).
-- It is a menubar popup, not a tiled app: tiling stretches it to the full
-- column and hides its real proportions.
--
-- The app ships two windows under one class, so these match on title as well.
-- A class-only rule sized both alike, which is why the settings window came up
-- at the popup's 420 wide however much the app itself asked for.

-- The popup. 420x640 is what the app requests, matching the macOS popup.
hl.window_rule({
	match = { class = "^(app\\.codexbar\\.linux)$", title = "^(CodexBar)$" },
	float = true,
	size = "440 900",
	center = true,
})

hl.window_rule({
	match = { class = "^(io\\.github\\.zbndev\\.Tidemark)$", title = "^(Tidemark)$" },
	float = true,
	size = "1100 900",
	center = true,
	no_blur = true,
	opaque = true,
})

-- Settings: a sidebar plus a detail pane, and panes with token-account rows
-- lay those out side by side. Wider than the app's own 720x640 request so
-- nothing has to reflow into a single column.
hl.window_rule({
	match = { class = "^(app\\.codexbar\\.linux)$", title = "^(CodexBar Settings)$" },
	float = true,
	size = "1000 760",
	center = true,
})

hl.window_rule({
    match = {
        class = "firefox|Brave-browser|chromium|google-chrome|zen-alpha|microsoft-edge|Vivaldi|Vmware|io\\.github\\.totoshko88\\.RustConn",
        title = ".*(YouTube|Picture(-| )in(-| )[Pp]icture).*|Vibe Tavern|Vmware|RustConn",
    },
    tag = "+opaque",
    opacity = "1.0 override",
})

-- class and title in one match are ANDed, so the rule above only covers browser
-- windows with a matching title. Chrome is opaque on any page.
hl.window_rule({
	match = { class = "^(google-chrome)$" },
	tag = "+opaque",
	opacity = "1.0 override",
})

-- Monitors
hl.monitor({
	output = "DP-2",
	mode = "1920x1080@144",
	position = "0x0",
	scale = 1,
})

-- Input and misc
hl.config({
	input = {
		kb_layout = "us, ru",
		kb_options = "grp:alt_shift_toggle",
	},
	misc = {
		focus_on_activate = false,
	},
})

-- Tagged app rules. The caelestia tag definitions in rules.lua are registered
-- before this file loads, so each rule sets the tag (for the resizer in
-- execs.lua) and repeats that tag's own props directly.
local tag_props = {
	float = { float = true },
	float_60_70 = { float = true, size = "(monitor_w*0.6) (monitor_h*0.7)", center = true },
	float_70_80 = { float = true, size = "(monitor_w*0.7) (monitor_h*0.8)", center = true },
	game = { opaque = true, immediate = true, idle_inhibit = "always" },
}

local function tagged(tag, match)
	local rule = { match = match, tag = "+" .. tag }
	for k, v in pairs(tag_props[tag]) do
		rule[k] = v
	end
	hl.window_rule(rule)
end

tagged("float", { class = "io.github.diegopvlk.Cine" })
tagged("float", { class = "^(path of building.exe)$" })
tagged("float", { class = "xarchiver" })
tagged("float", { class = "tauri launcher.exe", title = "launcher" })
tagged("float_60_70", { class = "Stf.TicketWizard|v2rayN" })
tagged("float_60_70", { title = "^(Clash Verge)$" })
tagged("float_70_80", { class = "org.qbittorrent.qBittorrent" })
tagged("float_70_80", { class = "org.telegram.desktop", title = "^(Media viewer)$" })
tagged("game", { class = "Warcraft" })

hl.window_rule({ match = { class = "org.remmina.Remmina", title = "^(Remmina)$" }, float = true, size = "1800 1000" })
hl.window_rule({ match = { class = "^(xdg-desktop-portal-gtk)$" }, float = true, center = true, size = "900 600" })

-- The LG drops off DP for a moment on resume, which takes the whole caelestia
-- shell (and with it the lockscreen) down. When the monitor comes back and the
-- shell is gone, start it again and re-lock; allow_session_lock_restore lets
-- the new lock take over from the dead one.
-- The first minute is skipped so the monitor showing up at login does not lock.
local relock_armed_at = os.time() + 60
hl.on("monitor.added", function()
	if os.time() < relock_armed_at then
		return
	end
	hl.exec_cmd(
		"sleep 2; qs -c caelestia ipc call lock isLocked >/dev/null 2>&1 || "
			.. "{ caelestia shell -d; for i in $(seq 30); do qs -c caelestia ipc call lock lock && break; sleep 0.5; done; }"
	)
end)
