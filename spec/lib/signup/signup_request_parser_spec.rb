# frozen_string_literal: true

require './lib/signup/signup_request_parser'
require './lib/helpers/fixture_reader'
RSpec.describe 'SignupRequestParser' do
  describe 'parse' do
    let(:request_parser) { SignupRequestParser.new }
    let(:fixture_reader) { FixtureReader.new }

    it 'returns the parsed meme data' do
      result = request_parser.parse(fixture_reader.read('signup_fixture', 'valid_user.json'))
      expect(result).to eq({ 'user' => { 'token' => '9411a3b57f420dc9c09a25bd78ae2851' } })
    end

    it 'returns nil for missing user key' do
      result = request_parser.parse(fixture_reader.read('signup_fixture', 'missing_user_key.json'))
      expect(result).to eq({ 'errors' => [{ 'message' => 'Missing user key' }] })
    end

    it 'returns nil for missing username' do
      result = request_parser.parse(fixture_reader.read('signup_fixture', 'missing_username.json'))
      expect(result).to eq({ 'errors' => [{ 'message' => 'Missing username key' }] })
    end

    it 'returns nil for missing password' do
      result = request_parser.parse(fixture_reader.read('signup_fixture', 'missing_password.json'))
      expect(result).to eq({ 'errors' => [{ 'message' => 'Missing password key' }] })
    end
  end
end
