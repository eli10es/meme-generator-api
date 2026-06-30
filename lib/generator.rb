require 'open-uri'
require 'openssl'
require 'mini_magick'
require './lib/downloader'
require './lib/captioner'
class Generator

    def generate(text, image_link)
            image_name = Downloader.new.download(image_link)
            new_name = Captioner.new.caption(image_name, text)
            "http://localhost:4567/#{new_name}"
    end
end