# frozen_string_literal: true

require 'optparse'

module PrimesTable
  # Command line interface for the +primes_table+ executable.
  class CLI
    DEFAULT_SIZE = 10

    def self.start(argv = ARGV)
      exit new(argv).run
    end

    def initialize(argv, out: $stdout, err: $stderr)
      @argv = argv.dup
      @out = out
      @err = err
      @options = { rows: DEFAULT_SIZE, columns: DEFAULT_SIZE }
    end

    # Returns the process exit status.
    def run
      catch(:exit) do
        parser.parse!(@argv)
        Matrix.new(**@options).print(@out)
      end
      0
    rescue OptionParser::ParseError => e
      @err.puts "primes_table: #{e.message}"
      @err.puts parser.banner
      64 # EX_USAGE
    end

    private

    def parser
      @parser ||= OptionParser.new do |opts|
        opts.banner = 'Usage: primes_table [options]'
        opts.separator ''
        opts.separator 'Prints out a multiplication table of the first N prime numbers.'
        opts.separator ''
        opts.separator 'Options:'
        define_options(opts)
      end
    end

    def define_options(opts)
      size_option(opts, :rows, '-r', '--rows ROWS', 'Number of primes as rows')
      size_option(opts, :columns, '-c', '--columns COLUMNS', 'Number of primes as columns')
      opts.on('-h', '--help', 'Show this help') { finish(opts.help) }
      opts.on('--version', 'Show the version') { finish(VERSION) }
    end

    def size_option(opts, key, short, long, description)
      text = "#{description} (minimum and default: #{DEFAULT_SIZE})"
      opts.on(short, long, text) { |value| @options[key] = normalize_size(value) }
    end

    # Values below the default, or that are not integers, fall back to the default.
    def normalize_size(value)
      [value.to_i, DEFAULT_SIZE].max
    end

    def finish(message)
      @out.puts message
      throw :exit
    end
  end
end
