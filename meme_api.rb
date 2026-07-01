require 'sinatra'
require './lib/generator'
require './lib/request_parser'

set :public_folder, __dir__ + '/public'

post '/memes' do
  parsed_data = RequestParser.new.parse(request.body.read)
  halt 400, 'Invalid meme payload' if parsed_data.nil?

  result_url = Generator.new.generate(parsed_data['text'], parsed_data['image_url'])
  redirect result_url, 303
end
