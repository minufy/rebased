Player = {}
Player.__index = Player

require("objects.player.movement")(Player)
require("objects.player.draw")(Player)
require("objects.player.collision")(Player)

function Player.new(data)
    local self = setmetatable({}, Player)

    self.x = data.x-data.originX
    self.y = data.y-data.originY
    self.w = Image.player_idle1:getWidth()
    self.h = Image.player_idle1:getHeight()

    self:init_collision()
    self:init_draw()
    self:init_movement()

    Timer(self)

    Spring(self, {
        draw_bounce = {
            damp = 0.35,
            freq = 0.05,
        },
    })

    self:update_cam()
    Camera:offset(Res.w/2, Res.h/2)
    Camera:snap_back()
    return self
end

function Player:update_cam()
    self.cam_x = math.round(self.x+self.w/2)
    self.cam_y = math.round(self.y+self.h/2)
    Camera:set(self.cam_x, self.cam_y)
end

function Player:update(dt)
    self:update_timers(dt)
    self:update_collision(dt)
    self:update_draw(dt)
    self:update_movement(dt)
    self:update_spring(dt)
    self:update_cam()
end

function Player:draw()
    self:draw_draw()
end

return Player
