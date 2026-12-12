function love.load()
    cols = 10             -- number of columns
    rows = 20             -- number of rows
    timer = 0

    blockSpeed = 0.5      --speed with which the blocks will fall

    grid = {}

    -- initializes an empty board

    for y = 1, rows do
        grid[y] = {}
        for x = 1, cols do
            grid[y][x] = ''
        end
    end


    shapes = {
        { {1,1,1,1} },          -- I

        { {1,1}, {1,1} },       -- O

        { {0,1,0}, {1,1,1} },   -- T

        { {1,1,0}, {0,1,1} }    -- Z
    }

    colors = {
        [''] = {0.2,0.2,0.2},
        i = {1,0,0},        -- red
        o = {0,0,1},        -- blue
        t = {0,1,0,1},      -- green
        z = {1,0,1}         -- pink
    }

    -- temporary
    grid[10][4] = 'i'
    grid[5][2] = 'o'
    grid[12][10] = 'z'
    grid[2][2] = 't'

end

function love.update(dt)
end

function love.draw()
    local blockSize = 27        -- size of blocks
    local gap = blockSize - 1     -- gap between each block
    
    for y = 1, rows do
        for x = 1, cols do
            
            block = grid[y][x]
            love.graphics.setColor(colors[block])

            love.graphics.rectangle("fill", (x-1) * blockSize, (y-1) * blockSize , gap, gap)
        end
    end


end