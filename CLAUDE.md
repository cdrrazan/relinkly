# CLAUDE.md

Project instructions for Claude Code. Follow everything here unless Rajan says otherwise in the session.

Keep this file short and current. When a command or convention changes, update this file in the same commit.
Personal, uncommitted overrides go in `CLAUDE.local.md` (gitignored).

## Project

- **Name:** relinkly
- **What it is:** a Ruby gem that wraps the Rebrandly API, so Ruby and Rails apps can create and manage branded short links
- **Repo:** `cdrrazan/relinkly` · **Visibility:** public
- **Stack:** Ruby 3.4 · gem (Bundler layout) · HTTParty 0.22 · json 2.9 · RSpec 3.13 · Standard
- **Live / demo:** https://rubygems.org/gems/relinkly
- **Author:** Rajan Bhattarai (@cdrrazan) · github@rajan.dev

## Where planning lives

- **Tickets:** GitHub issues

## Commands

The gemspec pins Bundler `~> 2.6.2`, so use Bundler 2.6 (`gem install bundler -v 2.6.9`). If Bundler 4 is
the default, prefix commands with `bundle _2.6.9_`.

```bash
bin/setup                      # bundle install
bin/console                    # IRB with relinkly loaded
bundle exec rspec              # tests (RSpec always, never Minitest)
bundle exec standardrb         # lint
bundle exec standardrb --fix   # safe autocorrect
gem build relinkly.gemspec     # build the gem
```

**Known:** `bundle exec rspec` currently fails to load: `spec/configuration_spec.rb` uses a bare
`Configuration` constant (`NameError`). CI runs lint + gem build only until that's fixed.

## How to work in this repo

1. **TDD with RSpec.** Write the failing spec first, then the implementation, then refactor. No feature or
   bug fix lands without a spec. Never make real HTTP calls to Rebrandly from specs.
2. **Before finishing any task:** tests pass, `standardrb` is clean, and docs are updated (README, `docs/`,
   CHANGELOG `Unreleased`) if behaviour or commands changed. When you touch a file listed in
   `.standard_todo.yml`, fix its offenses and remove it from the list.
3. **Commit only when Rajan asks**, then in small, atomic commits. If Rajan says "don't commit", "I'll commit"
   or "review only", leave changes unstaged and hand back suggested commit messages instead. One concern per
   commit, using Conventional Commits:
   `feat:` `fix:` `refactor:` `test:` `docs:` `style:` `chore:` `build:` `ci:` `perf:`
4. **Branches:**
   - **Base branch:** `develop` if it exists on origin, else the default branch. Here that's `master`.
   - **Never commit directly to the base branch.** Always: create branch → commit → push → open a PR into it.
     Only exception: Rajan explicitly says "commit to main/master" for that one time.
   - **Branch name:** `type/TICKET-desc`, or `type/desc` when there's no ticket.
   - **Push and PRs need Rajan's OK.** Never force-push, never merge a PR.
   - The `origin` remote is SSH; push over HTTPS (`https://github.com/cdrrazan/relinkly.git`) if SSH keys
     aren't available.
5. **Ask before:** adding a dependency, or changing the public API (method names and signatures on
   `Relinkly::API`, resource accessors, error classes, the `relinkly_*` String helpers).
6. **Lead with one recommendation** and its reason; Rajan confirms decisions that shape scope or structure.
7. **Don't guess.** If context is missing, ask. Never invent URLs, credentials, version history or features
   in docs.

## Code standards

### Naming

- `snake_case` methods/variables/files · `CamelCase` classes/modules · `SCREAMING_SNAKE_CASE` constants ·
  predicates end in `?` · dangerous methods end in `!` · file paths match constants.
- Names say what something is or does. No abbreviations except well-known ones (`id`, `url`, `html`).
- `Workspace#avatarUrl` breaks the convention but is public API: don't rename it without approval.

### Comments and docs in code

- **YARD** on every class, module and public method: a summary line, plus `@param`, `@return`, `@raise`, and
  `@example` for non-obvious public APIs.
- Inline comments explain *why*, not *what*. No noise comments, no commented-out code.
- When you change code, update its comments in the same commit.

### Gem conventions

- Standard `bundle gem` layout · stdlib first, minimal dependencies · SemVer.
- Keep gemspec metadata complete (`homepage`, `source_code_uri`, `changelog_uri`, `bug_tracker_uri`,
  `rubygems_mfa_required`).
- The gem ships only `lib/`, `README.md`, `LICENSE.txt` and `CHANGELOG.md` (see `spec.files`).
- A new endpoint = one public method on `Relinkly::API`, a YARD comment, a README line, and a spec.
- Bump `Relinkly::VERSION` and move `Unreleased` entries into a dated CHANGELOG section when releasing.

## Required repo files

| File | Purpose |
|---|---|
| `README.md` | Badges, overview, features, install, usage, architecture, structure, contributing, license, author |
| `LICENSE.txt` | MIT |
| `CONTRIBUTING.md` | Setup, branching, commit style, code style, tests |
| `CODE_OF_CONDUCT.md` | Contributor Covenant v2.1, contact github@rajan.dev |
| `SECURITY.md` | Supported versions, private reporting |
| `CHANGELOG.md` | Keep a Changelog + SemVer. Add entries under `Unreleased` as you go. |
| `.github/PULL_REQUEST_TEMPLATE.md` | Summary, type, checklist |
| `.github/ISSUE_TEMPLATE/` | Bug/feature issue forms |
| `.github/CODEOWNERS` | `* @cdrrazan` |
| `.github/workflows/ci.yml` | Lint + gem build on push/PR (add specs once they load) |
| `.github/dependabot.yml` | Weekly, grouped minor/patch, open-PR limit 5, bundler + GitHub Actions |
| `.editorconfig`, `.gitignore`, `.gitattributes` | Consistent formatting and line endings |
| `.ruby-version` | Pinned runtime |
| `docs/` | `ARCHITECTURE.md`, `CONFIGURATION.md` |

## Definition of done

- [ ] Specs written first (RSpec) and passing
- [ ] `standardrb` clean
- [ ] Public methods/classes documented (YARD)
- [ ] README / `docs/` updated if behaviour or commands changed
- [ ] `CHANGELOG.md` `Unreleased` entry added for user-facing changes
- [ ] Atomic Conventional Commits, no secrets committed
- [ ] CI green

## Never

- Commit secrets or a real Rebrandly API key (including in specs or examples)
- Force-push, or commit directly to the base branch (unless Rajan explicitly says so)
- Mix unrelated changes in one commit
- Add dependencies without asking
- Write placeholder images, fake badges, or invented docs content
- Rename public API methods, accessors or error classes without explicit approval
- Start, stop or restart background processes unless asked
