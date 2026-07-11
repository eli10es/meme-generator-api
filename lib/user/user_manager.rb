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
    return { 'errors' => [{ 'message' => 'username already exists' }] } unless find_by_username(username).nil?

    user = User.new(
      username: username,
      password: hash_bcrypt(password),
      token: SecureRandom.hex(32)
    )

    insert(user)

    { 'user' => { 'token' => "#{user.token}" } }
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

  def insert(user)
    @db.execute('INSERT INTO users (username, hashed_password,token) VALUES (?, ?, ?)', [user.username, user.password, user.token])
  end
end
