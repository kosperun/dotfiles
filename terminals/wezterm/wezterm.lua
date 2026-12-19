-- WezTerm config: iTerm2-like setup (2026-12-18)
local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

-- This WezTerm build crashes on GNOME's Wayland; run it through X11 (XWayland)
config.enable_wayland = false

config.font = wezterm.font 'SauceCodePro NFM'
config.color_scheme = 'Builtin Dark'

-- Shift+Enter = new line in Claude Code
-- Ctrl+Shift+T new tab, Ctrl+Shift+D / E split side by side / top-bottom
config.keys = {
  { key = 'Enter', mods = 'SHIFT', action = act.SendString '\x1b\r' },
  { key = 'd', mods = 'CTRL|SHIFT', action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  { key = 'e', mods = 'CTRL|SHIFT', action = act.SplitVertical { domain = 'CurrentPaneDomain' } },
}

-- Coloured tab strip at the top (iTerm2-style). The shell sets each tab's
-- colour at startup (see ~/.zshrc); Ctrl+Alt+1..5 recolours by hand, 0 resets.
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = false
config.tab_max_width = 40
local manual = {}
local tints = { '#2f6fbf', '#2e9e4f', '#8e44ad', '#c0392b', '#16a085' }
for i, c in ipairs(tints) do
  table.insert(config.keys, { key = tostring(i), mods = 'CTRL|ALT',
    action = wezterm.action_callback(function(window, pane)
      manual[pane:tab():tab_id()] = c
      window:invalidate()
    end) })
end
table.insert(config.keys, { key = '0', mods = 'CTRL|ALT',
  action = wezterm.action_callback(function(window, pane)
    manual[pane:tab():tab_id()] = 'none'
    window:invalidate()
  end) })

wezterm.on('format-tab-title', function(tab)
  local c = manual[tab.tab_id] or tab.active_pane.user_vars.tab_color
  local title = ' ' .. tab.active_pane.title .. ' '
  if not c or c == 'none' then return title end
  return {
    { Background = { Color = c } },
    { Foreground = { Color = '#ffffff' } },
    { Attribute = { Intensity = tab.is_active and 'Bold' or 'Normal' } },
    { Text = title },
  }
end)

-- Fill the whole tab bar with the active tab's colour (full-width strip)
wezterm.on('update-status', function(window, pane)
  local tab = window:active_tab()
  local c = manual[tab:tab_id()] or pane:get_user_vars().tab_color
  if c == 'none' then c = nil end
  local o = window:get_config_overrides() or {}
  local cur = o.colors and o.colors.tab_bar and o.colors.tab_bar.background
  if cur ~= c then
    o.colors = c and { tab_bar = { background = c } } or nil
    window:set_config_overrides(o)
  end
end)

-- Selecting text copies it straight to the clipboard
config.mouse_bindings = {
  { event = { Up = { streak = 1, button = 'Left' } }, mods = 'NONE',
    action = act.CompleteSelectionOrOpenLinkAtMouseCursor 'ClipboardAndPrimarySelection' },
  { event = { Up = { streak = 2, button = 'Left' } }, mods = 'NONE',
    action = act.CompleteSelection 'ClipboardAndPrimarySelection' },
}

return config
