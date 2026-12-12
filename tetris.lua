-- ended up not using this lol 

-- this will contain the main game logic. 
-- it will have methods for creating a new piece, lock piece, etc.

function Tetris:new(width, height)
    self.width = width
    self.height = height
    self.currentPiece = self.newPiece()
    self.gameOver = false
    self.score = 0
end

-- creates a new piece 
function newPiecee()
    local pieceShape = shapes[math.random(#shapes)] -- '#' is a length operator which works for both strings and arrays
    return {
        pieceShape,
        x = math.floor(cols/2) -1,     -- math.floor ensures that col/2 returns an integer instead of decimal 
        y = 0
    }
end

-- clears lines if the row is full
function clearLines()
    local linesCleared = 0

    for y = rows, 1, -1 do      -- decrementing from 20 to 1
        local full = true
        for x = 1, cols do
            if grid[y][x] == 0 then     -- checking each column to see if its empty
                full = false            -- if empty, that means the row is not full. 
                break                   -- exits the for loop
            end
        end
        if full then
            linesCleared = linesCleared + 1
            table.remove(grid, y)       -- removes the row that is full
            table.insert(grid, 1, {})   -- inserts a new row at the start of the grid

            for x = 1, cols do
                grid[1][x] = 0          -- initializes the new row to 0
            end
            score = score + 5
        end
    end
end

-- locks the piece in place and creates a new piece
function lockPiece()
    for y, row in ipairs(shapes) do
        for x, cols in ipairs(row) do
            if cols ~= 0 then

            end
        end
    end
end