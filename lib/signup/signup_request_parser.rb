# frozen_string_literal: true

require './lib/request_parser'

class SignupRequestParser < RequestParser
  def parse(request_data)
    request_data = parse_json(request_data)

    errors = []

    errors << 'Missing user key' unless request_data.key?('user')
    errors << 'Username is blank' unless request_data['user']&.key?('username')
    errors << 'Password is blank' unless request_data['user']&.key?('password')

    result = {
      'errors' => errors.map do |error_message|
        {
          'message' => error_message
        }
      end
    }

    # return { 'errors' => [{ 'message' => 'Password is blank' }] } unless request_data['user'].key?('password')
    return result unless errors.empty?

    request_data['user']
  end
end
