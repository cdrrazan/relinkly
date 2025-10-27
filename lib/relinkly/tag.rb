# frozen_string_literal: true

module Relinkly
  # Represents a tag for categorizing links
  #
  # Tags help organize and filter links. Each tag has a name and optional
  # color for visual organization in the dashboard.
  #
  # @example
  #   api = Relinkly::API.new
  #   tags = api.tags
  #   tag = api.tag('tag-id')
  class Tag < Element
    # @return [String] unique identifier for the tag
    attr_accessor :id

    # @return [String] name of the tag
    attr_accessor :name

    # @return [String, nil] color code for the tag (hex format)
    attr_accessor :color
  end
end
