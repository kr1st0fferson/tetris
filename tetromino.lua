Tetromino = Object.extend(Object)

function Tetromino.new(self, x, y, shape)
    self.x = x
    self.y = y
    self.shape = shape
    self.color = math.random(colors) -- cant figure out why i cant use colors here
    self.rotation = 0
end

-- Tetromino is a class that represents a single piece.
-- the class has properties for the piece's position, color, etc.

