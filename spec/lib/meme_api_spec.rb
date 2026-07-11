# frozen_string_literal: true

ENV['APP_ENV'] = 'test'

require './meme_api'
require 'rspec'
require 'rack/test'
require './lib/helpers/fixture_reader'
require './lib/user/user_manager'

RSpec.describe 'Meme API' do
  include Rack::Test::Methods
  def app
    Sinatra::Application
  end
  let(:fixture_reader) { FixtureReader.new }
  let(:user_manager) { UserManager.new }

  describe '/memes' do
    context 'when user is logged in' do
      before do
        allow(SecureRandom).to receive(:hex).and_return('test_token')
        user_manager.create('username', 'password')
      end

      it 'redirects to created image' do
        body = fixture_reader.read('parser_fixture', 'valid_meme.json')
        post_memes(body)

        expect(last_response.status).to eq(303)
      end

      it 'returns 400 for missing meme key' do
        body = fixture_reader.read('parser_fixture', 'missing_meme_key.json')

        post_memes(body)
        expect(last_response.status).to eq(400)
      end

      it 'returns 400 for missing image url' do
        body = fixture_reader.read('parser_fixture', 'missing_image_url.json')
        post_memes(body)

        expect(last_response.status).to eq(400)
      end

      it 'returns 400 for missing text' do
        body = fixture_reader.read('parser_fixture', 'missing_text.json')
        post_memes(body)

        expect(last_response.status).to eq(400)
      end

      it 'returns 400 for invalid json' do
        body = fixture_reader.read('parser_fixture', 'invalid_json.json')
        post_memes(body)

        expect(last_response.status).to eq(400)
      end

      it 'returns 400 for empty string' do
        body = '{}'
        post_memes(body)

        expect(last_response.status).to eq(400)
      end
    end

    it 'returns 401 if user is not logged in' do
      body = fixture_reader.read('parser_fixture', 'valid_meme.json')
      post_memes(body)
      expect(last_response.status).to eq(401)
    end
  end

  describe '/signup' do
    it 'returns 400 for invalid json' do
      body = fixture_reader.read('parser_fixture', 'invalid_json.json')
      post_signup(body)
      expect(last_response.status).to eq(400)
    end
    it 'returns 400 for missing username' do
      body = fixture_reader.read('signup_fixture', 'missing_username.json')
      post_signup(body)
      expect(last_response.status).to eq(400)
    end

    it 'returns 400 for missing password' do
      body = fixture_reader.read('signup_fixture', 'missing_password.json')
      post_signup(body)
      expect(last_response.status).to eq(400)
    end

    it 'returns 201 for valid signup' do
      body = fixture_reader.read('signup_fixture', 'valid_user.json')
      post_signup(body)
      expect(last_response.status).to eq(201)
    end

    it 'returns 409 if user already exists' do
      user_manager.create('mr_bean', 'test123')
      body = fixture_reader.read('signup_fixture', 'valid_user.json')
      post_signup(body)
      expect(last_response.status).to eq(409)
    end
  end

  describe '/login' do
    it 'returns 200 for user successfully logged in' do
      user_manager.create('mr_bean', 'test123')
      body = fixture_reader.read('login_fixture', 'valid_user.json')
      post_login(body)
      expect(last_response.status).to eq(200)
    end

    it 'returns 401 for wrong password' do
      body = fixture_reader.read('login_fixture', 'invalid_password.json')
      post_login(body)
      expect(last_response.status).to eq(401)
    end
  end

  private

  def post_memes(body)
    post '/memes', body, { 'CONTENT_TYPE' => 'application/json',
                           'Authorization' => 'Bearer test_token' }
  end

  def post_signup(body)
    post '/signup', body, { 'CONTENT_TYPE' => 'application/json' }
  end

  def post_login(body)
    post '/login', body, { 'CONTENT_TYPE' => 'application/json' }
  end
end
