function love.load()
    gridX = 15  -- number of columns
    gridY = 40  -- number of rows

    blockSize = 15  -- size of blocks
    gap = blockSize - 1     -- gap between each block
    
end

function love.update(dt)
end

function love.draw()
    for y = 1, 5 do
        for x = 1, 30 do
            love.graphics.setColor(.87, .87, .87) --sets color to grey

            love.graphics.rectangle("fill", (x-1) * blockSize, (y-1) * blockSize, blockSize, gap)
        end
    end
end