-- pull wezterm api
local wezterm = require("wezterm")

local config = wezterm.config_builder()
local act = wezterm.action

-- Font
config.font = wezterm.font("FiraCode Nerd Font")
config.font_size = 16

-- Color Scheme
config.color_scheme = 'nightfox'

-- Tab / Window
config.enable_tab_bar = false
config.window_decorations = "RESIZE"

-- Background
config.window_background_opacity = 1.0
config.macos_window_background_blur = 25

config.keys = {
  { key = "Enter", mods = "SHIFT", action = wezterm.action { SendString = "\x1b\r" } },
  -- New: Ctrl+j to simulate Down Arrow for dropdowns
  { key = "j",     mods = "CTRL",  action = act.SendKey({ key = "DownArrow" }) },
  -- New: Ctrl+k to simulate Up Arrow for dropdowns
  { key = "k",     mods = "CTRL",  action = act.SendKey({ key = "UpArrow" }) },
}

return config
