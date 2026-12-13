# relinkly: a Ruby wrapper for the Rebrandly API

[![Gem Version](https://badge.fury.io/rb/relinkly.svg?icon=si%3Arubygems)](https://badge.fury.io/rb/relinkly)
[![CI](https://github.com/cdrrazan/relinkly/actions/workflows/ci.yml/badge.svg)](https://github.com/cdrrazan/relinkly/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE.txt)
[![Ruby](https://img.shields.io/badge/Ruby-3.4-red.svg)](.ruby-version)

Create and manage branded short links from any Ruby or Rails app. **relinkly** wraps the
[Rebrandly API](https://developers.rebrandly.com/docs) so you work with plain Ruby objects (`Link`, `Domain`,
`Tag`, `Script`, `Workspace`) instead of raw HTTP and JSON.

## Contents

- [Features](#features)
- [Installation](#installation)
- [Configuration](#configuration)
- [Usage](#usage)
- [How it works](#how-it-works)
- [Project structure](#project-structure)
- [Development](#development)
- [Contributing](#contributing)
- [License](#license)

## Features

- 🔗 **Links:** shorten, read, update, count and delete short links, one at a time or in bulk
- 🌐 **Domains:** list your branded domains and pick one for new links
- 🏷️ **Tags and scripts:** list them, and attach or detach them on links
- 👥 **Workspaces:** list workspaces and send any request to a non-default workspace
- 🐍 **Ruby-style objects:** API fields arrive in `snake_case` (`link.short_url`), and options you pass in
  `snake_case` are sent to Rebrandly in `camelCase`
- 🚦 **Clear errors:** `Relinkly::RateLimitExceeded` when you hit the rate limit, `Relinkly::RelinklyError`
  (with Rebrandly's message) for everything else

| Dependency | Version |
|---|---|
| Ruby | CI runs on 3.4 |
| [httparty](https://github.com/jnunemaker/httparty) | `~> 0.22.0` |
| [json](https://github.com/ruby/json) | `~> 2.9.1` |

## Installation

Add it to your Gemfile:

```ruby
gem "relinkly"
```

then run:

```bash
bundle install
```

Or install it directly:

```bash
gem install relinkly
```

## Configuration

Get an API key from your Rebrandly dashboard, then configure the gem
once before making requests. In Rails, put this in an initializer such as `config/initializers/relinkly.rb`:

```ruby
Relinkly.configure do |config|
  config.api_key = ENV.fetch("REBRANDLY_API_KEY")
end
```

The API key is the only setting. See [docs/CONFIGURATION.md](docs/CONFIGURATION.md) for details.

## Usage

```ruby
api = Relinkly::API.new
```

### Create a branded short link

```ruby
your_domain = api.domains.first
branded_link = api.shorten(
  "https://google.com",
  domain: your_domain.to_h,
  title: "Google",
  description: "Google Homepage"
)

branded_link.short_url
```

### Use a workspace other than the default

Pass `workspace:` in the options of any request. The domain you use must belong to that workspace.

```ruby
your_domain = api.domains.first
your_workspace_id = api.workspaces.first.id

branded_link = api.shorten(
  "https://google.com",
  domain: your_domain.to_h,
  title: "Google",
  workspace: your_workspace_id
)
```

Find your workspace details at https://app.rebrandly.com/workspaces.

### Handle errors

```ruby
begin
  api.link("missing-id")
rescue Relinkly::RateLimitExceeded
  # back off and retry later
rescue Relinkly::RelinklyError => e
  puts e.message # Rebrandly's error message
end
```

### Available methods

`options` is always an optional hash of Rebrandly query or body parameters (for example `limit:`,
`order_by:`, `workspace:`).

<details>
<summary><strong>Account, workspaces and domains</strong></summary>

```ruby
api.account                          # GET    /v1/account
api.workspaces(options)              # GET    /v1/workspaces
api.domains(options)                 # GET    /v1/domains
api.domain(id)                       # GET    /v1/domains/:id
api.domain_count                     # GET    /v1/domains/count
```

</details>

<details>
<summary><strong>Links</strong></summary>

```ruby
api.links(options)                   # GET    /v1/links
api.link(id)                         # GET    /v1/links/:id
api.link_count                       # GET    /v1/links/count
api.shorten(destination, options)    # POST   /v1/links
api.update_link(id, options)         # POST   /v1/links/:id
api.delete_link(id, options)         # DELETE /v1/links/:id
api.delete_links(options)            # DELETE /v1/links
api.tags_link(id, options)           # GET    /v1/links/:id/tags
api.add_tags_link(id, tag, options)  # POST   /v1/links/:id/tags/:tag
api.delete_tags_link(id, tag, options)       # DELETE /v1/links/:id/tags/:tag
api.scripts_link(id, options)        # GET    /v1/links/:id/scripts
api.add_scripts_link(id, script, options)    # POST   /v1/links/:id/scripts/:script
api.delete_scripts_link(id, script, options) # DELETE /v1/links/:id/scripts/:script
```

</details>

<details>
<summary><strong>Tags</strong></summary>

```ruby
api.tags(options)                    # GET    /v1/tags
api.tag(id)                          # GET    /v1/tags/:id
api.tag_count                        # GET    /v1/tags/count
api.new_tag(destination, options)    # POST   /v1/tags
api.update_tag(id, options)          # POST   /v1/tags/:id
api.delete_tag(id, options)          # DELETE /v1/tags/:id
```

</details>

<details>
<summary><strong>Scripts</strong></summary>

```ruby
api.scripts(options)                 # GET    /v1/scripts
api.script(id)                       # GET    /v1/scripts/:id
api.script_count                     # GET    /v1/scripts/count
```

</details>

Every resource object responds to `to_h`, which is handy for passing a domain into `shorten`.

## How it works

```mermaid
flowchart LR
  App[Your app] -->|Relinkly.configure| Config[Configuration<br/>api_key]
  App -->|api.shorten / api.links ...| API[Relinkly::API]
  API -->|reads api_key| Config
  API -->|HTTParty, JSON| Rebrandly[(api.rebrandly.com/v1)]
  Rebrandly -->|camelCase JSON| API
  API -->|wraps response| Objects[Link · Domain · Tag<br/>Script · Workspace · Creator]
  Objects --> App
```

More detail in [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## Project structure

```text
lib/
├── relinkly.rb              # entry point: configure, api_key, String case helpers
└── relinkly/
    ├── api.rb               # Relinkly::API: every endpoint, HTTP and error handling
    ├── configuration.rb     # holds the API key
    ├── element.rb           # base class: maps API JSON onto Ruby attributes
    ├── link.rb              # Link, with domain/creator/integration associations
    ├── domain.rb, tag.rb, script.rb, workspace.rb, creator.rb, integration.rb
    └── version.rb
spec/                        # RSpec specs
bin/setup, bin/console       # install dependencies, open an IRB session
```

## Development

```bash
gem install bundler -v 2.6.9   # the gemspec pins Bundler ~> 2.6.2
bin/setup                      # bundle install
bin/console                    # IRB with relinkly loaded
bundle exec rspec              # tests
bundle exec standardrb         # lint
gem build relinkly.gemspec     # build the gem
```

## Contributing

Bug reports and pull requests are welcome on [GitHub](https://github.com/cdrrazan/relinkly).
Read [CONTRIBUTING.md](CONTRIBUTING.md) first, and please follow the [code of conduct](CODE_OF_CONDUCT.md).
Report security issues privately as described in [SECURITY.md](SECURITY.md).

Release history lives in [CHANGELOG.md](CHANGELOG.md).

## License

Available as open source under the [MIT License](LICENSE.txt).

## Author

Maintained by **Rajan Bhattarai** ([@cdrrazan](https://github.com/cdrrazan)), building on the original
Rebrandly gem by Andrew Davis.
