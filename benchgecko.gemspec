Gem::Specification.new do |spec|
  spec.name          = "benchgecko"
  spec.version       = "0.2.0"
  spec.authors       = ["BenchGecko"]
  spec.email         = ["hello@benchgecko.ai"]

  spec.summary       = "The data layer of the AI economy. Every model. Every agent. Everything AI. Tracked."
  spec.description   = "Official Ruby SDK for BenchGecko, the data layer of the AI economy. Query thousands of AI models with cross-provider pricing and daily price history. Track company valuations, funding timelines, and revenue estimates. Pull benchmark scores, agent leaderboards, and a live changelog of every price drop, every launch, every deprecation. If it moved in AI today, it's already on BenchGecko."
  spec.homepage      = "https://benchgecko.ai"
  spec.license       = "MIT"

  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"]    = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/BenchGecko/benchgecko-ruby"
  spec.metadata["changelog_uri"]   = "https://github.com/BenchGecko/benchgecko-ruby/blob/main/CHANGELOG.md"

  spec.files         = Dir["lib/**/*.rb", "README.md", "LICENSE.txt", "CHANGELOG.md"]
  spec.require_paths = ["lib"]
end
