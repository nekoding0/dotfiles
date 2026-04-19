local wezterm = require("wezterm")

return {
  -- Font
  font = wezterm.font_with_fallback({
    "Fira Code",
    "GeistMono Nerd Font",
  }),

  font_size = 12.5,

  -- Color scheme
  color_scheme = "Catppuccin Mocha",

  -- Window
  window_background_opacity = 0.92,
  window_decorations = "RESIZE",

  -- Cursor Shape
  default_cursor_style = "BlinkingBlock",
  cursor_blink_rate = 500,

  -- Tabs Configuration
  enable_tab_bar = false,

  -- Pane Configuration
  adjust_window_size_when_changing_font_size = false,
  window_padding = {
    left = 10,
    right = 10,
    top = 10,
    bottom = 10,
  },

  -- Performance
  max_fps = 60,

  -- Scrollbar
  scrollback_lines = 5000,
  hide_scrollbars = true,
}
