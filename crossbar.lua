function switch_crossbar(mode)

    local profile = WEAPON_PROFILES[mode]
    if not profile then return end

    local config = WS_CONFIG[profile.type]
    if not config then return end

    local layout = config[profile.crossbar]
    if not layout then return end

    local order = layout.order or {6, 7, 8, 5}

    for _, slot in ipairs(order) do
        local ws = layout[slot]

        if ws and ws ~= "" then
            send_command(
                'input //xivcrossbar set job-default 2 ' ..
                slot .. ' ws "' .. ws .. '" t "' .. ws .. '"'
            )
        else
            send_command(
                'input //xivcrossbar delete job-default 2 ' .. slot
            )
        end
    end
end