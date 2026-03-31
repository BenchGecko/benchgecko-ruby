Gem::Specification.new do |spec|
  spec.name          = "benchgecko"
  spec.version       = "0.1.0"
  spec.authors       = ["BenchGecko"]
  spec.email         = ["hello@benchgecko.ai"]

  spec.summary       = "Ruby client for BenchGecko - the data platform for AI model benchmarks, pricing, and agent comparison."
  spec.description   = "BenchGecko is the CoinGecko for AI. This gem provides a Ruby interface for accessing AI model benchmarks, comparing language models, estimating inference costs, and discovering AI agents. Query structured data on 300+ models across 50+ providers with real benchmark scores, latency metrics, and transparent pricing."
  spec.homepage      = "https://benchgecko.ai"
  spec.license       = "MIT"

  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"]    = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/BenchGecko/benchgecko-ruby"
  spec.metadata["changelog_uri"]   = "https://github.com/BenchGecko/benchgecko-ruby/blob/main/CHANGELOG.md"

  spec.files         = Dir["lib/**/*.rb", "README.md", "LICENSE.txt", "CHANGELOG.md"]
  spec.require_paths = ["lib"]
end
