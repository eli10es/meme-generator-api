# frozen_string_literal: true

require 'json'

class RequestParser
  def parse(request_data)
    begin
      request_data = JSON.parse(request_data)
    rescue JSON::ParserError
      return nil
    end
    return nil unless request_data.key?('meme')
    return request_data['meme'] if request_data['meme'].key?('text') && request_data['meme'].key?('image_url')

    nil
  end
end
