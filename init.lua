minetest.register_on_joinplayer(function(player)
    player:set_sky({
        type = "skybox",
        textures = {
            "redsky_up.png",
            "redsky_down.png",
            "redsky_east.png",
            "redsky_west.png",
            "redsky_north.png",
            "redsky_south.png",
        },
        clouds = true,
    })

    player:set_clouds({
        density = 0.6,
        color = "#ff4040c0",  -- semi-transparent red
        ambient = "#ff0000",  -- light tint
        height = 200,
        thickness = 32,
        speed = {x = 2, z = -2},
    })
end)
