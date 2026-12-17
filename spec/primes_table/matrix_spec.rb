# frozen_string_literal: true

RSpec.describe PrimesTable::Matrix do
  subject(:matrix) { described_class.new(rows: rows, columns: columns) }

  let(:first_ten_primes) { [2, 3, 5, 7, 11, 13, 17, 19, 23, 29] }

  context 'with 10 rows and 10 columns' do
    let(:rows) { 10 }
    let(:columns) { 10 }

    it 'uses the first 10 primes as headers' do
      expect(matrix.rows_header).to eq(first_ten_primes)
      expect(matrix.columns_header).to eq(first_ten_primes)
    end

    it 'multiplies every row header by every column header' do
      expect(matrix.table.size).to eq(10)
      expect(matrix.table.map(&:size).uniq).to eq([10])
      expect(matrix.table.first).to eq(first_ten_primes.map { |prime| prime * 2 })
      expect(matrix.table.last.last).to eq(29 * 29)
    end

    it 'prints an aligned table' do
      expected = <<~MATRIX
                2    3    5    7   11   13   17   19   23   29
        2   |   4    6   10   14   22   26   34   38   46   58
        3   |   6    9   15   21   33   39   51   57   69   87
        5   |  10   15   25   35   55   65   85   95  115  145
        7   |  14   21   35   49   77   91  119  133  161  203
        11  |  22   33   55   77  121  143  187  209  253  319
        13  |  26   39   65   91  143  169  221  247  299  377
        17  |  34   51   85  119  187  221  289  323  391  493
        19  |  38   57   95  133  209  247  323  361  437  551
        23  |  46   69  115  161  253  299  391  437  529  667
        29  |  58   87  145  203  319  377  493  551  667  841
      MATRIX

      expect { matrix.print }.to output(expected).to_stdout
    end
  end

  context 'with a small table' do
    let(:rows) { 4 }
    let(:columns) { 4 }

    it 'keeps the original layout' do
      expected = <<~MATRIX
              2   3   5   7
        2  |  4   6  10  14
        3  |  6   9  15  21
        5  | 10  15  25  35
        7  | 14  21  35  49
      MATRIX

      expect(matrix.to_s).to eq(expected)
    end
  end

  context 'with different rows and columns' do
    let(:rows) { 2 }
    let(:columns) { 3 }

    it 'builds a rows x columns table' do
      expect(matrix.table).to eq([[4, 6, 10], [6, 9, 15]])
    end

    it 'prints to the given IO' do
      io = StringIO.new
      matrix.print(io)
      expect(io.string).to eq(<<~MATRIX)
              2   3   5
        2  |  4   6  10
        3  |  6   9  15
      MATRIX
    end
  end

  context 'with no primes' do
    let(:rows) { 0 }
    let(:columns) { 0 }

    it 'builds an empty table' do
      expect(matrix.table).to eq([])
      expect(matrix.to_s).to eq('')
    end
  end
end
