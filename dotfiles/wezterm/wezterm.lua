local wezterm = require("wezterm")
local smart_splits = wezterm.plugin.require("https://github.com/smart-splits-nvim/backend-wezterm")
local config = wezterm.config_builder()

config.font = wezterm.font("UbuntuMono Nerd Font Mono")
config.font_size = 14.0
config.color_scheme = "Kanagawa Dragon (Gogh)"
config.harfbuzz_features = { "calt=0", "clig=0", "liga=0" }
config.freetype_load_flags = "NO_HINTING"
config.cell_width = 0.90
config.window_padding = {
	left = 0,
	right = 0,
	top = "0.5cell",
	bottom = "0cell",
}

config.disable_default_key_bindings = true
config.leader = { key = "a", mods = "CTRL", timeout_milliseconds = 1500 }
config.enable_kitty_keyboard = true

config.keys = {
	{ key = "=", mods = "CTRL", action = wezterm.action.IncreaseFontSize },
	{ key = "-", mods = "CTRL", action = wezterm.action.DecreaseFontSize },
	{ key = "0", mods = "CTRL", action = wezterm.action.ResetFontSize },
	{ key = "-", mods = "LEADER", action = wezterm.action({ SplitVertical = { domain = "CurrentPaneDomain" } }) },
	{ key = "=", mods = "LEADER", action = wezterm.action({ SplitHorizontal = { domain = "CurrentPaneDomain" } }) },
	{ key = "c", mods = "LEADER", action = wezterm.action({ SpawnTab = "CurrentPaneDomain" }) },
	{ key = "z", mods = "LEADER", action = wezterm.action.TogglePaneZoomState },
	-- { key = "x", mods = "LEADER", action = wezterm.action({ CloseCurrentTab = { confirm = true } }) },
	{ key = ".", mods = "ALT", action = wezterm.action.ActivateTabRelative(1) },
	{ key = ",", mods = "ALT", action = wezterm.action.ActivateTabRelative(-1) },
	{ key = "Insert", mods = "SHIFT", action = wezterm.action.PasteFrom("Clipboard") },
	{ key = "s", mods = "LEADER", action = wezterm.action.ShowLauncherArgs({ flags = "FUZZY|WORKSPACES" }) },
}

smart_splits.apply_to_config(config, {
	direction_keys = { "h", "j", "k", "l" },

	modifiers = {
		move = "CTRL",
		resize = "META",
	},

	at_edge = "stop",
	block_nav_on_zoom = false,
	log_level = "info",
})

config.inactive_pane_hsb = {
	saturation = 0.9,
	brightness = 0.5,
}

config.use_fancy_tab_bar = false

config.colors = {
	tab_bar = {
		background = "#0d0c0c",
		active_tab = {
			bg_color = "#b6927b",
			fg_color = "#181616",
		},
		inactive_tab = {
			bg_color = "#7a8382",
			fg_color = "#181616",
		},
		inactive_tab_hover = {
			bg_color = "#e6c384",
			fg_color = "#181616",
		},
		new_tab = {
			bg_color = "#a6a69c",
			fg_color = "#181616",
		},
		new_tab_hover = {
			bg_color = "#e6c384",
			fg_color = "#181616",
		},
	},
}

wezterm.on("format-tab-title", function(tab)
	return {
		{ Text = " <Tab-" .. tab.tab_index + 1 .. "> " },
	}
end)

wezterm.on("update-status", function(window, pane)
	local tab = pane:tab()
	local is_zoomed = false

	if tab ~= nil then
		for _, info in ipairs(tab:panes_with_info()) do
			if info.is_zoomed then
				is_zoomed = true
				break
			end
		end
	end

	if is_zoomed then
		window:set_right_status(wezterm.format({
			{ Foreground = { Color = "Orange" } },
			{ Attribute = { Intensity = "Bold" } },
			{ Text = " <ZOOMED> " },
		}))
	else
		window:set_right_status("")
	end
end)

return config
