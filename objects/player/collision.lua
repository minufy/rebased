local dists = {
    spike = TILE_SIZE*0.5,
}

return function (Player)
    function Player:init_collision()
    end

    function Player:update_collision(dt)
        self.world:dist(self, FILTERS.spike, dists.spike, self.col_spike)
        if self.y >= self.world.level_h then
            self:die()
        end
    end

    function Player:col_spike(other)
        self:die()
    end

    function Player:die()
        for _ = 1, 4 do
            self.world:add(Particle.new(self.x+self.w/2, self.y+self.h/2, math.random(-10, 10), math.random(-10, 10), math.random(6, 12)))
        end
        self.remove = true
        Camera:shake(3)
        -- Audio.play("die")
        self.world:after(15, function ()
            SM:set_fade(function ()
                self.world:reset()
            end)
        end)
    end
end
