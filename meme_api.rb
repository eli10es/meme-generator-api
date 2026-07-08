require 'sinatra'
require './lib/memes/generator'
require './lib/memes/meme_request_parser'
require './lib/memes/downloader'
require './lib/memes/captioner'
require './lib/signup/signup_request_parser'

set :public_folder, __dir__ + '/public'

post '/memes' do
  parsed_data = MemeRequestParser.new.parse(request.body.read)

  if parsed_data.key?('errors')
    content_type :json
    halt 400, parsed_data.to_json
  end

  result_url = Generator.new(Downloader.new, Captioner.new).generate(parsed_data['text'], parsed_data['image_url'])
  redirect result_url, 303
end
post '/signup' do
  parsed_data = SignupRequestParser.new.parse(request.body.read)

  if parsed_data.key?('errors')
    content_type :json
    halt 400, parsed_data.to_json
  end


  status 201
end