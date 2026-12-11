Tetris = Object.extend(Object)

-- this will contain the main game logic. 
-- it will have methods for creating a new piece, lock piece, etc.

function Tetris(self, width, height)
    self.width = width
    self.height = height
    self.currentPiece = self.newPiece()     
    self.gameOver = false
    self.score = 0
end

-- creates a new piece 
function newPiece()
    local pieceShape = shapes[math.random(#shapes)] -- # is a length operator which works for both strings and arrays
    return { 
        pieceShape,
        x = math.floor (cols/2) -1,     -- math.floor ensures that col/2 returns an integer instead of decimal 
        y = 0
    }
end