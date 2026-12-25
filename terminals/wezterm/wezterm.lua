-- WezTerm config, shared by the Mac and the Linux machine (merged 2026-12-19).
-- Mac:   ~/.config/wezterm/wezterm.lua is a symlink to this file. Separate windows,
--        no tab bar; iTerm's colors and keys.
-- Linux: as set up there on 2026-12-18 (X11, tabs and splits, Builtin Dark).
-- Both:  Claude sessions get a colored strip at the top of the window (see claude() in
--        ~/.zshrc), so they can be told apart in Alt-Tab.
-- Reload: automatic when this file is saved.
local wezterm = require("wezterm")
local act = wezterm.action
local config = wezterm.config_builder()
local is_mac = wezterm.target_triple:find("darwin") ~= nil

config.keys = {
	-- Shift+Enter = new line in Claude Code
	{ key = "Enter", mods = "SHIFT", action = act.SendString("\x1b\r") },
}

if is_mac then
	---------------------------------------------------------------- fonts
	-- Latin + Nerd Font icons first; Indic scripts fall back to Noto.
	-- Note (2026-12-19): Bengali conjuncts after a space still break in WezTerm (tested:
	-- nightly, Kohinoor, static Noto, Bengali font first). For reading Bengali use the
	-- browser search page or IAST output.
	config.font = wezterm.font_with_fallback({
		{ family = "SauceCodePro Nerd Font Mono", weight = "Regular" },
		"Noto Sans Bengali",
		"Noto Sans Devanagari",
		"Noto Sans Oriya",
	})
	config.font_size = 14
	config.harfbuzz_features = { "calt=0", "clig=0", "liga=0" } -- no code ligatures

	---------------------------------------------------------------- colors
	-- Exactly what iTerm shows: its "Default" profile, light-mode slot (set to a dark
	-- theme), copied 2026-12-19. Always used, whatever the macOS mode.
	config.color_schemes = {
		["iTerm Default"] = {
			background = "#1A1A1A",
			foreground = "#E6E6E6",
			cursor_bg = "#E5E5E5",
			cursor_fg = "#1A1A1A", -- iTerm says #FFFFFF, unreadable on a light cursor
			cursor_border = "#E5E5E5",
			selection_bg = "#B3D7FF",
			selection_fg = "#000000",
			ansi = { "#0C0D0E", "#E31A1C", "#31A354", "#DCA060", "#3182BD", "#756BB1", "#00C5C7", "#C7C7C7" },
			brights = { "#686868", "#DD7975", "#58E790", "#ECE100", "#A7ABF2", "#E17EE1", "#60FDFF", "#FFFFFF" },
		},
	}
	config.color_scheme = "iTerm Default"

	---------------------------------------------------------------- windows
	config.enable_tab_bar = false -- switched on per window when a strip color is set (below)
	config.window_decorations = "TITLE|RESIZE"
	config.window_padding = { left = 6, right = 6, top = 4, bottom = 4 }
	config.initial_cols = 120
	config.initial_rows = 36
	config.adjust_window_size_when_changing_font_size = false
	config.native_macos_fullscreen_mode = true
	config.window_close_confirmation = "NeverPrompt" -- like iTerm: Cmd+W just closes
	config.quit_when_all_windows_are_closed = false -- stays in the Dock like a Mac app
	config.default_cwd = wezterm.home_dir

	---------------------------------------------------------------- behaviour
	config.scrollback_lines = 100000 -- iTerm had unlimited scrollback
	config.audible_bell = "Disabled"
	config.visual_bell = { fade_in_duration_ms = 40, fade_out_duration_ms = 80 }
	config.colors = { visual_bell = "#3c3836" }
	config.check_for_updates = false -- nightly build; update: brew upgrade --cask --greedy wezterm@nightly
	config.set_environment_variables = { PATH = "/opt/homebrew/bin:" .. os.getenv("PATH") }
	-- Left Option = Meta (Alt-b/f in zsh); right Option still types special characters.
	config.send_composed_key_when_left_alt_is_pressed = false
	config.send_composed_key_when_right_alt_is_pressed = true

	---------------------------------------------------------------- keys
	for _, k in ipairs({
		-- Option-Left/Right: one word back/forward
		{ key = "LeftArrow", mods = "OPT", action = act.SendString("\x1bb") },
		{ key = "RightArrow", mods = "OPT", action = act.SendString("\x1bf") },
		-- Cmd-Left/Right: start/end of line; Cmd-Backspace: delete the line
		{ key = "LeftArrow", mods = "CMD", action = act.SendString("\x01") },
		{ key = "RightArrow", mods = "CMD", action = act.SendString("\x05") },
		{ key = "Backspace", mods = "CMD", action = act.SendString("\x15") },
		-- Cmd+T opens a window too (windows, not tabs)
		{ key = "t", mods = "CMD", action = act.SpawnWindow },
		-- Cmd+K: clear screen and scrollback
		{ key = "k", mods = "CMD", action = act.Multiple({
			act.ClearScrollback("ScrollbackAndViewport"),
			act.SendKey({ key = "L", mods = "CTRL" }),
		}) },
		-- Cmd+F: search the scrollback; Cmd+Shift+Space: pick a path/URL/hash by keyboard
		{ key = "f", mods = "CMD", action = act.Search({ CaseInSensitiveString = "" }) },
		{ key = " ", mods = "CMD|SHIFT", action = act.QuickSelect },
		-- Cmd+, : edit this file in nvim, in its own window
		{ key = ",", mods = "CMD", action = act.SpawnCommandInNewWindow({
			cwd = wezterm.home_dir,
			args = { "/opt/homebrew/bin/nvim", wezterm.config_file },
		}) },
	}) do
		table.insert(config.keys, k)
	end

	-- Every new window opens maximized ("Fill": whole screen, menu bar and Dock stay).
	-- Done once per window, so a window resized by hand stays as it is after a reload.
	wezterm.on("window-config-reloaded", function(window)
		local key = "maximized_" .. window:window_id()
		if not wezterm.GLOBAL[key] then
			wezterm.GLOBAL[key] = true
			window:maximize()
		end
	end)
