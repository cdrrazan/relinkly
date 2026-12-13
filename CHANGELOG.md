# Changelog

All notable changes to this project are documented here.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- RubyGems metadata: source code, changelog and bug tracker links; MFA required to publish.
- Standard linter, GitHub Actions CI (lint + gem build) and Dependabot.
- Contributing guide, code of conduct, security policy, issue forms and PR template.

### Changed

- The packaged gem now contains only `lib/`, `README.md`, `LICENSE.txt` and `CHANGELOG.md`.

## [1.1.3] - 2025-01-14

### Added

- `json` (`~> 2.9.1`) declared as a runtime dependency.

## [1.1.2] - 2025-01-14

### Fixed

- `require 'json'` in the API client.
- API methods take `options` as a positional hash again (`api.links(limit: 10)`), instead of the
  `options:` keyword introduced in 1.1.0.

## [1.1.1] - 2025-01-14

### Changed

- Dependencies updated: `httparty ~> 0.22.0`; development dependencies `bundler ~> 2.6.2`,
  `rake ~> 13.2.1`, `rspec ~> 3.13.0`.

## [1.1.0] - 2025-01-14

### Added

- Scripts endpoints: `scripts`, `script`, `script_count`.
- Link endpoints: `delete_links`, `add_tags_link`, `delete_tags_link`, `scripts_link`,
  `add_scripts_link`, `delete_scripts_link`.

### Changed

- API methods take options through an `options:` keyword argument (reverted in 1.1.2).

## [1.0.2] - 2025-01-13

Published to RubyGems; no release notes were recorded.

## [1.0.1] - 2021-01-01

### Added

- Extra Rebrandly endpoints ([GitHub release](https://github.com/cdrrazan/relinkly/releases/tag/v1.0.1)).

## [1.0.0] - 2020-12-31

Published to RubyGems; no release notes were recorded.

## [0.1.0] - 2020-12-30

First release on RubyGems.

[Unreleased]: https://github.com/cdrrazan/relinkly/compare/v1.0.1...HEAD
[1.0.1]: https://github.com/cdrrazan/relinkly/releases/tag/v1.0.1
[0.1.0]: https://github.com/cdrrazan/relinkly/releases/tag/v0.1.0
