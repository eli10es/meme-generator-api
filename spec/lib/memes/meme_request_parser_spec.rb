# frozen_string_literal: true

require './lib/memes/meme_request_parser'
require './lib/helpers/fixture_reader'
RSpec.describe 'MemeRequestParser' do
  describe 'parse' do
    let(:request_parser) { MemeRequestParser.new }
    let(:fixture_reader) { FixtureReader.new }

    it 'returns the parsed meme data' do
      result = request_parser.parse(fixture_reader.read('parser_fixture', 'valid_meme.json'))
      expect(result).to eq({ 'text' => 'random-text',
                             'image_url' => 'https://images.unsplash.com/photo-1647549831144-09d4c521c1f1' })
    end

    it 'returns nil for missing meme key' do
      result = request_parser.parse(fixture_reader.read('parser_fixture', 'missing_meme_key.json'))
      expect(result).to eq({ 'errors' => [{ 'message' => 'Missing meme key' }] })
    end

    it 'returns nil for missing text' do
      result = request_parser.parse(fixture_reader.read('parser_fixture', 'missing_text.json'))
      expect(result).to eq({ 'errors' => [{ 'message' => 'Missing text key' }] })
    end

    it 'returns nil for missing image_url' do
      result = request_parser.parse(fixture_reader.read('parser_fixture', 'missing_image_url.json'))
      expect(result).to eq({ 'errors' => [{ 'message' => 'Missing image_url key' }] })
    end
  end
end
