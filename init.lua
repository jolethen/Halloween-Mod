-- red_sky/init.lua
local red_sky_enabled = false

-- Define privilege
minetest.register_privilege("hmod", {
    description = "Allows control of the red sky effect",
    give_to_singleplayer = false,
})

-- Neutral/default sky values to restore when disabling
local DEFAULT_SKY = {
    type = "regular",
    base_color = "#87ceeb", -- light blue base (neutral)
    sky_color = {
        day_sky = "#87ceeb",
        day_horizon = "#bde7ff",
        dawn_sky = "#ffb07c",
        dawn_horizon = "#ffd1a6",
        night_sky = "#000022",
        night_horizon = "#000011",
        indoors = "#000000",
    },
    clouds = true,
}

local function apply_red_sky_to(player)
    player:set_sky({
        type = "regular",
        base_color = "#ff3030",
        sky_color = {
            day_sky = "#ff3030",
            day_horizon = "#ff6060",
            dawn_sky = "#ff4040",
            dawn_horizon = "#ff7070",
            night_sky = "#330000",
            night_horizon = "#550000",
            indoors = "#2a0000",
        },
        clouds = true,
    })
    player:set_clouds({
        density = 0.5,
        color = "#ff4040c0",
        ambient = "#ff1010",
        height = 200,
        thickness = 32,
        speed = {x = 2, z = -2},
    })
end

local function restore_default_sky_for(player)
    -- Explicitly set the neutral sky colors to force client update
    player:set_sky({
        type = DEFAULT_SKY.type,
        base_color = DEFAULT_SKY.base_color,
        sky_color = DEFAULT_SKY.sky_color,
        clouds = DEFAULT_SKY.clouds,
    })
    -- Reset clouds to neutral defaults (white, non-glowing)
    player:set_clouds({
        density = 0.5,
        color = "#ffffff",
        ambient = "#ffffff",
        height = 200,
        thickness = 32,
        speed = {x = 0, z = 0},
    })
end

-- Command to toggle sky
minetest.register_chatcommand("redsky", {
    params = "<on|off>",
    description = "Toggle red sky overlay (requires hmod privilege)",
    privs = {hmod = true},
    func = function(name, param)
        if param == "on" then
            red_sky_enabled = true
        elseif param == "off" then
            red_sky_enabled = false
        else
            return false, "Usage: /redsky <on|off>"
        end

        for _, player in ipairs(minetest.get_connected_players()) do
            if red_sky_enabled then
                apply_red_sky_to(player)
            else
                restore_default_sky_for(player)
            end
        end

        return true, "Red sky has been " .. (red_sky_enabled and "enabled" or "disabled") .. "."
    end,
})

-- Ensure newly-joining players get the current state
minetest.register_on_joinplayer(function(player)
    if red_sky_enabled then
        apply_red_sky_to(player)
    else
        restore_default_sky_for(player)
    end
end)
