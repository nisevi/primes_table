# frozen_string_literal: true

require 'prime'

RSpec.describe PrimesTable::Primes do
  describe '.first' do
    it 'returns the first N primes' do
      expect(described_class.first(10)).to eq([2, 3, 5, 7, 11, 13, 17, 19, 23, 29])
    end

    it 'returns an empty list for zero' do
      expect(described_class.first(0)).to eq([])
    end

    it 'matches the reference implementation for every count up to 1_000' do
      reference = Prime.first(1_000)
      (1..1_000).each do |count|
        expect(described_class.first(count)).to eq(reference.first(count))
      end
    end

    it 'handles large counts' do
      expect(described_class.first(10_000).last).to eq(104_729)
    end

    it 'rejects invalid counts', :aggregate_failures do
      expect { described_class.first(-1) }.to raise_error(ArgumentError)
      expect { described_class.first('10') }.to raise_error(ArgumentError)
      expect { described_class.first(1.5) }.to raise_error(ArgumentError)
    end
  end

  describe '.up_to' do
    it 'returns every prime up to the limit, inclusive' do
      expect(described_class.up_to(29)).to eq([2, 3, 5, 7, 11, 13, 17, 19, 23, 29])
    end

    it 'returns an empty list below 2' do
      expect(described_class.up_to(1)).to eq([])
    end
  end
end
