# frozen_string_literal: true

require './lib/user/user'
require './lib/user/user_manager'
RSpec.describe 'UserManager' do

  let(:user_manager) { UserManager.new }
  context 'create' do
    let (:username) {'testuser'}
    let (:password) {'password'}

    it 'returns token when user is created' do
      user = user_manager.create(username, password)
      expect(user["user"]["token"]).not_to be_nil
    end

    it 'returns error when user already exists' do
      user_manager.create(username, password)
      user = user_manager.create(username, password)
      expect(user).to eq({ 'errors' => [{ 'message' => 'username already exists' }] })
    end
  end

  context 'hash_bcrypt' do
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

  context 'update' do
    let(:user_manager) { UserManager.new }
    let (:username) {'username'}
    let (:password) {'password'}

    it 'updates an existing user' do

      user_manager.create(username, password)

      allow(SecureRandom).to receive(:hex).and_return('test_token')
      result = user_manager.update(username,password)
      expect(result["user"]["token"]).to eq('test_token')
    end

    it 'returns errors array when user is not found' do
      allow(user_manager).to receive(:find).with(username).and_return(nil)
      result = user_manager.update(username,password)
      expect(result).to eq({ 'errors' => [{ 'message' => 'user not found' }] })
    end
  end
end
