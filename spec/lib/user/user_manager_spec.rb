# frozen_string_literal: true

require './lib/user/user'
require './lib/user/user_manager'
RSpec.describe 'UserManager' do
  let(:user_manager) { UserManager.new }

  describe 'create' do
    let(:username) { 'testuser' }
    let(:password) { 'password' }

    it 'returns token when user is created' do
      user = user_manager.create(username, password)
      expect(user['user']['token']).not_to be_nil
    end

    it 'returns error when user already exists' do
      user_manager.create(username, password)
      user = user_manager.create(username, password)
      expect(user).to eq({ 'errors' => [{ 'message' => 'username already exists' }] })
    end
  end

  describe 'hash_bcrypt' do
    let(:plain_password) { 'password' }
    it 'hashed password' do
      result = user_manager.hash_bcrypt(plain_password)
      expect(result).not_to eq(plain_password)
    end

    it 'hashes differently twice' do
      result1 = user_manager.hash_bcrypt(plain_password)
      result2 = user_manager.hash_bcrypt(plain_password)

      expect(result1).not_to eq(result2)
    end
  end

  describe 'authenticate' do
    let(:username) { 'username' }
    let(:password) { 'password' }

    it 'authenticate an existing user' do
      user_manager.create(username, password)

      allow(SecureRandom).to receive(:hex).and_return('test_token')
      result = user_manager.authenticate(username, password)
      expect(result['user']['token']).to eq('test_token')
    end

    it 'returns errors array when user is not found' do
      allow(user_manager).to receive(:find_by_username).with(username).and_return(nil)
      result = user_manager.authenticate(username, password)
      expect(result).to eq({ 'errors' => [{ 'message' => 'user not found' }] })
    end
  end

  describe '#find_by_token' do
    let(:token) { 'test_token' }

    it 'returns nil when user is not found' do
      result = user_manager.find_by_token(token)
      expect(result).to eq(nil)
    end

    context 'when user is found' do
      before do
        allow(SecureRandom).to receive(:hex).and_return('test_token')
        user_manager.create('username', 'password')
      end

      it 'returns user' do
        result = user_manager.find_by_token(token)
        expect(result).not_to be nil
      end
    end
  end
end
