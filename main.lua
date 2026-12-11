local cols = 10  -- number of columns
local rows = 20  -- number of rows
local timer = 0
local blockSpeed = 0.5    --speed with which the blocks will fall
local currentPiece, nextPiece
local score = 0

local shapes = {
    { {1,1,1,1} },

    { {1,1}, {1,1} },

    { {0,1,0}, {1,1,1} },

    { {1,1,0}, {0,1,1} }
}

local grid = {}

-- initializes an empty board
for y = 1, rows do
    grid[y] = {}
    for x = 1, cols do
        grid[y][x] = 0
    end
end


function love.load()

end

function love.update(dt)
end

function love.draw()
    local blockSize = 25         -- size of blocks
    local gap = blockSize - 1     -- gap between each block

    for y = 1, gridY do
        for x = 1, gridX do
            love.graphics.rectangle("fill", (x-1) * blockSize, (y-1) * blockSize , gap, gap)
        end
    end
end