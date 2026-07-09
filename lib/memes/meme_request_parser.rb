# frozen_string_literal: true

require './lib/request_parser'

class MemeRequestParser < RequestParser
  def parse(request_data)
    request_data = parse_json(request_data)

    return { 'errors' => [{ 'message' => 'Missing meme key' }] } unless request_data.key?('meme')
    return { 'errors' => [{ 'message' => 'Missing text key' }] } unless request_data['meme'].key?('text')
    return { 'errors' => [{ 'message' => 'Missing image_url key' }] } unless request_data['meme'].key?('image_url')

    request_data['meme']
  end
end
