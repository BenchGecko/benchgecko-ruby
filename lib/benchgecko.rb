# frozen_string_literal: true

require "net/http"
require "uri"
require "json"

# BenchGecko - Official Ruby SDK for the BenchGecko API.
#
# Query AI model data, benchmark scores, and run side-by-side
# model comparisons programmatically.
#
# @example Basic usage
#   client = BenchGecko::Client.new
#   models = client.models
#   puts "Tracking #{models.length} models"
#
module BenchGecko
  VERSION = "0.1.0"
  DEFAULT_BASE_URL = "https://benchgecko.ai"

  # Error raised when the BenchGecko API returns a non-success response.
  class Error < StandardError
    # @return [Integer, nil] HTTP status code.
    attr_reader :status_code

    def initialize(message, status_code: nil)
      @status_code = status_code
      super(message)
    end
  end

  # Client for the BenchGecko API.
  #
  # Provides methods to query AI models, benchmarks, and perform
  # side-by-side model comparisons.
  class Client
    # Create a new BenchGecko client.
    #
    # @param base_url [String] API base URL.
    # @param timeout [Integer] HTTP timeout in seconds.
    def initialize(base_url: DEFAULT_BASE_URL, timeout: 30)
      @base_url = base_url.chomp("/")
      @timeout = timeout
    end

    # List all AI models tracked by BenchGecko.
    #
    # @return [Array<Hash>] Array of model hashes with metadata,
    #   benchmark scores, and pricing information.
    #
    # @example
    #   models = client.models
    #   models.each { |m| puts m["name"] }
    def models
      request("/api/v1/models")
    end

    # List all benchmarks tracked by BenchGecko.
    #
    # @return [Array<Hash>] Array of benchmark hashes with name,
    #   category, and description.
    #
    # @example
    #   benchmarks = client.benchmarks
    #   benchmarks.each { |b| puts b["name"] }
    def benchmarks
      request("/api/v1/benchmarks")
    end

    # Compare two or more AI models side by side.
    #
    # @param model_slugs [Array<String>] Model slugs to compare (minimum 2).
    # @return [Hash] Comparison result with per-model data.
    # @raise [ArgumentError] if fewer than 2 models provided.
    #
    # @example
    #   result = client.compare(["gpt-4o", "claude-opus-4"])
    #   result["models"].each { |m| puts "#{m['name']}: #{m['scores']}" }
    def compare(model_slugs)
      raise ArgumentError, "At least 2 models are required" if model_slugs.length < 2

      request("/api/v1/compare", models: model_slugs.join(","))
    end

    private

    def request(path, params = {})
      uri = URI("#{@base_url}#{path}")
      uri.query = URI.encode_www_form(params) unless params.empty?

      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = uri.scheme == "https"
      http.open_timeout = @timeout
      http.read_timeout = @timeout

      req = Net::HTTP::Get.new(uri)
      req["User-Agent"] = "benchgecko-ruby/#{VERSION}"
      req["Accept"] = "application/json"

      response = http.request(req)

      unless response.is_a?(Net::HTTPSuccess)
        raise Error.new(
          "API request failed (#{response.code}): #{response.body}",
          status_code: response.code.to_i
        )
      end

      JSON.parse(response.body)
    end
  end
end
