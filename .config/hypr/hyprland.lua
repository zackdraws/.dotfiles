------------------
---- PROGRAMS ----
------------------
local mainMod = "SUPER"

-----------------
---- AUTOSTART --
-----------------
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("awww img /home/ok/ref/Layout/Mountain_References/Layout-_Mountain_-Cloud_Reference.jpg")
    hl.exec_cmd("wl-paste --type text --watch ~/.local/bin/jd-clip")
    -- hl.exec_cmd("nm-applet &")
    -- hl.exec_cmd("firefox")
end)

---------------------------------
---- ENVIRONMENT VARIABLES ------
---------------------------------
hl.env("XCURSOR_SIZE", "12")
hl.env("HYPRCURSOR_SIZE", "12")
hl.env("XDG_SESSION_DESKTOP", "hyprland")
hl.env("GDK_SCALE", "1")
hl.env("GDK_DPI_SCALE", "1")

------------------
---- MONITOR -----
------------------
hl.monitor({
    output = "eDP-1", -- Or "" to apply to any monitor
    mode = "preferred",
    position = "auto",
    scale = 1,
})

--------------------------------
---- SCROLLING GRID LAYOUT -----
--------------------------------
local COLUMNS = 4
-- local HEIGHTS = { 0.2, 0.6, .5 }  -- tile heights as a fraction of the screen
local ROW_HEIGHT = 0.6             -- tile height as a fraction of the screen, when there are 2+ rows
local STEP = 200                   -- pixels per scroll
local offset = 0

hl.layout.register("masonry", {
    recalculate = function(ctx)
        local n = #ctx.targets
        if n == 0 then return end

        local cols = math.min(COLUMNS, n)
        local area = ctx.area
        local rows = math.ceil(n / cols)
        local width = area.w / cols
        local height = rows == 1 and area.h or area.h * ROW_HEIGHT
        local used, boxes = {}, {}

        for i = 1, n do
            local c = (i - 1) % cols + 1
            local y = used[c] or 0
            boxes[i] = { x = area.x + (c - 1) * width, y = y, w = width, h = height }
            used[c] = y + height
        end

        local tallest = 0
        for c = 1, cols do tallest = math.max(tallest, used[c]) end
        offset = math.max(0, math.min(offset, tallest - area.h))

        for i, target in ipairs(ctx.targets) do
            local box = boxes[i]
            box.y = area.y + box.y - offset
            target:place(box)
        end
    end,

    layout_msg = function(ctx, msg)
        if msg == "down" then
            offset = offset + STEP
        elseif msg == "up" then
            offset = offset - STEP
        else
            return false
        end
        return true
    end,
})

-------------------
---- LOOK & FEEL --
-------------------
hl.config({
    general = {
        gaps_in  = 5,   -- 3 or more windows
        gaps_out = 5,
        border_size = 2,

        col = {
            active_border   = "rgba(ffffff44)",
            inactive_border = "rgba(00000033)",
        },

        resize_on_border = false,
        allow_tearing = false,
        layout = "lua:masonry",
    },

    decoration = {
        rounding = 12,
        rounding_power = 2,

        active_opacity = 1.0,
        inactive_opacity = 0.97,

        shadow = {
            enabled = true,
            range = 0,
            render_power = 4,
            color = "rgba(00000066)",
        },

        blur = {
            enabled = true,
            size = 2,
            passes = 3,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
    },

    input = {
        kb_layout = "us",
        follow_mouse = 1,
        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },
    },
})

-- Bigger margins with one or two windows
 hl.workspace_rule({ workspace = "w[tv1]", gaps_out = { top = 40, bottom = 50, left = 200, right = 200 } })
-- hl.workspace_rule({ workspace = "w[tv2]", gaps_out = { top = 120, bottom = 20, left = 150, right = 150 } })

----------------------
---- ANIMATIONS ------
----------------------
--                NAME,            { type, points }
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}   } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}   } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}      } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}   } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}    } })

hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true, speed = 7,    bezier = "quick" })

----------------------------
---- GESTURES / DEVICES ----
----------------------------
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})

-----------------------
---- KEYBINDINGS ------
-----------------------
hl.bind("SUPER + Q", hl.dsp.exec_cmd("google-chrome-stable"))
hl.bind("SUPER + W", hl.dsp.window.close())
hl.bind("SUPER + E", hl.dsp.exec_cmd("rofi -show window"))
hl.bind("SUPER + R", hl.dsp.exec_cmd("rofi -show run"))
-- T puts out text already
-- Y also just puts out random text 
-- and u
-- same as I O 
hl.bind("SUPER + P", hl.dsp.exec_cmd("blender"))
hl.bind("SUPER + A", hl.dsp.exec_cmd("rofi -show filebrowser"))
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

hl.bind("SUPER + G", hl.dsp.exec_cmd("corner-float"))
-- H 
hl.bind("SUPER + J", hl.dsp.exec_cmd("record.sh"))
-- k 
hl.bind("SUPER + L", hl.dsp.exec_cmd("kitty"))
-- z
-- x
-- c
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))
-- b ;9u
-- n ;9u
hl.bind("SUPER + M", hl.dsp.exec_cmd("wtype -k Return"))
hl.bind("CTRL + ALT + M", hl.dsp.exec_cmd("wtype -k Return"))
hl.bind("SUPER + space", hl.dsp.exec_cmd("rofi -show drun"))

-- Scroll the grid
hl.bind("SUPER + period", hl.dsp.layout("down"))
hl.bind("SUPER + comma",  hl.dsp.layout("up"))

-- Resize active window
hl.bind("SUPER + CTRL + left",  hl.dsp.window.resize({ x = -40, y = 0,  relative = true }))
hl.bind("SUPER + CTRL + right", hl.dsp.window.resize({ x = 20,  y = 0,  relative = true }))
hl.bind("SUPER + CTRL + up",    hl.dsp.window.resize({ x = 0,   y = -20, relative = true }))
hl.bind("SUPER + CTRL + down",  hl.dsp.window.resize({ x = 0,   y = 20, relative = true }))

-- Move focus with SUPER + arrow keys
hl.bind("SUPER + left",  hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + up",    hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with SUPER + [0-9]
-- Move active window to a workspace with SUPER + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with SUPER + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with SUPER + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness (bindel: locked + repeating)
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Media keys (requires playerctl; bindl: locked)
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-----------------------------------
---- WINDOWS AND WORKSPACES -------
-----------------------------------
-- Ignore maximize requests from apps:
-- hl.window_rule({ name = "suppress-maximize-events", match = { class = ".*" }, suppress_event = "maximize" })
hl.window_rule({
    name = "big-chrome-blender",
    match = { class = "^(google-chrome|[Bb]lender)$" },
    scrolling_width = 0.9,
    tile = true,
    size = { "(monitor_w*0.9)", "(monitor_h*0.9)" },
    center = true,
})
