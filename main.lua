function love.load()
    cols = 10             -- number of columns
    rows = 20             -- number of rows
    timer = 0
    score = 0

    blockSpeed = 0.5      --speed with which the blocks will fall

    grid = {}

    -- initializes an empty board
    for y = 1, rows do
        grid[y] = {}
        for x = 1, cols do
            grid[y][x] = ''
        end
    end

    -- 4 x 4 grid
    shapes = {
        { {0,0,0,0}, {1,1,1,1} },     -- [1] = I

        { {0,1,1,0}, {0,1,1,0} },     -- [2] = O

        { {0,0,1,0}, {0,1,1,1} },     -- [3] = T

        { {0,1,1,0}, {0,1,1,0} }      -- [4] = Z
    }

    colors = {
        [''] = {0.2,0.2,0.2},
        i = {1,0,0},        -- red
        o = {0,0,1},        -- blue
        t = {0,1,0,1},      -- green
        z = {1,0,1}         -- pink
    }

    -- made a 4x4 grid for block
    -- this is me experimenting lol
    block = {}
    for y = 1, 4 do
        block[y] = {}
        for x = 1, 4 do
            block[y][x] = 0
        end
    end

end

function love.update(dt)
end

function love.draw()
    local blockSize = 27        -- size of blocks
    local gap = blockSize - 1     -- gap between each block
    
    -- for drawing a board
    for y = 1, rows do
        for x = 1, cols do
            love.graphics.setColor(0.2,0.2,0.2)
            love.graphics.rectangle("line", (x-1) * blockSize, (y-1) * blockSize , gap, gap)
        end
    end

    for y, valueY in ipairs(shapes) do
        if valueY ~= 0 then
            for x, valueX in ipairs(shapes) do
                if valueX ~= 0 then
                    block[y][x] = colors[]
                end
            end
        end
    end
end