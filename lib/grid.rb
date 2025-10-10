class Grid
  ROWS = 6
  COLUMNS = 7
  EMPTY = ' '

  def initialize
    @grid = Array.new(ROWS) { Array.new(COLUMNS, EMPTY) }
  end

  def rows
    ROWS
  end

  def columns
    COLUMNS
  end

  def empty?(row, col)
    @grid[row][col] == EMPTY
  end

  def place_piece(col, piece)
    return false unless (0..(COLUMNS - 1)).include?(col)

    row = lowest_empty_row(col)
    return false if row.nil?

    @grid[row][col] = piece
    true
  end

  def piece_at(row, col)
    @grid[row][col]
  end

  def full?
    @grid.flatten.none? { |cell| cell == EMPTY }
  end

  def winner?
    # Check horizontal
    ROWS.times do |row|
      COLUMNS.times do |col|
        piece = @grid[row][col]
        next if piece == EMPTY

        if col + 3 < COLUMNS &&
           @grid[row][col+1] == piece &&
           @grid[row][col+2] == piece &&
           @grid[row][col+3] == piece
          return piece
        end
      end
    end

    # Check vertical
    COLUMNS.times do |col|
      ROWS.times do |row|
        piece = @grid[row][col]
        next if piece == EMPTY

        if row + 3 < ROWS &&
           @grid[row+1][col] == piece &&
           @grid[row+2][col] == piece &&
           @grid[row+3][col] == piece
          return piece
        end
      end
    end

    # Check diagonal \
    ROWS.times do |row|
      COLUMNS.times do |col|
        piece = @grid[row][col]
        next if piece == EMPTY

        if row + 3 < ROWS && col + 3 < COLUMNS &&
           @grid[row+1][col+1] == piece &&
           @grid[row+2][col+2] == piece &&
           @grid[row+3][col+3] == piece
          return piece
        end
      end
    end

    # Check diagonal /
    ROWS.times do |row|
      COLUMNS.times do |col|
        piece = @grid[row][col]
        next if piece == EMPTY

        if row + 3 < ROWS && col - 3 >= 0 &&
           @grid[row+1][col-1] == piece &&
           @grid[row+2][col-2] == piece &&
           @grid[row+3][col-3] == piece
          return piece
        end
      end
    end

    nil
  end

  def to_s
    output = ""
    (ROWS-1).downto(0) do |row|
      output += @grid[row].join(' | ') + "\n"
    end
    output += (0..COLUMNS-1).map { |i| i.to_s }.join('   ') + "\n"
    output
  end

  private

  def lowest_empty_row(col)
    (0..ROWS-1).find { |row| @grid[row][col] == EMPTY }
  end
end
