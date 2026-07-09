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
end
