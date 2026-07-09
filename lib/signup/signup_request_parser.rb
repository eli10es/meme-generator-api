# frozen_string_literal: true

require './lib/request_parser'

class SignupRequestParser < RequestParser
  def parse(request_data)
    request_data = parse_json(request_data)

    return { 'errors' => [{ 'message' => 'Missing user key' }] } unless request_data.key?('user')
    return { 'errors' => [{ 'message' => 'Missing username key' }] } unless request_data['user'].key?('username')
    return { 'errors' => [{ 'message' => 'Missing password key' }] } unless request_data['user'].key?('password')

    request_data['user']
  end
end
