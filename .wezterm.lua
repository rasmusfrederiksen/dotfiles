-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

config.send_composed_key_when_left_alt_is_pressed = true
config.send_composed_key_when_right_alt_is_pressed = true

-- This is where you actually apply your config choices.
-- For example, changing the initial geometry for new windows:
config.initial_cols = 120
config.initial_rows = 28

-- or, changing the font size and color scheme.
config.font = wezterm.font("MesloLGL Nerd Font Mono")
config.font_size = 19
config.color_scheme = "Catppuccin Frappe" -- or Macchiato, Mocha, Latte

config.use_fancy_tab_bar = true

config.window_frame = {
  font = wezterm.font({
    family = "MesloLGL Nerd Font Mono",
    weight = "Bold",
  }),
  font_size = 13.0,
  active_titlebar_bg = "#202435",
  inactive_titlebar_bg = "#202435",
}

config.colors = {
  tab_bar = {
    active_tab = {
      bg_color = "#8CA9EE",
      fg_color = "#1D1D1D",
      intensity = "Bold",
    },

    inactive_tab = {
      bg_color = "#1D1D1D",
      fg_color = "#6D6D6D",
    },

    inactive_tab_hover = {
      bg_color = "#45475a",
      fg_color = "#ffffff",
    },

    new_tab = {
      bg_color = "#1e1e2e",
      fg_color = "#cdd6f4",
    },
  },
}

wezterm.on("format-tab-title", function(tab)
  local process = tab.active_pane.foreground_process_name
  local proc_name = process:gsub("(.*/)(.*)", "%2")

  local cwd = ""
  local uri = tab.active_pane.current_working_dir

  if uri then
    cwd = uri.file_path:match("([^/]+)$") or uri.file_path
  end

  return {
    { Text = " 📁 " .. cwd .. "  ▶ " .. proc_name .. " " },
  }
end)

-- Disable/enable the tab bar
config.enable_tab_bar = true

-- Set the window padding
config.window_padding = {
  left = 20,
  right = 20,
  top = 20,
  bottom = 20,
}

-- Key bindings
config.keys = {
  -- Increase font size: CMD + ø
  { key = 'ø', mods = 'CMD', action = wezterm.action.IncreaseFontSize },
  -- Decrease font size: CMD + æ
  { key = 'æ', mods = 'CMD', action = wezterm.action.DecreaseFontSize },

  -- Disable the old bindings
  { key = '-', mods = 'CMD', action = wezterm.action.DisableDefaultAssignment },
  { key = "'", mods = 'CMD', action = wezterm.action.DisableDefaultAssignment },
}

-- Disable window decorations (title bar, borders, etc.)
-- config.window_decorations = "RESIZE"

-- Finally, return the configuration to wezterm:
return config
