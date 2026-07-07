# frozen_string_literal: true

require './lib/helpers/fixture_reader'
RSpec.describe 'FixtureReader' do
  describe 'read' do
    let(:fixture_reader) { FixtureReader.new }
    it 'reads a fixture file' do
      result = fixture_reader.read('parser_fixture','valid_meme.json')
      expect(result).to be_a(String)
    end
  end
end
