# frozen_string_literal: true

require_relative '../lib/player'
require_relative '../lib/grid'

# This spec file is for the Player class, which is used by the
# Grid class.

describe Player do
  # grid = Array.new(6) { Array.new(7, "\u{20DD}") }
  let(:grid) { instance_double(Grid, value: Array.new(6) { Array.new(7, "\u{20DD}") }) }
  let(:column) { 6 }
  let(:row) { 0 }
  subject(:player) { described_class.new(grid, "\u{1f534}") }

  context 'when playing one piece' do
    before do
      allow(player).to receive(:gets).and_return(column)
      allow(player).to receive(:row).and_return(row)
    end
    # before do
    #   allow(player).to receive(:puts)
    # end
    #
    it 'displays position selection message' do
      # piece = player.instance_variable_get(:@piece)
      piece = "\u{1f534}"
      message = "Select your #{piece} position (column): "
      # expect(player).to receive(:print).with(message).once
      # player.play_piece
      expect { player.play_piece }.to output(message).to_stdout
    end
  end
end
