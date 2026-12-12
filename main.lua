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
        { {1,1,1,1}, {0,0,0,0} },     -- I

        { {0,1,1,0}, {0,1,1,0} },     -- O

        { {0,0,1,0}, {0,1,1,1} },     -- T

        { {0,1,1,0}, {0,0,1,1} }      -- Z
    }

    colors = {
        [''] = {0.2,0.2,0.2},
        {1,0,0},        -- red
        {0,0,1},        -- blue
        {0,1,0,1},      -- green
        {1,0,1}         -- pink
    }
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

    local function newShape()
        pieceShape = math.random(4)
        return pieceShape
    end

    index = newShape()
    
    local function drawPiece()
        for y = 1, 2 do
            for x = 1, 4 do
                block = shapes[index][y][x]
                if block ~= 0 then
                    love.graphics.setColor(colors[2])
                    love.graphics.rectangle("fill", (x-1)*blockSize, (y-1)*blockSize, gap, gap)
                end
            end
        end
    end

    drawPiece()
    

end