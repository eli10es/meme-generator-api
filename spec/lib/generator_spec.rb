require './lib/generator'

RSpec.describe 'Generator' do
    let (:generator) { Generator.new }
    describe 'generate' do
        it 'returns a working url for the generated image' do
            # result = generator.generate('test text','https://example.com/test.jpg')
            result = generator.generate('test text','https://images.unsplash.com/photo-1647549831144-09d4c521c1f1')
            expect(result).to eq('http://localhost:4567/photo-1647549831144-09d4c521c1f1-modified.jpg')
        end
    end

    describe 'download' do
        it 'downloads an image from an url' do
            # result = generator.download('https://example.com/test.jpg')
            result = generator.download('https://images.unsplash.com/photo-1647549831144-09d4c521c1f1')
            expect(result).to eq('photo-1647549831144-09d4c521c1f1')
        end
    end

end