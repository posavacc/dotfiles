hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

-- no gaps when only 1 window
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
--
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
--
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- hl.window_rule({
--     name = "no border when only",
--     match = { workspace = "w[t1]" },
--     border_size = 0,
-- })

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

hl.window_rule({
    name = "maximize-apps",
    match = { class = "^(Godot|heroic|vesktop|firefox|Spotify|gimp|blender)$" },
    scrolling_width = 1.0,
})

hl.window_rule({
    name = "sober",
    match = { class = "^org.vinegarhq.Sober$" },
    fullscreen = true,
})

hl.window_rule({
    name = "maximize-nuvio",
    match = { class = "^com-nuvio-app-MainKt$", title = "^Nuvio$" },
    scrolling_width = 1.0,
})

hl.window_rule({
    name = "maximize-steam",
    match = { class = "^steam$", title = "^Steam$" },
    scrolling_width = 1.0,
})

-- Steam: lista de amigos
hl.window_rule({
    name = "steam-friends",
    match = { class = "steam", title = "Friends List" },
    float = true,
    size = { "monitor_w * 0.2", "monitor_h * 0.7" },
})

hl.window_rule({
    name = "macroquad floating",
    match = {
        class = "^miniquad-application$"
    },

    float = true,

    move = { "monitor_w * 0.5 - window_w * 0.5", "monitor_h * 0.5 - window_h * 0.5" }
})
