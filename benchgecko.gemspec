Gem::Specification.new do |s|
  s.name        = "benchgecko"
  s.version     = "0.1.0"
  s.summary     = "Official Ruby SDK for the BenchGecko API"
  s.description = "Query AI model data, benchmark scores, and run side-by-side comparisons. BenchGecko tracks every major AI model, benchmark, and provider."
  s.authors     = ["BenchGecko"]
  s.email       = "hello@benchgecko.ai"
  s.homepage    = "https://benchgecko.ai"
  s.license     = "MIT"
  s.metadata    = {
    "source_code_uri"   => "https://github.com/BenchGecko/benchgecko-ruby",
    "bug_tracker_uri"   => "https://github.com/BenchGecko/benchgecko-ruby/issues",
    "documentation_uri" => "https://benchgecko.ai/api-docs"
  }
  s.files       = ["lib/benchgecko.rb", "README.md", "LICENSE"]
  s.require_paths = ["lib"]
  s.required_ruby_version = ">= 2.7.0"
  s.add_dependency "json", ">= 2.0"
end
