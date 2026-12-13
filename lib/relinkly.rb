# frozen_string_literal: true

require 'relinkly/version'
require 'relinkly/configuration'
require 'relinkly/api'
require 'relinkly/element'
require 'relinkly/domain'
require 'relinkly/creator'
require 'relinkly/integration'
require 'relinkly/link'
require 'relinkly/workspace'
require 'relinkly/tag'
require 'relinkly/script'

# Main module for the Relinkly Ruby gem
#
# Provides a Ruby wrapper for the Rebrandly API, allowing easy creation and management
# of short links, domains, tags, scripts, and workspaces.
#
# @example Basic usage
#   Relinkly.configure do |config|
#     config.api_key = 'your-api-key'
#   end
#
#   api = Relinkly::API.new
#   link = api.shorten('https://example.com')
#   puts link.short_url
#
# @see Relinkly::VERSION
module Relinkly
  class << self
    attr_accessor :configuration
  end

  # Returns the configured API key
  #
  # @return [String, nil] the API key if configured, nil otherwise
  def self.api_key
    configuration.api_key
  end

  # Returns the configuration instance, creating a new one if it doesn't exist
  #
  # @return [Configuration] the configuration object
  def self.configuration
    @configuration ||= Configuration.new
  end

  # Configures the Relinkly gem with a block
  #
  # @yield [config] the configuration object
  # @yieldparam config [Configuration] the configuration to modify
  # @example
  #   Relinkly.configure do |config|
  #     config.api_key = 'your-api-key'
  #   end
  def self.configure
    yield(configuration)
  end
end

# Monkey-patches the String class with utility methods for Relinkly
class String
  # Converts a string to snake_case
  #
  # Transforms class names, camelCase, and hyphenated strings to snake_case
  # format used by Ruby conventions.
  #
  # @return [String] the string in snake_case format
  # @example
  #   "SomeClassName".relinkly_underscore  # => "some_class_name"
  #   "camelCaseString".relinkly_underscore  # => "camel_case_string"
  def relinkly_underscore
    gsub(/::/, '/')
      .gsub(/([A-Z]+)([A-Z][a-z])/, '\1_\2')
      .gsub(/([a-z\d])([A-Z])/, '\1_\2')
      .tr('-', '_')
      .downcase
  end

  # Converts a string to PascalCase
  #
  # Transforms snake_case or other formats to PascalCase (first letter capitalized).
  #
  # @return [String] the string in PascalCase format
  # @example
  #   "some_class_name".relinkly_camelize  # => "SomeClassName"
  def relinkly_camelize
    split('_').collect(&:capitalize).join
  end

  # Converts a string to camelCase
  #
  # Transforms snake_case or other formats to camelCase (first letter lowercase).
  #
  # @return [String] the string in camelCase format
  # @example
  #   "some_class_name".relinkly_lower_camelize  # => "someClassName"
  def relinkly_lower_camelize
    res = relinkly_camelize
    res[0].downcase + res[1..-1]
  end
end
