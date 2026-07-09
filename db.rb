# frozen_string_literal: true

require 'sqlite3'

db = SQLite3::Database.new 'users.db'

db.execute <<-SQL
  CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username VARCHAR(255) NOT NULL UNIQUE,
    hashed_password VARCHAR(255) NOT NULL,
    token VARCHAR(255)
  );
SQL
