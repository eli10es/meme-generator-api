# frozen_string_literal: true

require './lib/request_parser'
require './lib/helpers/fixture_reader'
RSpec.describe 'RequestParser' do
  describe 'parse' do
    let(:request_parser) { RequestParser.new }
    let(:fixture_reader) { FixtureReader.new }

    it 'returns nil for invalid data' do
      result = request_parser.parse_json(fixture_reader.read('parser_fixture','invalid_json.json'))
      expect(result).to eq({ 'errors' => [{ 'message' => 'Invalid JSON' }]})
    end

  end
end
