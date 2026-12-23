-- Optional: in ~/.config/caelestia/hypr-user.lua einfügen

-- Super + Lautstärke lauter/leiser: nur das E-Piano
local piano = os.getenv("HOME") .. "/.local/bin/piano"
hl.bind("SUPER + XF86AudioRaiseVolume", hl.dsp.exec_cmd(piano .. " volume +5 --notify"), { locked = true, repeating = true })
hl.bind("SUPER + XF86AudioLowerVolume", hl.dsp.exec_cmd(piano .. " volume -5 --notify"), { locked = true, repeating = true })

-- Piano-Fenster: schwebend in fester Größe
hl.window_rule({ match = { class = "^(local\\.piano\\.Window)$" }, float = true, size = "460 620", center = true, opacity = "0.97 override 0.97 override" })
