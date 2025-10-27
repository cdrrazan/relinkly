# frozen_string_literal: true

module Relinkly
  # Configuration class for managing Relinkly settings
  #
  # Holds configuration information such as the API key used for authenticating
  # requests to the Rebrandly API.
  #
  # @example
  #   config = Relinkly::Configuration.new
  #   config.api_key = 'your-api-key'
  class Configuration
    # The API key for authenticating requests
    #
    # @return [String, nil] the API key if set, nil otherwise
    attr_accessor :api_key

    # Initializes a new Configuration instance
    #
    # Sets all configuration values to their defaults (nil for api_key).
    def initialize
      @api_key = nil
    end
  end
end
