# Contributing to relinkly

Thanks for helping out. Bug reports, fixes and new Rebrandly endpoints are all welcome.

## Getting set up

You need Ruby (the version in `.ruby-version`) and Bundler 2.6, which the gemspec pins.

```bash
git clone https://github.com/cdrrazan/relinkly.git
cd relinkly
gem install bundler -v 2.6.9
bin/setup            # runs bundle install
bin/console          # IRB with relinkly loaded
```

## Branches

- Branch off `master` and open your pull request against `master`.
- Name branches `type/short-description`, for example `fix/link-tags-path` or `feat/link-clicks-endpoint`.
  `type` is one of the commit types below.

## Commit messages

Use [Conventional Commits](https://www.conventionalcommits.org/), one concern per commit:

```
feat: add link clicks endpoint
fix: drop leading slash in link tag paths
docs: document workspace option
```

Types: `feat`, `fix`, `refactor`, `test`, `docs`, `style`, `chore`, `build`, `ci`, `perf`.

## Code style

The project uses [Standard](https://github.com/standardrb/standard):

```bash
bundle exec standardrb         # check
bundle exec standardrb --fix   # safe autocorrect
```

Files listed in `.standard_todo.yml` predate the linter. When you change one of them, fix its offenses
and remove it from that list.

### Naming

- `snake_case` for methods, variables and file names; `CamelCase` for classes and modules;
  `SCREAMING_SNAKE_CASE` for constants.
- Predicate methods end in `?`, dangerous methods end in `!`.
- File paths match constant names (`Relinkly::Link` lives in `lib/relinkly/link.rb`).
- Public method names on `Relinkly::API` and the resource classes are part of the gem's API.
  Don't rename them without discussing it in an issue first.

### Documentation

Every class, module and public method gets a [YARD](https://yardoc.org/) comment: a summary line,
`@param`, `@return`, `@raise`, and an `@example` where usage isn't obvious.

## Tests

Specs use RSpec:

```bash
bundle exec rspec
```

Add or update specs with every change. Don't make real HTTP calls to Rebrandly from specs, and never
commit an API key.

## Pull requests

1. Make sure `bundle exec standardrb` and `bundle exec rspec` pass.
2. Add an entry under `Unreleased` in `CHANGELOG.md` for anything users will notice.
3. Fill in the pull request template and explain *why* the change is needed.

CI runs the linter and builds the gem on every pull request.

## Code of conduct

This project follows the [Contributor Covenant](CODE_OF_CONDUCT.md). By taking part you agree to it.
