# frozen_string_literal: true

module Relinkly
  # Represents an integration associated with a link
  #
  # Integrations connect Rebrandly links to third-party services like
  # Google Analytics, Facebook Pixel, etc.
  #
  # @example
  #   link = api.link('link-id')
  #   puts link.integration.name
  class Integration < Element
    # @return [String] the integration service identifier
    attr_accessor :link

    # @return [String] name of the integration
    attr_accessor :name

    # @return [String] ID of the link this integration is associated with
    attr_accessor :link_id
  end
end
