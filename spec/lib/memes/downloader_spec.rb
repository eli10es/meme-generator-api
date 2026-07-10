# frozen_string_literal: true

require './lib/memes/downloader'

RSpec.describe 'Downloader' do
  describe 'download' do
    let(:downloader) { Downloader.new }
    it 'downloads an image' do
      result = downloader.download('https://images.unsplash.com/photo-1647549831144-09d4c521c1f1')
      expect(result).to eq('photo-1647549831144-09d4c521c1f1')
    end
  end
end
