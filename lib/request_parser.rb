# frozen_string_literal: true

require 'json'

class RequestParser
  def parse(request_data)
    begin
      request_data = JSON.parse(request_data)
    rescue JSON::ParserError
      return { 'errors' => [{ 'message' => 'Invalid JSON' }]}
    end
    return { 'errors' => [{ 'message' => 'Missing meme key' }]} unless request_data.key?('meme')
    return { 'errors' => [{ 'message' => 'Missing text key' }]} unless request_data['meme'].key?('text')
    return { 'errors' => [{ 'message' => 'Missing image_url key' }]} unless request_data['meme'].key?('image_url')

    request_data['meme']
  end
end
