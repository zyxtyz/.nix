{
  config,
  pkgs,
  lib,
  settings,
  ...
}:

{
  home-manager.users.${settings.userName} = {
    wayland.windowManager.hyprland = {
      enable = true;
      configType = "lua";

      extraConfig = ''
                local mod = "SUPER"
                local browser = "${settings.browser}"
                local term = "${settings.terminal}"
                local filemanager = 'kitty zsh -c "xplr"'
                local menu = "rofi -show drun"
                hl.monitor({
                  output = "${settings.monitor.name}",
                  mode = "${settings.monitor.resolution}@${settings.monitor.hz}",
                  position = "0x0",
                  scale = ${toString settings.monitor.scale},
                })

                hl.on("hyprland.start", function()
                  hl.exec_cmd("wpaperd")
                  hl.exec_cmd("mpd")
                end)

                hl.config({
                  general = {
                    gaps_in = 6,
                    gaps_out = 20,
                    border_size = 0,
                  },
                  decoration = {
                    rounding = 5,
                    active_opacity = 1.0,
                    inactive_opacity = 1.0,
                    fullscreen_opacity = 1.0,
                    -- blur = {
                    --   xray = false,
                    --   passes = 4,
                    --   size = 1,
                    -- },
                  },
                  misc = {
                    disable_hyprland_logo = true,
                  },
                })

                -- App & utility binds
                hl.bind(mod .. " + Return", hl.dsp.exec_cmd(term))
                hl.bind(mod .. " + R", hl.dsp.exec_cmd(menu)) 
                hl.bind(mod .. " + B", hl.dsp.exec_cmd(browser))
                hl.bind(mod .. " + K", hl.dsp.window.close())
        	hl.bind(mod .. " + SHIFT + K", hl.dsp.window.kill())
                hl.bind(mod .. " + F", hl.dsp.window.fullscreen())
                hl.bind(mod .. " + D", hl.dsp.exec_cmd("vesktop"))
                hl.bind("CONTROL + SHIFT + M", hl.dsp.exec_cmd("spotify"))
                hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -z s --clipboard-only -m region"))
                hl.bind(mod .. " + N", hl.dsp.exec_cmd(filemanager))
                hl.bind(mod .. " + Delete", hl.dsp.exit())
                hl.bind(mod .. " + Tab", hl.dsp.exec_cmd("swaync-client -t"))
                hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))

                -- Focus movement
                hl.bind(mod .. " + Left", hl.dsp.focus({ direction = "left" }))
                hl.bind(mod .. " + Right", hl.dsp.focus({ direction = "right" }))
                hl.bind(mod .. " + Up", hl.dsp.focus({ direction = "up" }))
                hl.bind(mod .. " + Down", hl.dsp.focus({ direction = "down" }))

                -- Workspaces 1-10
                for i = 1, 9 do
                  local ws = tostring(i)
                  hl.bind(mod .. " + " .. ws, hl.dsp.focus({ workspace = i }))
                  hl.bind(mod .. " + SHIFT + " .. ws, hl.dsp.window.move({ workspace = i }))
                end
                hl.bind(mod .. " + 0", hl.dsp.focus({ workspace = 10 }))
                hl.bind(mod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

                -- Media volume keys (repeating)
                hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true })
                hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true })

                -- Mouse move / resize binds
                hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
                hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
      '';
    };
  };
}
