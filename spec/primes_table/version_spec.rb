# frozen_string_literal: true

RSpec.describe 'PrimesTable::VERSION' do
  it 'is a semantic version' do
    expect(PrimesTable::VERSION).to match(/\A\d+\.\d+\.\d+\z/)
  end
end
