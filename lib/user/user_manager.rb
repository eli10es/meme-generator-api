# frozen_string_literal: true

require 'sqlite3'
require 'bcrypt'
require './lib/user/user'
require 'securerandom'
class UserManager
  def initialize
    @db = SQLite3::Database.new 'users.db'
    @db.results_as_hash = true
  end

  def create(username, password)
    token = SecureRandom.hex(32)
    password_hash = hash_bcrypt(password)

    user = User.new(username,password_hash, token)

    return { 'errors' => [{ 'message' => 'username already exists' }] } unless find_by_username(user.username).nil?

    insert(username, password_hash, token)

    { 'user' => { 'token' => "#{token}" } }
  end

  def update(username, password)
    user = find_by_username(username)

    return { 'errors' => [{ 'message' => 'user not found' }] } if user.nil? == true

    if BCrypt::Password.new(user['hashed_password']) != password
      return { 'errors' => [{ 'message' => 'wrong password or username' }] }
    end

    token = SecureRandom.hex(32)
    @db.execute("UPDATE users SET token = '#{token}' WHERE username = '#{username}';")
    { 'user' => { 'token' => "#{token}" } }
  end

  def hash_bcrypt(password)
    BCrypt::Password.create(password).to_s
  end

  def find_by_username(username)
    @db.execute('select * from users where username=?', username).first
  end

  def find_by_token(token)
    @db.execute('select * from users where token=?', token).first
  end

  def insert(username, password, token)
    @db.execute('INSERT INTO users (username, hashed_password,token) VALUES (?, ?, ?)', [username, password, token])
  end
end
