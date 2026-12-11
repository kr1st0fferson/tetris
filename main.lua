local cols = 10             -- number of columns
local rows = 20             -- number of rows
local timer = 0
local blockSpeed = 0.5      --speed with which the blocks will fall
local currentPiece, nextPiece
local score = 0

local shapes = {
    { {1,1,1,1} },          -- I

    { {1,1}, {1,1} },       -- O

    { {0,1,0}, {1,1,1} },   -- T

    { {1,1,0}, {0,1,1} }    -- Z
}

local colors = {
    i = {1,0,0},        -- red
    o = {0,0,1},        -- blue
    t = {0,1,0,1},      -- green
    z = {1,0,0}         -- red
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

-- creates a new piece 
function newPiece()
    local pieceShape = shapes[math.random(#shapes)] -- # is a length operator which works for both strings and arrays
    return { pieceShape, x = math.floor (cols/2) -1, y = 0 } -- math.floor ensures that col/2 returns an integer instead of decimal 
end



function love.load()
    Object = require "classic"
    require "tetromino"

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