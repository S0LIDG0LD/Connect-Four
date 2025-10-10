require_relative '../lib/player'

describe Player do
  let(:grid) { instance_double('Grid') }
  let(:piece) { 'X' }
  subject(:player) { described_class.new(grid, piece) }

  describe '#initialize' do
    it 'sets the piece' do
      expect(player.piece).to eq(piece)
    end
  end

  describe '#choose_column' do
    before do
      allow(grid).to receive(:columns).and_return(7)
      allow(grid).to receive(:place_piece)
    end

    context 'when valid input is given' do
      it 'returns the column number' do
        allow(player).to receive(:gets).and_return('3')
        expect(player.choose_column).to eq(3)
      end
    end

    context 'when invalid input then valid' do
      it 'asks again and returns valid column' do
        allow(player).to receive(:gets).and_return('8', '2')
        expect { player.choose_column }.to output(/Invalid column/).to_stdout
        expect(player.choose_column).to eq(2)
      end
    end

    context 'when non-numeric input then valid' do
      it 'asks again' do
        allow(player).to receive(:gets).and_return('abc', '1')
        expect { player.choose_column }.to output(/Invalid column/).to_stdout
        expect(player.choose_column).to eq(1)
      end
    end
  end
end
