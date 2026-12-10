function love.load()
    gridX = 20
    gridY = 40
end

function love.update(dt)
end

function love.draw()
    for y = 1, gridY do
        for x = 1, gridX do
            love.graphics.setColor(.87, .87, .87)
            local blockSize = 10     -- size of the blocks
            local gap = blockSize - 1    -- gap between each block

            love.graphics.rectangle("fill", (x-1) * blockSize, (y-1) * blockSize, gap, gap)
        end
    end
end