# frozen_string_literal: true

# BenchGecko - The CoinGecko for AI
# Data platform for AI model benchmarks, pricing, and agent comparison
# https://benchgecko.ai

module BenchGecko
  VERSION = "0.1.1"

  # Represents an AI model with its benchmark scores, pricing, and metadata.
  class Model
    attr_reader :id, :name, :provider, :parameters, :context_window,
                :input_price, :output_price, :benchmarks, :metadata

    def initialize(attrs = {})
      @id             = attrs[:id] || attrs["id"]
      @name           = attrs[:name] || attrs["name"]
      @provider       = attrs[:provider] || attrs["provider"]
      @parameters     = attrs[:parameters] || attrs["parameters"]
      @context_window = attrs[:context_window] || attrs["context_window"]
      @input_price    = attrs[:input_price] || attrs["input_price"]
      @output_price   = attrs[:output_price] || attrs["output_price"]
      @benchmarks     = attrs[:benchmarks] || attrs["benchmarks"] || {}
      @metadata       = attrs[:metadata] || attrs["metadata"] || {}
    end

    # Cost per million tokens (input + output averaged)
    def cost_per_million
      return nil unless input_price && output_price
      ((input_price + output_price) / 2.0).round(4)
    end

    # Returns the score for a specific benchmark
    def score(benchmark_name)
      benchmarks[benchmark_name.to_s] || benchmarks[benchmark_name.to_sym]
    end

    # Returns a hash summary suitable for comparison tables
    def to_summary
      {
        name: name,
        provider: provider,
        parameters: parameters,
        context_window: context_window,
        cost_per_million: cost_per_million
      }
    end

    def to_s
      "#{name} (#{provider}) - #{parameters}B params"
    end
  end

  # Represents an AI agent with capabilities and scores.
  class Agent
    attr_reader :id, :name, :category, :provider, :models_used,
                :scores, :capabilities, :metadata

    def initialize(attrs = {})
      @id           = attrs[:id] || attrs["id"]
      @name         = attrs[:name] || attrs["name"]
      @category     = attrs[:category] || attrs["category"]
      @provider     = attrs[:provider] || attrs["provider"]
      @models_used  = attrs[:models_used] || attrs["models_used"] || []
      @scores       = attrs[:scores] || attrs["scores"] || {}
      @capabilities = attrs[:capabilities] || attrs["capabilities"] || []
      @metadata     = attrs[:metadata] || attrs["metadata"] || {}
    end

    def supports?(capability)
      capabilities.include?(capability.to_s)
    end

    def to_s
      "#{name} (#{category}) by #{provider}"
    end
  end

  # Benchmark categories tracked by BenchGecko
  BENCHMARK_CATEGORIES = {
    reasoning: {
      name: "Reasoning",
      benchmarks: %w[MMLU MMLU-Pro ARC-Challenge HellaSwag WinoGrande GPQA],
      description: "Logical reasoning, knowledge, and common sense"
    },
    coding: {
      name: "Coding",
      benchmarks: %w[HumanEval MBPP SWE-bench LiveCodeBench BigCodeBench],
      description: "Code generation, debugging, and software engineering"
    },
    math: {
      name: "Mathematics",
      benchmarks: %w[GSM8K MATH AIME AMC Competition-Math],
      description: "Mathematical problem solving from arithmetic to olympiad"
    },
    instruction: {
      name: "Instruction Following",
      benchmarks: %w[IFEval MT-Bench AlpacaEval Chatbot-Arena],
      description: "Following complex instructions and conversational ability"
    },
    safety: {
      name: "Safety",
      benchmarks: %w[TruthfulQA BBQ ToxiGen BOLD],
      description: "Truthfulness, bias, and safety alignment"
    },
    multimodal: {
      name: "Multimodal",
      benchmarks: %w[MMMU MathVista VQAv2 TextVQA DocVQA],
      description: "Vision, document understanding, and cross-modal reasoning"
    },
    multilingual: {
      name: "Multilingual",
      benchmarks: %w[MGSM XL-Sum FLORES],
      description: "Performance across languages and translation"
    },
    long_context: {
      name: "Long Context",
      benchmarks: %w[RULER NIAH InfiniteBench LongBench],
      description: "Retrieval and reasoning over long documents"
    }
  }.freeze

  # Built-in model catalog with real benchmark data and pricing
  MODELS = {
    "gpt-4o" => {
      name: "GPT-4o", provider: "OpenAI", parameters: 200,
      context_window: 128_000, input_price: 2.50, output_price: 10.00,
      benchmarks: { "MMLU" => 88.7, "HumanEval" => 90.2, "GSM8K" => 95.8, "GPQA" => 53.6 }
    },
    "claude-3.5-sonnet" => {
      name: "Claude 3.5 Sonnet", provider: "Anthropic", parameters: nil,
      context_window: 200_000, input_price: 3.00, output_price: 15.00,
      benchmarks: { "MMLU" => 88.7, "HumanEval" => 92.0, "GSM8K" => 96.4, "GPQA" => 59.4 }
    },
    "gemini-2.0-flash" => {
      name: "Gemini 2.0 Flash", provider: "Google", parameters: nil,
      context_window: 1_000_000, input_price: 0.10, output_price: 0.40,
      benchmarks: { "MMLU" => 85.2, "HumanEval" => 84.0, "GSM8K" => 92.1 }
    },
    "llama-3.1-405b" => {
      name: "Llama 3.1 405B", provider: "Meta", parameters: 405,
      context_window: 128_000, input_price: 3.00, output_price: 3.00,
      benchmarks: { "MMLU" => 88.6, "HumanEval" => 89.0, "GSM8K" => 96.8, "GPQA" => 50.7 }
    },
    "mistral-large" => {
      name: "Mistral Large", provider: "Mistral", parameters: 123,
      context_window: 128_000, input_price: 2.00, output_price: 6.00,
      benchmarks: { "MMLU" => 84.0, "HumanEval" => 82.0, "GSM8K" => 91.2 }
    },
    "deepseek-v3" => {
      name: "DeepSeek V3", provider: "DeepSeek", parameters: 671,
      context_window: 128_000, input_price: 0.27, output_price: 1.10,
      benchmarks: { "MMLU" => 87.1, "HumanEval" => 82.6, "GSM8K" => 89.3, "GPQA" => 59.1 }
    }
  }.freeze

  class << self
    # Retrieve a model by its identifier
    #
    #   model = BenchGecko.get_model("gpt-4o")
    #   model.name          #=> "GPT-4o"
    #   model.provider      #=> "OpenAI"
    #   model.score("MMLU") #=> 88.7
    #
    def get_model(model_id)
      data = MODELS[model_id.to_s]
      return nil unless data
      Model.new(data.merge(id: model_id.to_s))
    end

    # List all available model identifiers
    def list_models
      MODELS.keys
    end

    # Compare two models side by side across benchmarks and pricing
    #
    #   result = BenchGecko.compare_models("gpt-4o", "claude-3.5-sonnet")
    #   result[:benchmark_diff]  #=> {"MMLU" => 0.0, "HumanEval" => -1.8, ...}
    #   result[:cheaper]         #=> "gpt-4o"
    #
    def compare_models(model_a_id, model_b_id)
      a = get_model(model_a_id)
      b = get_model(model_b_id)
      return nil unless a && b

      all_benchmarks = (a.benchmarks.keys + b.benchmarks.keys).uniq
      benchmark_diff = {}
      all_benchmarks.each do |bench|
        score_a = a.score(bench)
        score_b = b.score(bench)
        benchmark_diff[bench] = (score_a && score_b) ? (score_a - score_b).round(2) : nil
      end

      cost_a = a.cost_per_million
      cost_b = b.cost_per_million
      cheaper = if cost_a && cost_b
                  cost_a <= cost_b ? model_a_id : model_b_id
                end

      {
        model_a: a.to_summary,
        model_b: b.to_summary,
        benchmark_diff: benchmark_diff,
        cheaper: cheaper,
        cost_ratio: (cost_a && cost_b && cost_b > 0) ? (cost_a / cost_b).round(2) : nil
      }
    end

    # Estimate cost for a given number of tokens
    #
    #   BenchGecko.estimate_cost("gpt-4o", input_tokens: 1_000_000, output_tokens: 500_000)
    #   #=> { input_cost: 2.50, output_cost: 5.00, total: 7.50 }
    #
    def estimate_cost(model_id, input_tokens:, output_tokens: 0)
      model = get_model(model_id)
      return nil unless model&.input_price && model&.output_price

      input_cost  = (model.input_price * input_tokens / 1_000_000.0).round(4)
      output_cost = (model.output_price * output_tokens / 1_000_000.0).round(4)

      {
        model: model.name,
        input_tokens: input_tokens,
        output_tokens: output_tokens,
        input_cost: input_cost,
        output_cost: output_cost,
        total: (input_cost + output_cost).round(4)
      }
    end

    # List all benchmark categories
    def benchmark_categories
      BENCHMARK_CATEGORIES
    end

    # Find models that score above a threshold on a given benchmark
    #
    #   BenchGecko.top_models("MMLU", min_score: 87.0)
    #   #=> [Model, Model, ...]
    #
    def top_models(benchmark, min_score: 0)
      MODELS.filter_map do |id, data|
        score = data[:benchmarks][benchmark]
        next unless score && score >= min_score
        get_model(id)
      end.sort_by { |m| -m.score(benchmark) }
    end

    # Find the cheapest model that meets a minimum score on a benchmark
    #
    #   BenchGecko.cheapest_above("MMLU", 85.0)
    #   #=> Model (Gemini 2.0 Flash)
    #
    def cheapest_above(benchmark, min_score)
      top_models(benchmark, min_score: min_score)
        .select(&:cost_per_million)
        .min_by(&:cost_per_million)
    end
  end
end
