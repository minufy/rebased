local o = {}
o.__index = o
Decal = o

function o.new(data)
    local self = setmetatable({}, o)
    self.texture = data.texture:sub(1, #data.texture-4)
    self.x = data.x
    self.y = data.y
    self.r = data.rotation
    self.w = Image[self.texture]:getWidth()
    self.h = Image[self.texture]:getHeight()
    self.cam_x = self.x-self.w/2
    self.cam_y = self.y-self.h/2
    return self
end

function o:draw()
    love.graphics.draw(Image[self.texture], self.x, self.y, self.r, 1, 1, self.w/2, self.h/2)
end

return o
