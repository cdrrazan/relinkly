# frozen_string_literal: true

require 'httparty'
require 'json'

module Relinkly
  # Custom error class for Relinkly API errors
  class RelinklyError < StandardError; end

  # Error raised when the API rate limit is exceeded
  class RateLimitExceeded < RelinklyError; end

  # Main API client for interacting with the Rebrandly API
  #
  # Provides methods for managing links, domains, tags, scripts, workspaces,
  # and other Rebrandly resources. Handles HTTP requests, error handling,
  # and response parsing.
  #
  # @example Basic usage
  #   api = Relinkly::API.new
  #   link = api.shorten('https://example.com', title: 'My Link')
  #   puts link.short_url
  #
  # @example Working with domains
  #   api = Relinkly::API.new
  #   domains = api.domains
  #   domain = api.domain('domain-id')
  class API
    API_VERSION = 'v1'
    BASE_URL = "https://api.rebrandly.com/#{API_VERSION}"

    # Retrieves the current account information
    #
    # @return [Creator] the account information as a Creator object
    # @raise [RelinklyError] if the API request fails
    def account
      Creator.new(relinkly_request(:get, 'account'))
    end

    # Retrieves all workspaces for the current account
    #
    # @param options [Hash] additional query parameters (e.g., orderBy, limit, last)
    # @return [Array<Workspace>] array of Workspace objects
    # @raise [RelinklyError] if the API request fails
    # @example
    #   api = Relinkly::API.new
    #   workspaces = api.workspaces
    def workspaces(options = {})
      all_workspaces = relinkly_request(:get, 'workspaces', options)
      all_workspaces.map { |workspace| Workspace.new(workspace) }
    end

    # Retrieves all available domains
    #
    # @param options [Hash] additional query parameters (e.g., orderBy, limit, last)
    # @return [Array<Domain>] array of Domain objects
    # @raise [RelinklyError] if the API request fails
    def domains(options = {})
      all_domains = relinkly_request(:get, 'domains', options)
      all_domains.map { |domain| Domain.new(domain) }
    end

    # Retrieves a specific domain by ID
    #
    # @param id [String] the domain ID
    # @return [Domain] the Domain object
    # @raise [RelinklyError] if the API request fails
    def domain(id)
      Domain.new(relinkly_request(:get, "domains/#{id}"))
    end

    # Gets the total count of domains
    #
    # @param _options [Hash] additional query parameters (not typically used)
    # @return [Integer] the total number of domains
    # @raise [RelinklyError] if the API request fails
    def domain_count(_options = {})
      relinkly_request(:get, 'domains/count')['count']
    end

    # Retrieves all tags
    #
    # @param options [Hash] additional query parameters (e.g., orderBy, limit, last)
    # @return [Array<Tag>] array of Tag objects
    # @raise [RelinklyError] if the API request fails
    def tags(options = {})
      all_tags = relinkly_request(:get, 'tags', options)
      all_tags.map { |tag| Tag.new(tag) }
    end

    # Retrieves a specific tag by ID
    #
    # @param id [String] the tag ID
    # @return [Tag] the Tag object
    # @raise [RelinklyError] if the API request fails
    def tag(id)
      Tag.new(relinkly_request(:get, "tags/#{id}"))
    end

    # Gets the total count of tags
    #
    # @param _options [Hash] additional query parameters (not typically used)
    # @return [Integer] the total number of tags
    # @raise [RelinklyError] if the API request fails
    def tag_count(_options = {})
      relinkly_request(:get, 'tags/count')['count']
    end

    # Creates a new tag
    #
    # @param destination [String] the destination URL for the tag (legacy parameter name)
    # @param options [Hash] additional tag attributes (name, color, etc.)
    # @return [Tag] the newly created Tag object
    # @raise [RelinklyError] if the API request fails
    def new_tag(destination, options = {})
      options[:destination] = destination
      Tag.new(relinkly_request(:post, 'tags', options))
    end

    # Updates an existing tag
    #
    # @param id [String] the tag ID
    # @param options [Hash] attributes to update (name, color, etc.)
    # @return [Tag] the updated Tag object
    # @raise [RelinklyError] if the API request fails
    def update_tag(id, options = {})
      Tag.new(relinkly_request(:post, "tags/#{id}", options))
    end

    # Deletes a tag
    #
    # @param id [String] the tag ID
    # @param options [Hash] additional options (not typically used)
    # @return [Tag] the deleted Tag object
    # @raise [RelinklyError] if the API request fails
    def delete_tag(id, options = {})
      Tag.new(relinkly_request(:delete, "tags/#{id}", options))
    end

    # Retrieves all links
    #
    # @param options [Hash] additional query parameters (e.g., orderBy, limit, last, query)
    # @return [Array<Link>] array of Link objects
    # @raise [RelinklyError] if the API request fails
    # @example
    #   api = Relinkly::API.new
    #   links = api.links(limit: 10)
    def links(options = {})
      all_links = relinkly_request(:get, 'links', options)
      all_links.map { |link| Link.new(link) }
    end

    # Retrieves a specific link by ID
    #
    # @param id [String] the link ID
    # @return [Link] the Link object
    # @raise [RelinklyError] if the API request fails
    def link(id)
      Link.new(relinkly_request(:get, "links/#{id}"))
    end

    # Gets the total count of links
    #
    # @param _options [Hash] additional query parameters (not typically used)
    # @return [Integer] the total number of links
    # @raise [RelinklyError] if the API request fails
    def link_count(_options = {})
      relinkly_request(:get, 'links/count')['count']
    end

    # Creates a new short link
    #
    # @param destination [String] the destination URL to shorten
    # @param options [Hash] link attributes (title, slashtag, domain, etc.)
    # @return [Link] the newly created Link object
    # @raise [RelinklyError] if the API request fails
    # @example
    #   api = Relinkly::API.new
    #   link = api.shorten('https://example.com', title: 'My Link', domain: { id: 'domain-id' })
    def shorten(destination, options = {})
      options[:destination] = destination
      Link.new(relinkly_request(:post, 'links', options))
    end

    # Updates an existing link
    #
    # @param id [String] the link ID
    # @param options [Hash] attributes to update (title, destination, etc.)
    # @return [Link] the updated Link object
    # @raise [RelinklyError] if the API request fails
    def update_link(id, options = {})
      Link.new(relinkly_request(:post, "links/#{id}", options))
    end

    # Deletes a specific link
    #
    # @param id [String] the link ID
    # @param options [Hash] additional options (not typically used)
    # @return [Link] the deleted Link object
    # @raise [RelinklyError] if the API request fails
    def delete_link(id, options = {})
      Link.new(relinkly_request(:delete, "links/#{id}", options))
    end

    # Deletes multiple links
    #
    # @param options [Hash] filters to determine which links to delete (e.g., ids array)
    # @return [Link] response object from the delete operation
    # @raise [RelinklyError] if the API request fails
    def delete_links(options = {})
      Link.new(relinkly_request(:delete, 'links', options))
    end

    # Retrieves tags associated with a link
    #
    # @param id [String] the link ID
    # @param options [Hash] additional query parameters (not typically used)
    # @return [Link] the Link object with tags information
    # @raise [RelinklyError] if the API request fails
    def tags_link(id, options = {})
      Link.new(relinkly_request(:get, "/links/#{id}/tags", options))
    end

    # Adds a tag to a link
    #
    # @param id [String] the link ID
    # @param tag [String] the tag ID to add
    # @param options [Hash] additional options (not typically used)
    # @return [Link] the updated Link object
    # @raise [RelinklyError] if the API request fails
    def add_tags_link(id, tag, options = {})
      Link.new(relinkly_request(:post, "/links/#{id}/tags/#{tag}", options))
    end

    # Removes a tag from a link
    #
    # @param id [String] the link ID
    # @param tag [String] the tag ID to remove
    # @param options [Hash] additional options (not typically used)
    # @return [Link] the updated Link object
    # @raise [RelinklyError] if the API request fails
    def delete_tags_link(id, tag, options = {})
      Link.new(relinkly_request(:delete, "/links/#{id}/tags/#{tag}", options))
    end

    # Retrieves scripts associated with a link
    #
    # @param id [String] the link ID
    # @param options [Hash] additional query parameters (not typically used)
    # @return [Link] the Link object with scripts information
    # @raise [RelinklyError] if the API request fails
    def scripts_link(id, options = {})
      Link.new(relinkly_request(:get, "/links/#{id}/scripts", options))
    end

    # Adds a script to a link
    #
    # @param id [String] the link ID
    # @param script [String] the script ID to add
    # @param options [Hash] additional options (not typically used)
    # @return [Link] the updated Link object
    # @raise [RelinklyError] if the API request fails
    def add_scripts_link(id, script, options = {})
      Link.new(relinkly_request(:post, "/links/#{id}/scripts/#{script}", options))
    end

    # Removes a script from a link
    #
    # @param id [String] the link ID
    # @param script [String] the script ID to remove
    # @param options [Hash] additional options (not typically used)
    # @return [Link] the updated Link object
    # @raise [RelinklyError] if the API request fails
    def delete_scripts_link(id, script, options = {})
      Link.new(relinkly_request(:delete, "/links/#{id}/scripts/#{script}", options))
    end

    # Retrieves all scripts
    #
    # @param options [Hash] additional query parameters (e.g., orderBy, limit, last)
    # @return [Array<Script>] array of Script objects
    # @raise [RelinklyError] if the API request fails
    def scripts(options = {})
      all_scripts = relinkly_request(:get, 'scripts', options)
      all_scripts.map { |script| Script.new(script) }
    end

    # Retrieves a specific script by ID
    #
    # @param id [String] the script ID
    # @return [Script] the Script object
    # @raise [RelinklyError] if the API request fails
    def script(id)
      Script.new(relinkly_request(:get, "scripts/#{id}"))
    end

    # Gets the total count of scripts
    #
    # @param _options [Hash] additional query parameters (not typically used)
    # @return [Integer] the total number of scripts
    # @raise [RelinklyError] if the API request fails
    def script_count(_options = {})
      relinkly_request(:get, 'scripts/count')['count']
    end

    private

    # Performs an HTTP request to the Relinkly API
    #
    # @param method [Symbol] the HTTP method (:get, :post, :delete, etc.)
    # @param url [String] the API endpoint path
    # @param options [Hash] request parameters and options
    # @return [Hash, Array] the parsed JSON response from the API
    # @raise [RateLimitExceeded] if the rate limit is exceeded
    # @raise [RelinklyError] if the API request fails
    def relinkly_request(method, url, options = {})
      url = "#{BASE_URL}/#{url}"
      # Convert all hash keys into camel case for Relinkly API
      options = Hash[options.map { |k, v| [k.to_s.relinkly_lower_camelize.to_sym, v] }]
      workspace_id = options[:workspace]

      # Include workspace ID in header if required
      header_with_workspace = workspace_id.nil? ? headers : headers.merge!('workspace' => workspace_id)
      http_attrs = { headers: header_with_workspace }

      case method
      when :get
        http_attrs.merge!(query: options)
      when :post
        http_attrs.merge!(body: options.to_json)
      end

      res = HTTParty.send(method, url, http_attrs)
      if res.code == 200
        JSON.parse(res.body)
      else
        relinkly_error = res.parsed_response
        if relinkly_error['domain'] == 'usageLimits' && relinkly_error['reason'] == 'rateLimitExceeded'
          raise RateLimitExceeded
        else
          raise RelinklyError, relinkly_error['message']
        end
      end
    end

    # Builds the HTTP headers for API requests
    #
    # @return [Hash] hash containing Content-Type and API key headers
    def headers
      {
        'Content-type' => 'application/json',
        'apikey' => Relinkly.api_key
      }
    end
  end
end
