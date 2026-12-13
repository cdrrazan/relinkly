# Configuration

relinkly has one setting and reads no environment variables itself.

| Key | Required | Default | What it does |
|---|---|---|---|
| `api_key` | Yes | `nil` | Your Rebrandly API key, sent as the `apikey` header on every request |

Set it once, before the first request:

```ruby
Relinkly.configure do |config|
  config.api_key = ENV.fetch("REBRANDLY_API_KEY")
end
```

Reading the key from an environment variable (or Rails credentials) keeps it out of your source code.
The variable name is up to you; `REBRANDLY_API_KEY` is only an example.

`Relinkly.api_key` returns the configured key, and `Relinkly.configuration` returns the `Configuration`
instance. The configuration is global to the process, so every `Relinkly::API` instance shares it.

## Per-request options

Anything else is passed per request in the options hash:

| Option | Applies to | What it does |
|---|---|---|
| `workspace:` | any method that takes `options` | Sends the request to that workspace instead of the account's default |
| Rebrandly parameters (`limit:`, `order_by:`, `last:`, `title:`, `domain:` …) | the matching endpoint | Passed through to Rebrandly; `snake_case` keys become `camelCase` |

See the [Rebrandly API docs](https://developers.rebrandly.com/docs) for the parameters each endpoint accepts.
