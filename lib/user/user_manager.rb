# frozen_string_literal: true

require 'sqlite3'
require 'bcrypt'
require './lib/user/user'
class UserManager
  def initialize
    @db = SQLite3::Database.new 'users.db'
    @db.results_as_hash = true
  end

  def create(username, password)
    token = SecureRandom.hex(32)
    password_hash = BCrypt::Password.create(password).to_s
    user = User.new(username, token)

    if !find(username).nil?
      return { 'errors' => [{ 'message' => 'username already exists' }] }
    else
      insert(username, password_hash, token)
    end
    { 'user' => { 'token' => "#{token}" }}
  end

  def update(username)
    return { 'errors' => [{ 'message' => 'user not found' }] } unless find(username).nil?

    @db.execute("UPDATE users SET token = '#{token}' WHERE username = '#{username}';")

    token
  end

  private

  def find(username)
    @db.execute('select * from users where username=?', username).first
  end

  def insert(username, password, token)
    @db.execute('INSERT INTO users (username, hashed_password,token) VALUES (?, ?, ?)', [username, password, token])
  end
end
