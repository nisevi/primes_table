[![CI](https://github.com/nisevi/primes_table/actions/workflows/ci.yml/badge.svg)](https://github.com/nisevi/primes_table/actions/workflows/ci.yml) [![Gem Version](https://badge.fury.io/rb/primes_table.svg)](https://badge.fury.io/rb/primes_table)

# PrimesTable

Command line tool for printing out a multiplication table of the first N prime numbers.

## Installation

Requires Ruby 4.0 or newer.

    $ gem install primes_table

Or add it to your Gemfile:

```ruby
gem 'primes_table'
```

## Usage

```
$ primes_table --help
Usage: primes_table [options]

Prints out a multiplication table of the first N prime numbers.

Options:
    -r, --rows ROWS                  Number of primes as rows (minimum and default: 10)
    -c, --columns COLUMNS            Number of primes as columns (minimum and default: 10)
    -h, --help                       Show this help
        --version                    Show the version
```

- `-r N` uses the first N primes as rows and `-c N` uses the first N primes as columns.
- Both default to 10. Values below 10, or values that are not integers, fall back to 10.
- Unknown options or missing arguments print an error and exit with status 64.

Examples:

    $ primes_table
    $ primes_table -r 17
    $ primes_table -c 23
    $ primes_table -r 17 -c 23
    $ primes_table --version

Default output:

```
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
```

## Library

```ruby
require 'primes_table'

PrimesTable::Primes.first(5)    # => [2, 3, 5, 7, 11]
PrimesTable::Primes.up_to(10)   # => [2, 3, 5, 7]

matrix = PrimesTable::Matrix.new(rows: 3, columns: 4)
matrix.table                    # => [[4, 6, 10, 14], [6, 9, 15, 21], [10, 15, 25, 35]]
puts matrix                     # same output as the CLI
```

## Development

    $ bin/setup                     # install dependencies
    $ bundle exec rake              # run the specs (100% line and branch coverage required) and RuboCop
    $ bundle exec exe/primes_table  # run the CLI from the checkout
    $ bin/console                   # IRB session with the gem loaded

## License

Released under the [Apache License 2.0](LICENSE.txt).
