# frozen_string_literal: true

module Relinkly
  # Represents the creator/owner of a link
  #
  # Contains information about the user who created a link or owns an account.
  #
  # @example
  #   api = Relinkly::API.new
  #   account = api.account
  #   puts account.full_name
  class Creator < Element
    # @return [String] unique identifier for the creator
    attr_accessor :id

    # @return [String] full name of the creator
    attr_accessor :full_name

    # @return [String, nil] URL to the creator's avatar image
    attr_accessor :avatar_url

    # @return [String] username of the creator
    attr_accessor :username

    # @return [String] email address of the creator
    attr_accessor :email

    # @return [String] timestamp when the account was created
    attr_accessor :created_at
  end
end
