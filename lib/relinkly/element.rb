# frozen_string_literal: true

module Relinkly
  # Base class for mapping Relinkly API objects to Ruby objects
  #
  # Provides common functionality for all Relinkly resource classes like Link,
  # Domain, Tag, etc. Handles conversion between API response format (camelCase)
  # and Ruby conventions (snake_case).
  #
  # @abstract Subclass and implement the specific attributes for each resource type
  class Element
    # Initializes a new Element with attributes from the API response
    #
    # Converts camelCase keys from the API to snake_case Ruby conventions
    # and only sets attributes that exist as accessors, allowing graceful
    # handling of deprecated API fields.
    #
    # @param attrs [Hash] hash of attributes from the API response
    # @example
    #   element = Link.new({ id: '123', shortUrl: 'http://...' })
    #   element.id       # => '123'
    #   element.short_url # => 'http://...'
    def initialize(attrs = {})
      # Only set attributes that have corresponding accessor methods
      # This allows us to ignore deprecated API attributes gracefully
      attrs.each do |k, v|
        method_name = "#{k.relinkly_underscore}="
        send(method_name, v) if respond_to?(method_name)
      end
    end

    # Converts the element to a hash
    #
    # Returns a hash representation of all instance variables, removing
    # the @ prefix from variable names.
    #
    # @return [Hash] hash representation of the element
    # @example
    #   link = Link.new({ id: '123', title: 'My Link' })
    #   link.to_h  # => { id: '123', title: 'My Link' }
    def to_h
      Hash[
        *instance_variables.map do |variable|
          name = variable[1..-1].to_sym # Drop the @ sign at the front
          [name.to_sym, instance_variable_get(variable)]
        end.flatten
      ]
    end
  end
end
