# frozen_string_literal: true

require_relative 'lib/primes_table/version'

Gem::Specification.new do |spec|
  spec.name        = 'primes_table'
  spec.version     = PrimesTable::VERSION
  spec.authors     = ['Nicolas Sebastian Vidal']
  spec.email       = ['nicolas.s.vidal@gmail.com']
  spec.license     = 'Apache-2.0'
  spec.summary     = 'Prints out a multiplication table of the first N prime numbers.'
  spec.description = 'Command line tool for printing out a multiplication table of the first N prime numbers.'
  spec.homepage    = 'https://github.com/nisevi/primes_table'
  spec.required_ruby_version = '>= 4.0'

  spec.metadata = {
    'homepage_uri' => spec.homepage,
    'changelog_uri' => "#{spec.homepage}/blob/master/CHANGELOG.md",
    'bug_tracker_uri' => "#{spec.homepage}/issues",
    'rubygems_mfa_required' => 'true'
  }

  spec.files = Dir['lib/**/*.rb', 'exe/*', 'README.md', 'CHANGELOG.md', 'SECURITY.md', 'LICENSE.txt']
  spec.bindir = 'exe'
  spec.executables = ['primes_table']
  spec.require_paths = ['lib']
end
