cols = 10             -- number of columns
rows = 20             -- number of rows
timer = 0
blockSpeed = 0.5      --speed with which the blocks will fall

shapes = {
    { {1,1,1,1} },          -- I

    { {1,1}, {1,1} },       -- O

    { {0,1,0}, {1,1,1} },   -- T

    { {1,1,0}, {0,1,1} }    -- Z
}

colors = {
    red = {1,0,0},
    blue = {0,0,1},
    green = {0,1,0,1},
    pink = {1,0,1}
}

local grid = {}

-- initializes an empty board
function newGrid()
    for y = 1, rows do
        grid[y] = {}
        for x = 1, cols do
            grid[y][x] = 0
        end
    end
end

function love.load()
    Object = require "libraries/classic"
    require "tetromino"
    require "tetris"

    newGrid()

    currentPiece = newPiece()
    nextPiece = newPiece()

end

function love.update(dt)
end

function love.draw()
    local blockSize = 27        -- size of blocks
    local gap = blockSize - 1     -- gap between each block

    love.graphics.setColor(0.2, 0.2, 0.2)
    for y = 1, rows do
        for x = 1, cols do
            love.graphics.rectangle("line", (x-1) * blockSize, (y-1) * blockSize , gap, gap)
        end
    end
end