-- This file will not be overwritten across dots-hyprland updates.
-- The file name is for the sake of organization and does not matter
-- See the corresponding files in ~/.config/hypr/hyprland for examples

-- Custom Keybindings Configuration

-- 1. Unbind core shortcuts
hl.unbind("SUPER + K")
hl.unbind("SUPER + D")
hl.unbind("SUPER + M")

-- 2. Dynamically bind Workspace Switching & Window Movement (1-10)
for i = 1, 10 do
	local key = i % 10
	hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(
	"SUPER + M",
	hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }),
	{ description = "Window: Maximize" }
)

hl.bind("SUPER + K", hl.dsp.layout("togglesplit"))

hl.bind("SUPER + D", hl.dsp.global("quickshell:mediaControlsToggle"))

hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("qs ipc -c zoomer call zoomMode enter"))

-- 6. Trackpad Gestures Configuration
hl.gesture({
	fingers = 3,
	direction = "down",
	mods = "ALT",
	action = "close",
})
