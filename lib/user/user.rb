# frozen_string_literal: true

class User
  attr_accessor :username, :password ,:token

  def initialize(username:, password:, token:)
    @username = username
    @password = password
    @token = token
  end
end
