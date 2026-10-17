-- This file will not be overwritten across dots-hyprland updates.
-- The file name is for the sake of organization and does not matter
-- See the corresponding files in ~/.config/hypr/hyprland for examples

-- Custom General Configuration

-- 1. Scale variables (Standard Lua variables)
local scale = 1.2

-- 2. Monitor Setup
-- Syntax: hl.monitor(name, resolution, position, scale, options...)
-- Custom General Configuration

-- 1. Scale variable

hl.monitor({
  output = "",
  mode = "preferred",
  position = "auto",
  scale = scale,
})

-- 2. Monitor Setup (Passed as a single Lua table)
hl.monitor({
  output = "HDMI-A-1",
  mode = "1920x1080",
  position = "0x0",
  scale = scale,
  mirror = "eDP-1",
})

-- hl.workspace_rule({
--   workspace = "1",
--   monitor = "HDMI-A-1",
--   default = true,
-- })

-- 3. Environment Variables (if you need to uncomment them later)
-- hl.env("GDK_SCALE", "1")
-- hl.env("GDK_DPI_SCALE", tostring(scale))

-- 4. XWayland configuration block
--[[
hl.xwayland({
    force_zero_scaling = true
})
--]]
