# frozen_string_literal: true

module PrimesTable
  # Generates prime numbers with a sieve of Eratosthenes.
  module Primes
    module_function

    # Returns the first +count+ prime numbers.
    #
    #   PrimesTable::Primes.first(5) # => [2, 3, 5, 7, 11]
    def first(count)
      raise ArgumentError, "count must be a non-negative Integer, got #{count.inspect}" unless valid_count?(count)
      return [] if count.zero?

      up_to(upper_bound(count)).first(count)
    end

    # Returns every prime less than or equal to +limit+.
    #
    #   PrimesTable::Primes.up_to(10) # => [2, 3, 5, 7]
    def up_to(limit)
      return [] if limit < 2

      composite = Array.new(limit + 1, false)
      (2..Integer.sqrt(limit)).each do |candidate|
        next if composite[candidate]

        (candidate * candidate).step(limit, candidate) { |multiple| composite[multiple] = true }
      end
      (2..limit).reject { |number| composite[number] }
    end

    # Upper bound for the n-th prime (Rosser's theorem):
    # p(n) < n * (ln n + ln ln n) for n >= 6.
    def upper_bound(count)
      return 11 if count < 6

      (count * (Math.log(count) + Math.log(Math.log(count)))).ceil
    end

    def valid_count?(count)
      count.is_a?(Integer) && !count.negative?
    end
    private_class_method :valid_count?
  end
end