else
	---------------------------------------------------------------- Linux (2026-12-18)
	-- This WezTerm build crashes on GNOME's Wayland; run it through X11 (XWayland)
	config.enable_wayland = false
	config.font = wezterm.font("SauceCodePro NFM")
	config.color_scheme = "Builtin Dark"
	config.hide_tab_bar_if_only_one_tab = false
	-- Ctrl+Shift+T new tab, Ctrl+Shift+D / E split side by side / top-bottom
	table.insert(config.keys, { key = "d", mods = "CTRL|SHIFT", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) })
	table.insert(config.keys, { key = "e", mods = "CTRL|SHIFT", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) })
	-- Selecting text copies it straight to the clipboard
	config.mouse_bindings = {
		{ event = { Up = { streak = 1, button = "Left" } }, mods = "NONE",
			action = act.CompleteSelectionOrOpenLinkAtMouseCursor("ClipboardAndPrimarySelection") },
		{ event = { Up = { streak = 2, button = "Left" } }, mods = "NONE",
			action = act.CompleteSelection("ClipboardAndPrimarySelection") },
	}
end

------------------------------------------------------------------------ links
-- Cmd+click (Mac) / Ctrl+click (Linux) opens the link under the mouse, also inside
-- programs that take over the mouse (Claude Code, nvim, tmux).
local link_mod = is_mac and "CMD" or "CTRL"
local mouse = config.mouse_bindings or {}
for _, reporting in ipairs({ false, true }) do
	table.insert(mouse, { event = { Down = { streak = 1, button = "Left" } }, mods = link_mod,
		mouse_reporting = reporting, action = act.Nop })
	table.insert(mouse, { event = { Up = { streak = 1, button = "Left" } }, mods = link_mod,
		mouse_reporting = reporting, action = act.OpenLinkAtMouseCursor })
end
config.mouse_bindings = mouse

------------------------------------------------------------------------ window title
-- Window title = Claude session name; without Claude, the current folder name.
-- Claude's titles start with a status symbol (✳ ◐ ⠂ …, UTF-8 lead byte E2) and a space.
wezterm.on("format-window-title", function(tab, pane, tabs, panes, cfg)
	if pane.title:find("^\xE2[\x80-\xBF][\x80-\xBF] ") then
		return pane.title
	end
	local cwd = pane.current_working_dir
	if cwd then
		local path = type(cwd) == "userdata" and cwd.file_path or tostring(cwd):gsub("^file://[^/]*", "")
		return path:match("([^/]+)/?$") or path
	end
	return pane.title
end)

------------------------------------------------------------------------ colored strip
-- claude() in ~/.zshrc sets the user variable "tab_color" (a project's own color, or a
-- random one). The whole tab bar is then filled with it: a full-width strip at the top.
-- By hand: Ctrl+Alt+1..5 = a color, Ctrl+Alt+0 = no strip.
-- On the Mac the tab bar is only shown while a strip color is set.
config.use_fancy_tab_bar = false
config.tab_max_width = 100 -- room for the session name; several tabs share the width
local manual = {}
local tints = { "#2f6fbf", "#2e9e4f", "#8e44ad", "#c0392b", "#16a085" }
for i, c in ipairs(tints) do
	table.insert(config.keys, { key = tostring(i), mods = "CTRL|ALT",
		action = wezterm.action_callback(function(window, pane)
			manual[pane:tab():tab_id()] = c
			window:invalidate()
		end) })
end
table.insert(config.keys, { key = "0", mods = "CTRL|ALT",
	action = wezterm.action_callback(function(window, pane)
		manual[pane:tab():tab_id()] = "none"
		window:invalidate()
	end) })

local function strip_color(tab_id, vars)
	local c = manual[tab_id] or vars.tab_color
	if c == "none" or c == "" then
		return nil
	end
	return c
end

wezterm.on("format-tab-title", function(tab)
	local c = strip_color(tab.tab_id, tab.active_pane.user_vars)
	local title = " " .. tab.active_pane.title .. " "
	if not c then
		return title
	end
	return {
		{ Background = { Color = c } },
		{ Foreground = { Color = "#ffffff" } },
		{ Attribute = { Intensity = tab.is_active and "Bold" or "Normal" } },
		{ Text = title },
	}
end)

wezterm.on("update-status", function(window, pane)
	local tab = window:active_tab()
	local c = strip_color(tab:tab_id(), pane:get_user_vars())
	local o = window:get_config_overrides() or {}
	local cur = o.colors and o.colors.tab_bar and o.colors.tab_bar.background
	local show = c ~= nil or not is_mac
	if cur ~= c or (is_mac and o.enable_tab_bar ~= show) then
		o.colors = c and { tab_bar = { background = c }, visual_bell = "#3c3836" } or nil
		if is_mac then
			o.enable_tab_bar = show
		end
		window:set_config_overrides(o)
	end
	-- With a single tab, center the session name in the strip (blank space to its left)
	local pad = 0
	if show and #window:mux_window():tabs() == 1 then
		local width = math.min(wezterm.column_width(pane:get_title()) + 2, config.tab_max_width)
		pad = math.max(0, math.floor((tab:get_size().cols - width) / 2))
	end
	window:set_left_status(string.rep(" ", pad))
end)

return config
