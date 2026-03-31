# BenchGecko Ruby SDK

Official Ruby client for the [BenchGecko](https://benchgecko.ai) API. Query AI model data, benchmark scores, and run side-by-side comparisons from Ruby applications.

BenchGecko tracks every major AI model, benchmark, and provider. This gem wraps the public REST API with idiomatic Ruby patterns, zero external dependencies beyond the standard library, and clean error handling.

## Installation

```bash
gem install benchgecko
```

Or add to your Gemfile:

```ruby
gem "benchgecko"
```

Requires Ruby 2.7 or later.

## Quick Start

```ruby
require "benchgecko"

client = BenchGecko::Client.new

# List all tracked AI models
models = client.models
puts "Tracking #{models.length} models"

# List all benchmarks
benchmarks = client.benchmarks
benchmarks.first(5).each { |b| puts b["name"] }

# Compare two models head-to-head
result = client.compare(["gpt-4o", "claude-opus-4"])
result["models"].each do |m|
  puts "#{m['name']}: #{m['scores']}"
end
```

## API Reference

### `BenchGecko::Client.new(base_url:, timeout:)`

Create a new client instance.

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `base_url` | String | `https://benchgecko.ai` | API base URL |
| `timeout` | Integer | `30` | HTTP timeout in seconds |

### `client.models`

Fetch all AI models tracked by BenchGecko. Returns an array of hashes, each containing model metadata like name, provider, parameter count, pricing, and benchmark scores.

### `client.benchmarks`

Fetch all benchmarks tracked by BenchGecko. Returns an array of hashes with benchmark name, category, and description.

### `client.compare(model_slugs)`

Compare two or more models side by side. Pass an array of model slugs (minimum 2). Returns a hash with per-model scores, pricing, and capability breakdowns.

## Error Handling

API errors raise `BenchGecko::Error` with a message and optional HTTP status code:

```ruby
begin
  models = client.models
rescue BenchGecko::Error => e
  puts "API error (#{e.status_code}): #{e.message}"
end
```

## Data Attribution

Data provided by [BenchGecko](https://benchgecko.ai). Model benchmark scores are sourced from official evaluation suites. Pricing data is updated daily from provider APIs.

## Links

- [BenchGecko](https://benchgecko.ai) - AI model benchmarks, pricing, and rankings
- [API Documentation](https://benchgecko.ai/api-docs)
- [GitHub Repository](https://github.com/BenchGecko/benchgecko-ruby)

## License

MIT
