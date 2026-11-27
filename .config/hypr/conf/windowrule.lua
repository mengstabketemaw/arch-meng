-- https://wiki.hypr.land/configuring/core/rules/

-- SwayNC blur
for _, ns in ipairs({ "swaync-control-center", "swaync-notification-window" }) do
    hl.layer_rule({ match = { namespace = ns }, blur = true, ignore_alpha = 0.5 })
end

-- Floating, centered dialogs/tools: { name, class regex, width, height, pinned? }
local floating = {
    { "pavucontrol",           ".*org.pulseaudio.pavucontrol.*",  700,  600, true  },
    { "waypaper",              ".*waypaper.*",                    900,  700, true  },
    { "newelle",               "io.github.qwersyk.Newelle",       1000, 700, true  },
    { "blueman-manager",       "blueman-manager",                 800,  600, false },
    { "nwg-look",              "nwg-look",                        700,  600, false },
    { "nwg-displays",          "nwg-displays",                    900,  600, false },
    { "missioncenter",         "io.missioncenter.MissionCenter",  900,  600, true  },
    { "gnome-calculator",      "org.gnome.Calculator",            700,  600, false },
    { "hyprland-share-picker", "hyprland-share-picker",           600,  400, true  },
    { "nm-connection-editor",  "nm-connection-editor",            800,  700, false },
    { "dotfiles-floating",     "dotfiles-floating",               1000, 700, false },
    { "dotfiles-sidepad",      "dotfiles-sidepad",                1000, 700, true  },
    { "scratch",               "scratch",                         1000, 700, false },
    { "kdeconnect",            ".*kdeconnect.*",                  900,  650, true  },
    { "pkg-manager",           "pkg-manager",                     1100, 700, false },
}
for _, r in ipairs(floating) do
    hl.window_rule({
        name   = r[1],
        match  = { class = "(" .. r[2] .. ")" },
        float  = true,
        center = true,
        pin    = r[5] or nil,
        size   = { r[3], r[4] },
    })
end

hl.window_rule({
    name  = "calendar",
    match = { class = "(calendar)" },
    float = true,
    pin   = true,
    move  = "21 76",
    size  = { 400, 400 },
})

hl.window_rule({
    name  = "sidebar",
    match = { class = "(sidebar)" },
    float = true,
    pin   = true,
    move  = "monitor_w-window_w-21 76",
    size  = { 400, 660 },
})

hl.window_rule({
    name   = "Picture-in-Picture",
    match  = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" },
    float  = true,
    pin    = true,
    center = true,
})

hl.window_rule({
    name  = "timlo",
    match = { class = "(timlo)" },
    float = true,
    size  = { 520, 720 },
    move  = "((monitor_w-520)/2) 50",
})

hl.window_rule({
    name  = "cava",
    match = { class = "^(cava)$" },
    float = true,
    pin   = true,
    size  = "120 monitor_h",
    move  = "monitor_w-120 0",
    border_size      = 0,
    rounding         = 0,
    no_focus         = true,
    no_follow_mouse  = true,
    no_initial_focus = true,
})

-- Dancing GIF beside the cava strip (bottom-right); see scripts/visualizer.sh
hl.window_rule({
    name  = "cava-dancer",
    match = { class = "^(cava-dancer)$" },
    float = true,
    pin   = true,
    size  = "170 300",
    move  = "monitor_w-290 monitor_h-300",
    border_size      = 0,
    rounding         = 0,
    no_shadow        = true,
    no_focus         = true,
    no_follow_mouse  = true,
    no_initial_focus = true,
})

-- Apps pinned to workspaces
hl.window_rule({ name = "bruno-on-workspace-3",           match = { class = "(bruno)" },          workspace = "3" })
hl.window_rule({ name = "dbeaver-on-workspace-10",        match = { class = "(DBeaver|java)" },   workspace = "10 silent" })
hl.window_rule({ name = "chromium-on-workspace-2",        match = { class = "(chromium)" },       workspace = "2", focus_on_activate = true })
hl.window_rule({ name = "jetbrains-idea-on-workspace-1",  match = { class = "(jetbrains-idea)" }, workspace = "1" })
hl.window_rule({
    name      = "fun-on-workspace-6",
    match     = { class = "(teams-for-linux|org.telegram.desktop|Spotify)" },
    workspace = "6 silent",
})
