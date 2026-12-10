--# Windows & Borders #--

hl.config({

  general = {
    border_size = 2,
    gaps_in = 4,
    gaps_out = 4,
    float_gaps = 2,
    gaps_workspaces = 0, -- ???
    allow_tearing = false,
    extend_border_on_gap = 15,
    hover_icon_on_border = true,
    layout = "dwindle",
    modal_parent_blocking = true,
    no_focus_fallback = true,
    resize_corner = 0, -- ???
    resize_on_border = true,

    col = {
      active_border = "#FFFFFF",
      inactive_border = "#000000",
      nogroup_border = "#A8A8A8",
      nogroup_border_active = "#545454"
    },

    snap = {
      enabled = true,
      border_overlap = false, -- ???
      respect_gaps = true,
      monitor_gaps = 15,
      window_gaps = 15,
    },
  },

  decoration = {
    active_opacity = 1.0,
    border_part_of_window = false,
    dim_around = 0.5,
    dim_inactive = true,
    dim_modal = true,
    dim_special = 0.2,
    dim_strength = 0.5,
    fullscreen_opacity = 1.0,
    inactive_opacity = 1.0,
    rounding = { 15, 15, 15, 15 },
    rounding_power = 4.0,
    -- screen_shader = --

    blur = {
      enabled = true,
      brightness = 1,
      contrast = 1,
      ignore_opacity = true,
      input_methods = false, -- ???
      input_methods_ignorealpha = 0.2, -- ???
      new_optimizations = true,
      noise = 0.2,
      passes = 1, -- ???
      popups = true,
      popups_ignorealpha = 0.2, -- ???
      proportional = false, -- ???
      size = 8, -- ???
      special = false -- ???
      variant = "acrylic", -- To be played with
      vibrancy = 0.2,
      vibrancy_darkness = 0.0,
      xray = true,

      acrylic = { -- To be played with
        aberration = 0.025,
	bulb = 48.0,
	clarity = 0.82,
	refraction = 24.0,
	tint = "0x14EEF5FF",
      },

      shadow = { -- To be played with
        enabled = true,
	color = "0xee1a1a1a",
	color_inactive = "0xee1a1a1a",
	offset = { 0, 0 },
	range = 4,
	render_power = 3,
	scale = 1.0,
	sharp = false,
      },

      glow = {
        enabled = true,
	color = "0xee1a1a1a",
	color_inactive = "0xee1a1a1a",
	range = 10,
	render_power = 3,
      },

      wobble = {
        enabled = true,
      },
    },
  },
  
  animations = { -- https://wiki.hypr.land/configuring/core/animations/ --
    enabled = true,
    speed = 10,
  },
})

--# Inputs # --

hl.config ({
  input = {
    accel_profile = "flat",
    force_no_accel = true, -- Disabled if mouse desync
    float_switch_override_focus = 2, -- Window focus under mouse
    focus_on_close= 2, -- Control window focus when a window is closed
    follow_mouse = 2,
    kb_layout = "fr",
    kb_variant = "azerty",
    numlock_by_default = true,
    off_window_axis_events = 1,
    repeat_delay = 200,
    repeat_rate = 25,
    scroll_method = "2fg",
    sensitivity = 0.0,
    special_fallthrough = false, -- To be played with

    touchpad = {
      disable_while_typing = true,
      drag_lock = 1,
      tap_and_drag = true,
    },
  },
})

--# Groups Behaviour #--

hl.config ({
  group = {
    auto_group = true,
    drag_into_group = 1,
    focus_removed_window = true,
    insert_after_current = true, -- ???
    merge_floated_into_tiled_on_groupbar = true,
    merge_groups_on_drag = true,

    col = {
      border_active = "#FFFFFF",
      border_inactive = "#000000",
      border_locked_active = "#A8A8A8",
      border_locked_inactive = "#545454",
    },

    groupbar = {
      enabled = true,
      blur = true,
      font_family = "CaskaydiaMono Nerd Font",
      font_size = 8,
      font_weight_active = "normal",
      font_weight_inactive = "normal",
      gaps_in = 2,
      gaps_out = 2,
      gradients = true,
      height = 14,
      rounding = 1,
      rounding_power = 4.0,

      col = {
        active = "#FFFFFF",
	inactive = "#000000",
	locked_active = "#A8A8A8",
	locked_inactive = "#545454",
      },
    },
  },
})

--# Cursor #--

hl.config ({
  cursor = {
    enable_hyprcursor = true,
  },
})

--# Ecosystem #-- 

hl.config ({
  ecosystem = {
    enforce_permissions = true,
    no_donation_nag = true,
  },
})

--# Misc #--

hl.config ({
  misc = {
    animate_manual_resize = true, -- ???
    font_family = "CaskaydiaMono Nerd Font",
    session_lock_xray = true,
    session_lock_blur = true,
    drag_center_window = false,
  },
})

--# Autostart #--

hl.on("hyprland.start", function ()
  hl.exec_cmd("openrgb & waybar & swaync")
  hl.exec_cmd("systetmctl --user start hyprpolkitagent")
end)

--# Binds #--

local mainMod = "SUPER"
local terminal = "kitty"
local menu = "wofi"
local fileManager = "dolphin"
local browser = "librewolf"

hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("terminal"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("browser"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("menu"))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("fileManager"))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("hyprshutdown"))

--# Environment Variables #--

hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
