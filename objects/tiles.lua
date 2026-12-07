Tiles = {}
Tiles.__index = Tiles
SetType(Tiles, "tiles")

function Tiles.new(data)
    local self = setmetatable({}, Tiles)
    self.tiles = data.data
    self.cells_x = data.gridCellsX
    self.cells_y = data.gridCellsY
    return self
end

function Tiles:around(x, y, w, h)
    local found = {}
    for dy = y-1, y+h+1 do
        for dx = x-1, x+w+1 do
            local i = dx+dy*self.cells_x+1
            if 1 <= i and i <= #self.tiles then
                if self.tiles[i] ~= -1 then
                    local ax = (i-1)%self.cells_x
                    local ay = math.floor((i-1)/self.cells_x)
                    table.insert(found, {x = ax*TILE_SIZE, y = ay*TILE_SIZE, w = TILE_SIZE, h = TILE_SIZE})
                end
            end
        end
    end
    return found
end

function Tiles:draw()
    for i, tile in ipairs(self.tiles) do
        if tile ~= -1 then
            local x = (i-1)%self.cells_x
            local y = math.floor((i-1)/self.cells_x)
            local tx = x*TILE_SIZE
            local ty = y*TILE_SIZE
            love.graphics.draw(Image[TILE_NAMES[tile+1]], tx, ty)
        end
    end
end

return Tiles
