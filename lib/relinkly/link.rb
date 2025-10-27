# frozen_string_literal: true

module Relinkly
  # Represents a short link in the Rebrandly system
  #
  # A Link object contains information about a shortened URL including
  # its destination, short URL, analytics data, associated tags and scripts,
  # and related entities like domain and creator.
  #
  # @example
  #   api = Relinkly::API.new
  #   link = api.shorten('https://example.com', title: 'My Link')
  #   puts link.short_url
  #   puts link.destination
  class Link < Element
    # @return [String] unique identifier for the link
    attr_accessor :id

    # @return [String] alternative ID field for the link
    attr_accessor :link_id

    # @return [String] the title of the link
    attr_accessor :title

    # @return [String] the slashtag portion of the short URL
    attr_accessor :slashtag

    # @return [String] the destination URL that the short link points to
    attr_accessor :destination

    # @return [String] timestamp when the link was created
    attr_accessor :created_at

    # @return [String] timestamp when the link was last updated
    attr_accessor :updated_at

    # @return [String] status of the link
    attr_accessor :status

    # @return [Array<Tag>] array of tags associated with this link
    attr_accessor :tags

    # @return [Array<Script>] array of scripts associated with this link
    attr_accessor :scripts

    # @return [Boolean] whether URL parameters should be forwarded
    attr_accessor :forward_parameters

    # @return [Integer] number of times the link has been clicked
    attr_accessor :clicks

    # @return [String] date of the last click
    attr_accessor :last_click_date

    # @return [String] timestamp of the last click
    attr_accessor :last_click_at

    # @return [Boolean] whether the link is publicly accessible
    attr_accessor :is_public

    # @return [String] the complete short URL
    attr_accessor :short_url

    # @return [String] ID of the domain used for this link
    attr_accessor :domain_id

    # @return [String] name of the domain used for this link
    attr_accessor :domain_name

    # @return [Boolean] whether HTTPS is enabled for the short URL
    attr_accessor :https

    # @return [Boolean] whether this link is marked as a favorite
    attr_accessor :favourite

    # Sets up dynamic associations for domain, creator, and integration
    # Creates getter and setter methods that automatically convert
    # hash attributes into their corresponding object types
    %i[domain creator integration].each do |association|
      # Creates the getter methods, e.g., link.domain
      attr_reader association

      # Creates the setter methods, e.g., link.domain = {...}
      # that automatically convert hash attributes to appropriate objects
      define_method("#{association}=") do |attrs|
        attrs ||= {}

        # Retrieve the appropriate class (Domain, Creator, or Integration)
        klass = Relinkly.const_get(association.to_s.relinkly_camelize)

        # Initialize the association object with the provided attributes
        # Example: @domain = Domain.new(attrs)
        instance_variable_set("@#{association}", klass.new(attrs))
      end
    end

    # American spelling alias for favourite
    alias favorite favourite

    # American spelling alias for favourite=
    alias favorite= favourite=
  end
end
