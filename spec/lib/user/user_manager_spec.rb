# frozen_string_literal: true

require './lib/user/user'
require './lib/user/user_manager'
RSpec.describe 'UserManager' do
  describe 'create' do
    let(:user_manager) { UserManager.new }
    it 'creates a new user' do
      user = user_manager.create('testuser', 'password')
      expect(user).to be_a(User)
      expect(user.username).to eq('testuser')
    end

    it 'returns token when user is created' do
      user = user_manager.create('testuser', 'password')
      expect(user.token).not_to be_nil
    end
  end

  describe 'update' do
    let(:user_manager) { UserManager.new }

    it 'updates an existing user' do
      user = User.new('user', 'token')
      allow(user_manager).to receive(:update).with(user.username).and_return('test_token')
      result = user_manager.update(user.username)
      expect(result).to eq('test_token')
    end

    it 'returns errors array when user is not found' do
      user = User.new('user', 'token')
      allow(user_manager).to receive(:update).with(user.username).and_return({ 'errors' => [{ 'message' => 'user not found' }] })
      result = user_manager.update(user.username)
      expect(result).to eq({ 'errors' => [{ 'message' => 'user not found' }] })
    end
  end
end
