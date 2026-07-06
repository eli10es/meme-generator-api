# frozen_string_literal: true

require 'json'

class RequestParser
  def parse(request_data)
    begin
      request_data = JSON.parse(request_data)
    rescue JSON::ParserError
      return { 'statusCode' => 400, 'message' => 'Invalid JSON' }
    end
    return { 'statusCode' => 400, 'message' => 'Missing meme key' } unless request_data.key?('meme')
    return { 'statusCode' => 400, 'message' => 'Missing text key' } unless request_data['meme'].key?('text')
    return { 'statusCode' => 400, 'message' => 'Missing image_url key' } unless request_data['meme'].key?('image_url')

    request_data['meme']
  end
end
