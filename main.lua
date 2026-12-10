function love.load()
    gridX = 10  -- number of columns
    gridY = 20  -- number of rows

    blockSize = 25         -- size of blocks
    gap = blockSize - 1     -- gap between each block
    
end

function love.update(dt)
end

function love.draw()
    for y = 0, gridY do
        for x = 0, gridX do
            love.graphics.setColor(.87, .87, .87) --sets color to grey

            love.graphics.rectangle("fill", x * blockSize, y * blockSize, gap, gap)
        end
    end
end