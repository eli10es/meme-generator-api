# frozen_string_literal: true

require './lib/request_parser'
require './lib/helpers/fixture_reader'
RSpec.describe 'RequestParser' do
  describe 'parse' do
    let(:request_parser) { RequestParser.new }
    let(:fixture_reader) { FixtureReader.new }

    it 'returns the parsed meme data' do
      result = request_parser.parse(fixture_reader.read('valid_meme.json'))
      expect(result).to eq({ 'text' => 'random-text',
                             'image_url' => 'https://images.unsplash.com/photo-1647549831144-09d4c521c1f1' })
    end

    it 'returns nil for invalid data' do
      result = request_parser.parse(fixture_reader.read('invalid_json.json'))
      expect(result).to eq({ 'statusCode' => 400, 'message' => 'Invalid JSON' })
    end

    it 'returns nil for missing meme key' do
      result = request_parser.parse(fixture_reader.read('missing_meme_key.json'))
      expect(result).to eq({ 'statusCode' => 400, 'message' => 'Missing meme key' })
    end

    it 'returns nil for missing text' do
      result = request_parser.parse(fixture_reader.read('missing_text.json'))
      expect(result).to eq({ 'statusCode' => 400, 'message' => 'Missing text key' })
    end

    it 'returns nil for missing image_url' do
      result = request_parser.parse(fixture_reader.read('missing_image_url.json'))
      expect(result).to eq({ 'statusCode' => 400, 'message' => 'Missing image_url key' })
    end
  end
end
