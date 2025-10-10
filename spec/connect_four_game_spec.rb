require_relative '../lib/connect_four_game'

describe ConnectFourGame do
  let(:grid) { instance_double('Grid') }
  let(:player1) { instance_double('Player', piece: 'X') }
  let(:player2) { instance_double('Player', piece: 'O') }
  subject(:game) { described_class.new(grid, player1, player2) }

  describe '#initialize' do
    it 'sets the grid and players' do
      expect(game.grid).to eq(grid)
      expect(game.players).to eq([player1, player2])
    end
  end

  describe '#play_turn' do
    it 'lets current player choose column and places piece' do
      allow(player1).to receive(:choose_column).and_return(3)
      allow(grid).to receive(:place_piece).and_return(true)

      game.play_turn

      expect(grid).to have_received(:place_piece).with(3, 'X')
    end

    it 'switches to next player' do
      allow(player1).to receive(:choose_column).and_return(0)
      allow(grid).to receive(:place_piece).and_return(true)

      game.play_turn

      expect(game.current_player).to eq(player2)
    end
  end

  describe '#over?' do
    context 'when there is a winner' do
      it 'returns true' do
        allow(grid).to receive(:winner?).and_return('X')
        expect(game.over?).to be true
      end
    end

    context 'when grid is full' do
      it 'returns true' do
        allow(grid).to receive(:winner?).and_return(nil)
        allow(grid).to receive(:full?).and_return(true)
        expect(game.over?).to be true
      end
    end

    context 'when no winner and not full' do
      it 'returns false' do
        allow(grid).to receive(:winner?).and_return(nil)
        allow(grid).to receive(:full?).and_return(false)
        expect(game.over?).to be false
      end
    end
  end

  describe '#winner' do
    it 'returns the winner piece' do
      allow(grid).to receive(:winner?).and_return('X')
      expect(game.winner).to eq('X')
    end
  end

  describe '#play' do
    it 'plays turns until game over' do
      allow(game).to receive(:over?).and_return(false, false, true)
      allow(game).to receive(:play_turn)
      allow(grid).to receive(:to_s).and_return("grid display")
      allow(game).to receive(:announce_result)

      game.play

      expect(game).to have_received(:play_turn).twice
      expect(grid).to have_received(:to_s).thrice
    end

    it 'announces result when over' do
      allow(game).to receive(:over?).and_return(true)
      allow(game).to receive(:announce_result)

      game.play

      expect(game).to have_received(:announce_result)
    end
  end
end