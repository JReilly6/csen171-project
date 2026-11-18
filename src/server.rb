require 'sqlite3'

db = SQlite3::Database.new('')
db.results_as_hash = true

db.execute <<-SQL
 CREATE TABLE IF NOT EXISTS users (
   id INTEGER PRIMARY KEY AUTOINCREMENT,
   name TEXT NOT NULL,
   email TEXT UNIQUE NOT NULL,
   created_at DATETIME DEFAULT CURRENT_TIMESTAMP
 );
SQL

# Test

name = 'name'
email = 'name@example.com'

db.execute(
 'INSERT INTO users (name, email) VALUES (?, ?)',
 [name, email]
)

puts "Saved user with ID: #{db.last_insert_row_id}"

db.execute('SELECT * FROM users') do |row|
   puts row
end

db.close
