Tetromino = Object.extend(Object)

function Tetromino:new(x, y)
    self.x = x
    self.y = y
    self.shape = math.random(#shapes)
    self.color = math.random(#colors)
    self.rotation = 0
end

-- Tetromino is a class that represents a single piece.
-- the class has properties for the piece's position, color, etc.

