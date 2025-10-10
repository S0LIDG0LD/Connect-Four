require_relative 'grid'
require_relative 'player'

class ConnectFourGame
  attr_reader :grid, :players

  def initialize(grid = Grid.new, player1 = Player.new(grid, 'X'), player2 = Player.new(grid, 'O'))
    @grid = grid
    @players = [player1, player2]
    @current_player_index = 0
  end

  def current_player
    @players[@current_player_index]
  end

  def play_turn
    column = current_player.choose_column
    @grid.place_piece(column, current_player.piece)
    switch_player
  end

  def over?
    !!winner || @grid.full?
  end

  def winner
    @grid.winner?
  end

  def play
    puts "Welcome to Connect Four!"
    puts @grid

    while !over?
      play_turn
      puts @grid
    end

    announce_result
  end

  private

  def switch_player
    @current_player_index = (@current_player_index + 1) % 2
  end

  def announce_result
    if winner
      puts "Player #{winner} wins!"
    else
      puts "It's a draw!"
    end
  end
end
