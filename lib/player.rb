# frozen_string_literal: true

# This class is needed to initiate a player playing the game
class Player
  attr_reader :piece

  def initialize(grid, piece)
    @grid = grid
    @piece = piece
  end

  def play_piece
    loop do
      print "Select your #{piece} position (column): "
      column = gets.chomp
      row = grid.each_with_index { |row, index| index if row[column] == "\u{20DD}" }
      # position.map!(&:to_i)
      return [row, column] unless row.nil?

      # @board.invalid_position(position[0], position[1])
    end
    puts @grid
  end

  def to_s
    piece == "\u{1f534}" ? 'Humanoid with Red Piece' : 'Humanoid with Blue Piece'
  end
end
