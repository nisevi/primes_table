# frozen_string_literal: true

module PrimesTable
  # Multiplication table whose row and column headers are the first N primes.
  class Matrix
    COLUMN_SEPARATOR = '  '
    ROW_SEPARATOR = ' | '

    attr_reader :rows_header, :columns_header, :table

    def initialize(rows:, columns:)
      @rows_header = Primes.first(rows)
      @columns_header = Primes.first(columns)
      @table = rows_header.map { |row| columns_header.map { |column| row * column } }
    end

    def to_s
      return '' if table.empty?

      [header_line, *body_lines].map { |line| "#{line}\n" }.join
    end

    def print(io = $stdout)
      io.print(to_s)
    end

    private

    def width
      @width ||= table.dig(-1, -1).to_s.length
    end

    def header_line
      "#{' ' * (width + ROW_SEPARATOR.length)}#{format_cells(columns_header)}"
    end

    def body_lines
      table.each_with_index.map do |row, index|
        "#{rows_header[index].to_s.ljust(width)}#{ROW_SEPARATOR}#{format_cells(row)}"
      end
    end

    def format_cells(values)
      values.map { |value| value.to_s.rjust(width) }.join(COLUMN_SEPARATOR)
    end
  end
end
