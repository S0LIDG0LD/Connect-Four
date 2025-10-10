class Player
  attr_reader :piece

  def initialize(grid, piece)
    @grid = grid
    @piece = piece
  end

  def choose_column
    loop do
      print "Player #{@piece}, choose a column (0-#{@grid.columns - 1}): "
      input = gets.chomp
      column = validate_input(input)
      return column if column
      puts "Invalid column. Please choose between 0 and #{@grid.columns - 1}."
    end
  end

  private

  def validate_input(input)
    return nil unless input.match?(/^\d+$/)

    column = input.to_i
    column if column.between?(0, @grid.columns - 1)
  end
end
