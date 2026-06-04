local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- Font
config.font = wezterm.font_with_fallback({
	"Hack Nerd Font Mono",
})
config.font_size = 16.0
config.line_height = 1.1
config.cell_width = 1.0
config.freetype_load_target = "Light"
config.freetype_render_target = "HorizontalLcd"

-- Color scheme
config.color_scheme = "nord"

-- Window
config.window_background_opacity = 1.0
config.macos_window_background_blur = 12
config.window_decorations = "RESIZE"
config.window_padding = {
	left = 16,
	right = 16,
	top = 14,
	bottom = 10,
}
config.initial_cols = 120
config.initial_rows = 34

-- Tab bar
config.use_fancy_tab_bar = true
config.hide_tab_bar_if_only_one_tab = true
config.show_new_tab_button_in_tab_bar = false
config.tab_bar_at_bottom = false
config.window_frame = {
	font = wezterm.font({ family = "Hack Nerd Font Mono", weight = "Regular" }),
	font_size = 16.0,
	active_titlebar_bg = "#1e1e2e",
	inactive_titlebar_bg = "#1e1e2e",
}

-- Flat VSCode-style tab colors (Catppuccin Mocha)
config.colors = {
	tab_bar = {
		background = "#1e1e2e",
		active_tab = {
			bg_color = "#1e1e2e",
			fg_color = "#cdd6f4",
		},
		inactive_tab = {
			bg_color = "#1e1e2e",
			fg_color = "#6c7086",
		},
		inactive_tab_hover = {
			bg_color = "#1e1e2e",
			fg_color = "#bac2de",
			italic = false,
		},
		new_tab = {
			bg_color = "#1e1e2e",
			fg_color = "#6c7086",
		},
		new_tab_hover = {
			bg_color = "#1e1e2e",
			fg_color = "#cdd6f4",
		},
	},
}

-- Simple flat tab titles
wezterm.on("format-tab-title", function(tab, tabs, panes, conf, hover, max_width)
	local title = tab.active_pane.title
	if #title > max_width - 4 then
		title = wezterm.truncate_right(title, max_width - 4) .. "…"
	end
	return " " .. title .. " "
end)

-- Cursor
config.default_cursor_style = "BlinkingBar"
config.cursor_blink_rate = 500
config.cursor_blink_ease_in = "Constant"
config.cursor_blink_ease_out = "Constant"

-- Scrollback / misc
config.scrollback_lines = 10000
config.audible_bell = "Disabled"
config.adjust_window_size_when_changing_font_size = false
config.max_fps = 120
config.front_end = "WebGpu"

-- Inactive pane dim
config.inactive_pane_hsb = {
	saturation = 0.9,
	brightness = 0.7,
}

return config
