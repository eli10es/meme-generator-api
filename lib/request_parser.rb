# frozen_string_literal: true

require 'json'

class RequestParser

  def parse_json(request_data)
    begin
      request_data = JSON.parse(request_data)
    rescue JSON::ParserError
      return { 'errors' => [{ 'message' => 'Invalid JSON' }]}
    end
  end
  def parse(request_data)
    raise NotImplementedError, "#{self.class} must implement the 'parse' method."
  end
end
