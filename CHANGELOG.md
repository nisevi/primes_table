# Changelog

All notable changes to this project are documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/)
and this project adheres to [Semantic Versioning](https://semver.org/).

## [0.2.0] - 2026-12-17

### Fixed
- `-r N` / `-c N` now print the **first N primes**, as documented. Previously
  they printed the primes less than or equal to N (e.g. `-r 10` gave 4 rows).
- The sieve no longer writes past the end of its array.

### Changed
- Requires Ruby >= 4.0 (developed against 4.0.10, see `.ruby-version`).
- `Matrix` is now `PrimesTable::Matrix`, so it no longer clashes with Ruby's
  `Matrix` class. It takes keyword arguments: `Matrix.new(rows:, columns:)`.
- The CLI is built on Ruby's `OptionParser`; the gem has no runtime dependencies.
- Unknown options or missing arguments print an error and exit with status 64.
- Only the `primes_table` executable is installed (no more `console`/`setup`).

### Added
- `PrimesTable::Primes.first(n)` and `PrimesTable::Primes.up_to(limit)`.
- `PrimesTable::CLI`, testable in-process.
- `Matrix#to_s`, and `Matrix#print` accepts an IO.
- GitHub Actions CI (Ruby 4.0, plus Ruby head as a non-blocking job), CodeQL, Dependabot, Rakefile, RuboCop config.
- `SECURITY.md` with the vulnerability reporting policy.

### Security
- Regenerated `Gemfile.lock`, which resolves all 19 open Dependabot alerts
  (activesupport, concurrent-ruby, rexml, rdoc, tzinfo pulled in by the old
  development dependencies). These only affected development dependencies;
  the published gem never shipped them.
- CI runs `bundle-audit` on every push and pull request.

### Removed
- `methadone`, `aruba`, `byebug` and `rdoc` dependencies; `README.rdoc`.

## [0.1.3] - 2020-07-04

- Last release before the modernization.

[0.2.0]: https://github.com/nisevi/primes_table/compare/v0.1.3...v0.2.0
[0.1.3]: https://github.com/nisevi/primes_table/releases/tag/v0.1.3
