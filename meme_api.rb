# frozen_string_literal: true

require 'sinatra'
require './lib/memes/generator'
require './lib/memes/meme_request_parser'
require './lib/memes/downloader'
require './lib/memes/captioner'
require './lib/signup/signup_request_parser'
require './lib/user/user_manager'
require 'pry-byebug'

set :public_folder, "#{__dir__}/public"

post '/memes' do
  protected!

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

  user = UserManager.new.create(parsed_data['username'], parsed_data['password'])

  if user.key?('errors')
    content_type :json
    halt 409, user.to_json
  end

  content_type :json
  status 201
  user.to_json
end

post '/login' do
  parsed_data = SignupRequestParser.new.parse(request.body.read)
  if parsed_data.key?('errors')
    content_type :json
    halt 400, parsed_data.to_json
  end

  user = UserManager.new.authenticate(parsed_data['username'], parsed_data['password'])
  if user.key?('errors')
    content_type :json
    halt 401, user.to_json
  end

  content_type :json
  status 200
  user.to_json
end

helpers do
  def protected!
    auth_header = request.env['Authorization']

    if auth_header&.start_with?('Bearer ')
      token = auth_header.split(' ').last
      user = UserManager.new.find_by_token(token)
      puts token
      halt 401, { "errors": [{ "message": 'User is not logged in' }] }.to_json unless user

    else
      halt 401, { "errors": [{ "message": 'User is not logged in' }] }.to_json
    end
  end
end
