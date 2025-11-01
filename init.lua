-- Global state
local red_sky_enabled = false

-- Define privilege
minetest.register_privilege("hmod", {
    description = "Allows control of the red sky effect",
    give_to_singleplayer = false,
})

-- Function to apply red sky
local function apply_red_sky(player)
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
        color = "#ff4040c0",  -- semi-transparent red
        ambient = "#ff1010",
        height = 200,
        thickness = 32,
        speed = {x = 2, z = -2},
    })
end

-- Function to restore normal sky
local function reset_sky(player)
    player:set_sky({type = "regular"})
    player:set_clouds({color = "#ffffff"})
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
                apply_red_sky(player)
            else
                reset_sky(player)
            end
        end

        return true, "Red sky has been " .. (red_sky_enabled and "enabled" or "disabled") .. "."
    end,
})

-- Apply correct sky when players join
minetest.register_on_joinplayer(function(player)
    if red_sky_enabled then
        apply_red_sky(player)
    else
        reset_sky(player)
    end
end)
