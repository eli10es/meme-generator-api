require 'open-uri'
require 'openssl'
require 'mini_magick'
class Generator

    def generate(text, image_link)
            image_name = download(image_link)
            File.open("./images/#{image_name}.jpg") do |image|
                image = MiniMagick::Image.open(image)
                image.combine_options do |c|
                    c.gravity "center"
                    c.draw "text 0,200 '#{text}'"
                    c.undercolor "White"
                    c.fill "Black"
                    c.font "Helvetica"
                    c.pointsize "60"
                end
                image.write("./public/#{image_name}-modified.jpg")
            end
            "http://localhost:4567/#{image_name}-modified.jpg"
    end

    def download(image_link)
        result = URI.open(image_link)
        imageInfo = result.read
        File.open("./images/#{result.base_uri.path.split('/').last}.jpg", "wb") do |local_file|
        local_file.write(imageInfo)
        end
        result.base_uri.path.split('/').last
    end
end