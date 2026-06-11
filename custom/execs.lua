-- This file will not be overwritten across dots-hyprland updates.
-- The file name is for the sake of organization and does not matter
-- See the corresponding files in ~/.config/hypr/hyprland for examples

-- Custom Autostart Applications

hl.on("hyprland.start", function()
	-- Spin up your custom quickshell zoom layout widget
	hl.exec_cmd("qs -c zoomer &")
end)
