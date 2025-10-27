# frozen_string_literal: true

module Relinkly
  # Represents a script associated with links
  #
  # Scripts can be attached to links to add tracking or analytics functionality,
  # such as custom JavaScript snippets that execute when the link is clicked.
  #
  # @example
  #   api = Relinkly::API.new
  #   scripts = api.scripts
  #   script = api.script('script-id')
  class Script < Element
    # @return [String] unique identifier for the script
    attr_accessor :id

    # @return [String] name of the script
    attr_accessor :name

    # @return [String] URI where the script is located
    attr_accessor :uri
  end
end
