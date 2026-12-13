# frozen_string_literal: true

module Relinkly
  # Represents a workspace in the Rebrandly system
  #
  # Workspaces are organizational containers that allow teams to
  # collaborate on links, with separate domains, links, and teammates.
  #
  # @example
  #   api = Relinkly::API.new
  #   workspaces = api.workspaces
  #   workspace = workspaces.first
  #   puts workspace.name
  class Workspace < Element
    # @return [String] unique identifier for the workspace
    attr_accessor :id

    # @return [String] name of the workspace
    attr_accessor :name

    # @return [String, nil] URL to the workspace avatar image
    # @note Always nil when built from an API response: {Element#initialize}
    #   maps the API's +avatarUrl+ key to +avatar_url=+, which this class
    #   doesn't define.
    attr_accessor :avatarUrl

    # @return [Array<Link>] array of links in this workspace
    attr_accessor :links

    # @return [Array] array of teammates in this workspace
    attr_accessor :teammates

    # @return [Array<Domain>] array of domains associated with this workspace
    attr_accessor :domains

    # @return [String] timestamp when the workspace was created
    attr_accessor :created_at

    # @return [String] timestamp when the workspace was last updated
    attr_accessor :updated_at
  end
end
