# frozen_string_literal: true

module Relinkly
  # Represents a domain in the Rebrandly system
  #
  # A Domain object contains information about a domain that can be used
  # for creating short links. Domains can be owned by the user or available
  # as public options from Rebrandly.
  #
  # @example
  #   api = Relinkly::API.new
  #   domains = api.domains
  #   domain = domains.first
  #   puts domain.full_name
  class Domain < Element
    # @return [String] unique identifier for the domain
    attr_accessor :id

    # @return [String] reference identifier for the domain
    attr_accessor :ref

    # @return [String] the full domain name
    attr_accessor :full_name

    # @return [String] the top-level domain (e.g., 'com', 'org')
    attr_accessor :top_level_domain

    # @return [Integer] domain level or tier
    attr_accessor :level

    # @return [String] timestamp when the domain was added
    attr_accessor :created_at

    # @return [String] timestamp when the domain was last updated
    attr_accessor :updated_at

    # @return [String, nil] custom homepage URL if configured
    attr_accessor :custom_homepage

    # @return [String] ID of the domain owner
    attr_accessor :owner_id

    # @return [String] type classification of the domain
    attr_accessor :type

    # @return [Array] list of subdomains under this domain
    attr_accessor :subdomains

    # @return [Boolean] whether the domain is managed by Rebrandly
    attr_accessor :managed

    # @return [String] current status of the domain
    attr_accessor :status

    # @return [Boolean] whether HTTPS is supported for this domain
    attr_accessor :https

    # @return [Boolean] whether the domain is currently active
    attr_accessor :active
  end
end
