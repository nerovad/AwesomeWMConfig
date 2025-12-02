-- ~/.config/awesome/theme.lua
-- Elegant purple + black theme (non-neon, minimal, studio-style)

local gears = require("gears")
local theme_assets = require("beautiful.theme_assets")
local xresources = require("beautiful.xresources")
local dpi = xresources.apply_dpi

local theme = {}

-- ===========================
--  FONT
-- ===========================
theme.font = "JetBrains Mono 11"

-- ===========================
--  COLOR PALETTE
-- ===========================
-- Deep blacks / muted purples
theme.bg_normal = "#07070A" -- almost pure black w/ warmth
theme.bg_focus = "#111018" -- focused dark purple
theme.bg_minimize = "#0A0A0F"
theme.bg_urgent = "#2E0F18"

theme.fg_normal = "#CFC8E9" -- soft lilac-gray
theme.fg_focus = "#FFFFFF"
theme.fg_urgent = "#FFFFFF"
theme.fg_minimize = "#9287A8"

-- Soft purples (non-neon)
local accent_purple = "#8A6BB8" -- main accent, muted
local accent_purple_dim = "#5B4A73" -- deeper accent
local accent_purple_soft = "#7F6CA3" -- lighter soft hover

-- ===========================
--  BORDERS / GAPS
-- ===========================
theme.border_width = 0 -- NO window borders
theme.border_normal = "#000000"
theme.border_focus = "#000000"

theme.useless_gap = 0
theme.gap_single_client = false

-- ===========================
--  WIBAR
-- ===========================
theme.wibar_height = 28
theme.wibar_bg = "#07070Aee" -- subtle transparency
theme.wibar_fg = theme.fg_normal

-- ===========================
--  TAGLIST (subtle tiles, soft purple)
-- ===========================
-- Active tag: soft purple tile (very readable but not loud)
theme.taglist_bg_focus = accent_purple
theme.taglist_fg_focus = "#FFFFFF"

-- Occupied (has windows)
theme.taglist_bg_occupied = "#111018"
theme.taglist_fg_occupied = "#DAD3F2"

-- Empty
theme.taglist_bg_empty = "#07070A"
theme.taglist_fg_empty = "#5A5373"

-- Urgent
theme.taglist_bg_urgent = "#A84C73"
theme.taglist_fg_urgent = "#FFFFFF"

-- Shape: slightly rounded rectangles (clean + modern)
theme.taglist_shape = function(cr, w, h)
	gears.shape.rounded_rect(cr, w, h, 3)
end

theme.taglist_shape_border_width = 0
theme.taglist_shape_border_color = accent_purple_dim

-- ===========================
--  TASKLIST (clean, subdued)
-- ===========================
theme.tasklist_disable_icon = false
theme.tasklist_plain_task_name = true
theme.tasklist_align = "center"
theme.tasklist_bg_focus = "#111018"
theme.tasklist_fg_focus = "#FFFFFF"
theme.tasklist_bg_normal = "#07070A"
theme.tasklist_fg_normal = "#CFC8E9"

-- ===========================
--  MENU
-- ===========================
theme.menu_height = 22
theme.menu_width = 140
theme.menu_bg_normal = theme.bg_normal
theme.menu_bg_focus = theme.bg_focus
theme.menu_fg_normal = theme.fg_normal
theme.menu_fg_focus = theme.fg_focus
theme.menu_border_width = 1
theme.menu_border_color = accent_purple_dim

-- ===========================
--  TITLEBARS
-- ===========================
theme.titlebar_bg_normal = theme.bg_normal
theme.titlebar_bg_focus = theme.bg_focus

-- Wallpaper path (this is where it goes)
theme.wallpaper = os.getenv("HOME") .. "/Downloads/Moonlight.jpg"

-- Awesome icon for launcher
theme.awesome_icon = theme_assets.awesome_icon(dpi(24), theme.bg_focus, theme.fg_focus)

return theme
