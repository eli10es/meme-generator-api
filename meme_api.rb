require 'sinatra'
require './lib/generator'
require './lib/request_parser'
require './lib/downloader'
require './lib/captioner'

set :public_folder, __dir__ + '/public'

post '/memes' do
  parsed_data = RequestParser.new.parse(request.body.read)

  if parsed_data.key?('statusCode')
    content_type :json
    halt parsed_data['statusCode'], { 'message' => parsed_data['message'] }.to_json
  end

  result_url = Generator.new(Downloader.new, Captioner.new).generate(parsed_data['text'], parsed_data['image_url'])
  redirect result_url, 303
end
