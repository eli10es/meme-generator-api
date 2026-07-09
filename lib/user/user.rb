# frozen_string_literal: true

class User
  attr_accessor :username, :token

  def initialize(username, token)
    @username = username
    @token = token
  end
end
