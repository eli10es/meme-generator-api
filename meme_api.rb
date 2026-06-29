require 'sinatra'
require './lib/generator'

set :public_folder, __dir__ + '/public'

get '/' do
  'Hello world!'
end

get '/hello/:name' do
  # matches "GET /hello/foo" and "GET /hello/bar"
  # params['name'] is 'foo' or 'bar'
  "Hello #{params['name']}!"
end

post '/memes' do
  body = request.body.read
  data = JSON.parse(body)
  text = data['meme']['text']
  image_url = data['meme']['image_url']
  puts "Received text: #{text}, image_url: #{image_url}"
  generator = Generator.new
  result_url = generator.generate(text, image_url)
  content_type :json
  { url: result_url }.to_json
end