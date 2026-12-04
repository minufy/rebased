SM = {}

FADE_TIME = 20
local keyframe = Keyframe.new(SM)

local function create_fade(fade)
    keyframe:clear()

    keyframe:add({time = 0, values = {fade_x = -Res.w}, cb = function ()
        Audio.play("fade")
    end})

    keyframe:add({time = FADE_TIME, values = {fade_x = 0}, ease = Ease.out, cb = function ()
        fade()
        Audio.play("fade")
    end})

    keyframe:add({time = FADE_TIME*2, values = {fade_x = Res.w}, ease = Ease.out})
end

function SM:init()
    self.fade_x = -Res.w
end

function SM:load(name, ...)
    self.current = require("scenes."..name)
    self.current:init(...)
end

function SM:update(dt)
    self.current:update(dt)

    keyframe:update(dt)
end

function SM:draw()
    self.current:draw()

    love.graphics.setColor(0, 0, 0)
    love.graphics.rectangle("fill", self.fade_x, 0, Res.w, Res.h)
    Color.reset()
end

function SM:set_fade(func)
    create_fade(func)
    keyframe:play()
end
