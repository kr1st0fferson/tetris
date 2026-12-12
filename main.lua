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

    value = 1 -- just the name of the parameter i used in a few places. 
end

function love.update(dt)
    -- pressing spacebar changes the shape
    function love.keypressed(key)
        if key == "space" then
            value = math.random(4)
        end
        return value
    end
    
    -- wip lol
    function movePiece()
        posY = posY + 1 * dt
    end
end

function love.draw()
    local blockSize = 27        -- size of blocks
    local gap = blockSize - 1     -- gap between each block

    function drawPiece(index, x, y)
        love.graphics.setColor(colors[index])
        love.graphics.rectangle("fill", (x-1)*blockSize, (y-1)*blockSize, gap, gap)
    end

    -- for drawing a board
    for y = 1, rows do
        for x = 1, cols do
            drawPiece(grid[y][x], x, y)
        end
    end

    -- draws a block by calling drawPiece(index, x, y)
    for y = 1, 2 do
        for x = 1, 4 do
            currentBlock = shapes[value][y][x]      -- note to self: the 4 should be a variable that changes everytime this function is called
            if currentBlock ~= 0 then
                    drawPiece(value, x, y)
            end
        end
    end
end