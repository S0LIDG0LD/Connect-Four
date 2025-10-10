require_relative '../lib/grid'

describe Grid do
  describe '#initialize' do
    it 'creates a 6x7 grid' do
      grid = Grid.new
      expect(grid.rows).to eq(6)
      expect(grid.columns).to eq(7)
    end

    it 'initializes all positions as empty' do
      grid = Grid.new
      (0..5).each do |row|
        (0..6).each do |col|
          expect(grid.empty?(row, col)).to be true
        end
      end
    end
  end

  describe '#place_piece' do
    let(:grid) { Grid.new }

    it 'places piece in the lowest available row in the column' do
      grid.place_piece(0, 'X')
      expect(grid.piece_at(0, 0)).to eq('X')
      expect(grid.empty?(1, 0)).to be true
    end

    it 'stacks pieces in the column' do
      grid.place_piece(0, 'X')
      grid.place_piece(0, 'O')
      expect(grid.piece_at(0, 0)).to eq('X')
      expect(grid.piece_at(1, 0)).to eq('O')
    end

    it 'returns true when piece is placed successfully' do
      expect(grid.place_piece(0, 'X')).to be true
    end

    it 'returns false when column is full' do
      6.times { grid.place_piece(0, 'X') }
      expect(grid.place_piece(0, 'O')).to be false
    end
  end

  describe '#full?' do
    let(:grid) { Grid.new }

    it 'returns false when grid has empty spaces' do
      expect(grid.full?).to be false
    end

    it 'returns true when all positions are filled' do
      (0..6).each do |col|
        6.times { grid.place_piece(col, 'X') }
      end
      expect(grid.full?).to be true
    end
  end

  describe '#winner?' do
    let(:grid) { Grid.new }

    it 'returns nil when no winner' do
      expect(grid.winner?).to be_nil
    end

    it 'returns the piece for horizontal win' do
      4.times { |i| grid.place_piece(i, 'X') }
      expect(grid.winner?).to eq('X')
    end

    it 'returns the piece for vertical win' do
      4.times { grid.place_piece(0, 'O') }
      expect(grid.winner?).to eq('O')
    end

    it 'returns the piece for diagonal win' do
      # Diagonal \ : positions (3,0), (2,1), (1,2), (0,3) X
      # Col 0: 3 O, 1 X -> (3,0) X
      3.times { grid.place_piece(0, 'O') }
      grid.place_piece(0, 'X')
      # Col 1: 2 O, 1 X -> (2,1) X
      2.times { grid.place_piece(1, 'O') }
      grid.place_piece(1, 'X')
      # Col 2: 1 O, 1 X -> (1,2) X
      grid.place_piece(2, 'O')
      grid.place_piece(2, 'X')
      # Col 3: 1 X -> (0,3) X
      grid.place_piece(3, 'X')

      expect(grid.winner?).to eq('X')
    end
  end

  describe '#to_s' do
    it 'displays the grid' do
      grid = Grid.new
      grid.place_piece(0, 'X')
      grid.place_piece(1, 'O')
      expect(grid.to_s).to be_a(String)
      expect(grid.to_s).to include('X')
      expect(grid.to_s).to include('O')
    end
  end
end