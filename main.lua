function love.load()
    gridX = 10  -- number of columns
    gridY = 20  -- number of rows

    blockSize = 25         -- size of blocks
    gap = blockSize - 1     -- gap between each block
    
    colors = {
        a = {0, 255, 255, 255}, -- cian
        e = {255, 255, 0, 255}, -- yellow
        i = {0, 255, 0 , 255},  -- purple
        o = {255, 165, 0, 255}, -- orange
        u = {255, 0, 0, 255}    -- red
    }

    shapes = {
        a = {
            { 
                {0,0,0,0},
                {0,0,0,0},
                {1,1,1,1},
                {0,0,0,0}
            },

            {
                {0,1,0,0},
                {0,1,0,0},
                {0,1,0,0},
                {0,1,0,0} 
            }
        },

        e = {
            {
                {0,0,0,0},
                {0,1,1,0},
                {0,1,1,0},
                {0,0,0,0}
            }
        },

        i = {
            {
                {0,1,0,0},
                {0,1,0,0},
                {0,1,1,0},
                {0,0,0,0},
            },

            {
                {0,0,0,0},
                {0,1,1,1},
                {0,1,0,0},
                {0,0,0,0},
            },

            {
                {0,1,1,0},
                {0,0,1,0},
                {0,0,1,0},
                {0,0,0,0},
            }
        },
    }
    
    pieceShape = 1   -- shape of the piece that is falling 
    pieceRotation = 1   -- rotation of the piece

    dropTimer = 0
    blockSpeed = 0.5    --speed with which the blocks will fall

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