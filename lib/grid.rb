# frozen_string_literal: true

# Class of the grid with 6 rows and 7 columns editable spaces in a 3x3 matrix layout
# This class should also display the board status to the screen
class Grid
  def initialize(player1, player2)
    @grid = Array.new(6) { Array.new(7, "\u{20DD}") }
    @current_player_id = 0
    @players = [player1.new(self, "\u{1f534}"), player2.new(self, "\u{1f535}")]
  end

  def play_game
    # loop do
    # return false unless can_add_symbol?
    position = current_player.play_piece
    # switch_players!
    # end
    puts position
  end

  def current_player
    @players[@current_player_id]
  end

  def other_player_id
    1 - @current_player_id
  end

  def switch_players!
    @current_player_id = other_player_id
  end

  def to_s
    @grid.reverse_each { |row| puts row.join('    ') }
  end
end
