# Architecture

relinkly is a thin client: one class sends HTTP requests, and a set of small value objects hold the responses.
There is no caching, retrying or pagination logic; each method maps to one Rebrandly endpoint.

## Components

| Component | File | Role |
|---|---|---|
| `Relinkly` | `lib/relinkly.rb` | Loads every file, exposes `configure`, `configuration` and `api_key` |
| `Relinkly::Configuration` | `lib/relinkly/configuration.rb` | Holds the API key (the only setting) |
| `Relinkly::API` | `lib/relinkly/api.rb` | One public method per endpoint; builds requests, parses responses, raises errors |
| `Relinkly::Element` | `lib/relinkly/element.rb` | Base class that copies API fields onto matching `snake_case` accessors |
| Resource classes | `lib/relinkly/{link,domain,tag,script,workspace,creator,integration}.rb` | `Element` subclasses, one accessor per known API field |
| `String` helpers | `lib/relinkly.rb` | `relinkly_underscore`, `relinkly_camelize`, `relinkly_lower_camelize` (prefixed so they don't clash with ActiveSupport) |
| Errors | `lib/relinkly/api.rb` | `RelinklyError < StandardError`, `RateLimitExceeded < RelinklyError` |

```mermaid
classDiagram
  class Element {
    +initialize(attrs)
    +to_h()
  }
  Element <|-- Link
  Element <|-- Domain
  Element <|-- Tag
  Element <|-- Script
  Element <|-- Workspace
  Element <|-- Creator
  Element <|-- Integration
  Link --> Domain : domain
  Link --> Creator : creator
  Link --> Integration : integration
  API ..> Element : builds
  API ..> Configuration : reads api_key
```

## Request flow

Every public `API` method calls the private `relinkly_request(method, path, options)`:

```mermaid
sequenceDiagram
  participant App
  participant API as Relinkly::API
  participant HTTP as HTTParty
  participant RB as api.rebrandly.com/v1
  App->>API: shorten("https://…", title: "Home", workspace: "ws-id")
  API->>API: camelCase option keys (order_by → orderBy)
  API->>API: headers: Content-type, apikey, workspace (if given)
  API->>HTTP: POST /v1/links, body = options.to_json
  HTTP->>RB: request
  RB-->>HTTP: response
  alt status 200
    HTTP-->>API: JSON body
    API-->>App: Link.new(parsed JSON)
  else rate limited
    API-->>App: raise RateLimitExceeded
  else any other error
    API-->>App: raise RelinklyError(message)
  end
```

Details worth knowing:

- **Options:** keys are converted to `camelCase` symbols before sending. `GET` requests send them as the
  query string, `POST` requests as a JSON body. `DELETE` requests currently send neither.
- **Workspace:** a `workspace:` option is also added as a `workspace` header, which is how Rebrandly selects a
  non-default workspace. It stays in the query/body as well.
- **Errors:** any non-200 status raises. A body with `domain == "usageLimits"` and
  `reason == "rateLimitExceeded"` raises `RateLimitExceeded`; anything else raises `RelinklyError` with
  Rebrandly's `message`.
- **Count endpoints** (`domain_count`, `link_count`, `tag_count`, `script_count`) return the integer
  `count` field, not an object.

## Response mapping

`Element#initialize` takes each key of the response hash, converts it to `snake_case`, and calls the matching
setter only if the class defines it. Unknown or deprecated fields are silently dropped, so new Rebrandly fields
don't break the gem; they're just not exposed until an accessor is added.

`Link` overrides the `domain=`, `creator=` and `integration=` setters so those nested hashes become `Domain`,
`Creator` and `Integration` objects. `Link#favorite` is an alias for `favourite`.

## External integration

The only external service is the [Rebrandly REST API](https://developers.rebrandly.com/docs), v1, at
`https://api.rebrandly.com/v1`, authenticated with the `apikey` header.

## Known issues

- The link tag and script methods (`tags_link`, `add_tags_link`, `delete_tags_link`, `scripts_link`,
  `add_scripts_link`, `delete_scripts_link`) build their paths with a leading slash, which produces
  `…/v1//links/…`.
- `Workspace#avatarUrl` is never set from a response, because the API's `avatarUrl` maps to `avatar_url=`.
