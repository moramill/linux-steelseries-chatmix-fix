rule = {
    matches = {
        {
            { "node.name", "matches", "alsa_output.usb-SteelSeries_*.analog-game" },
        },
        {
            { "node.name", "matches", "alsa_output.usb-SteelSeries_*.analog-chat" },
        },
        {
            { "node.name", "matches", "alsa_output.usb-SteelSeries_*.iec958-game" },
        },
        {
            { "node.name", "matches", "alsa_output.usb-SteelSeries_*.iec958-chat" },
        },
    },
    apply_properties = {
        ["session.suspend-timeout-seconds"] = 0,
    },
}

table.insert(alsa_monitor.rules, rule)
