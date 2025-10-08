# frozen_string_literal: true

require_relative 'lib/grid'
require_relative 'lib/grid_space'
require_relative 'lib/play_piece'
require_relative 'lib/player'
require_relative 'lib/connect_four_game'

game = ConnectFourGame.new
game.play_game
