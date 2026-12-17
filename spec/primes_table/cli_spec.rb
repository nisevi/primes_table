# frozen_string_literal: true

require 'open3'
require 'rbconfig'

RSpec.describe PrimesTable::CLI do
  def run_cli(*argv)
    out = StringIO.new
    err = StringIO.new
    status = described_class.new(argv, out: out, err: err).run
    [status, out.string, err.string]
  end

  def header_primes(output)
    output.lines.first.split.map(&:to_i)
  end

  def row_primes(output)
    output.lines.drop(1).map { |line| line.split('|').first.to_i }
  end

  it 'prints a 10x10 table by default' do
    status, out, = run_cli
    expect(status).to eq(0)
    expect(header_primes(out)).to eq(PrimesTable::Primes.first(10))
    expect(row_primes(out)).to eq(PrimesTable::Primes.first(10))
  end

  it 'accepts rows and columns' do
    _, out, = run_cli('-r', '12', '--columns', '11')
    expect(row_primes(out).size).to eq(12)
    expect(header_primes(out).size).to eq(11)
  end

  it 'falls back to 10 for values below 10 or non-integers' do
    _, out, = run_cli('-r', '3', '-c', 'abc')
    expect(row_primes(out).size).to eq(10)
    expect(header_primes(out).size).to eq(10)
  end

  it 'prints the version' do
    expect(run_cli('--version')).to eq([0, "#{PrimesTable::VERSION}\n", ''])
  end

  it 'prints the help' do
    status, out, = run_cli('--help')
    expect(status).to eq(0)
    expect(out).to include('Usage: primes_table', '--rows ROWS', '--columns COLUMNS', '--version')
  end

  it 'reports unknown options with a usage error' do
    status, out, err = run_cli('--nope')
    expect(status).to eq(64)
    expect(out).to be_empty
    expect(err).to include('invalid option: --nope')
  end

  it 'reports missing arguments with a usage error' do
    status, _, err = run_cli('-r')
    expect(status).to eq(64)
    expect(err).to include('missing argument: -r')
  end

  describe '.start' do
    it 'exits with the status returned by #run' do
      expect { described_class.start(['--version']) }
        .to output("#{PrimesTable::VERSION}\n").to_stdout
        .and raise_error(SystemExit) { |error| expect(error.status).to eq(0) }
    end
  end

  describe 'executable' do
    let(:exe) { File.expand_path('../../exe/primes_table', __dir__) }
    let(:lib) { File.expand_path('../../lib', __dir__) }

    it 'runs end to end' do
      out, err, status = Bundler.with_unbundled_env do
        Open3.capture3(RbConfig.ruby, '-I', lib, exe, '-r', '11')
      end
      expect(status).to be_success
      expect(err).to be_empty
      expect(out.lines.size).to eq(12)
    end
  end
end
