function love.load()
    gridX = 10  -- number of columns
    gridY = 20  -- number of rows

    grid = {}

    -- initializes an empty board
    for y = 1, gridY do
        grid[y] = {}
        for x = 1, gridX do
            grid[y][x] = 0
        end
    end

    colors = {
        a = {0, 1, 1, 1},
        e = {1, 1, 0, 1},
        i = {0, 1, 0 , 1},
        o = {1, 1, 0, 1},
        u = {1, 0, 0, 1}
    }

    shapes = {
        a = {
            {1,1},
            {1,1}
        },
        e = {
            {0,0,0,0},
            {1,1,1,1},
            {0,0,0,0},
            {0,0,0,0},
        },
        i = {
            {0,1,0,0},
            {0,1,0,0},
            {0,1,1,0},
            {0,0,0,0}
        },
        o = {
            {0,0,0,0},
            {0,1,0,0},
            {1,1,1,0},
            {0,0,0,0}
        },
        u = {
            {0,1,1,0},
            {0,0,1,0},
            {0,0,0,0},
            {0,0,0,0},
        }
    }

    pieceShape = 1   -- shape of the piece that is falling 
    pieceRotation = 1   -- rotation of the piece

    dropTimer = 0
    blockSpeed = 0.5    --speed with which the blocks will fall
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