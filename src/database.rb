require 'sqlite3'

def db
  @db ||= begin
    conn = SQLite3::Database.new('tasks.db')
    conn.results_as_hash = true
    conn
  end
end

def init_db
  db.execute <<-SQL
    CREATE TABLE IF NOT EXISTS tasks (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      completed INTEGER NOT NULL DEFAULT 0,
      created_at DATETIME DEFAULT CURRENT_TIMESTAMP
    );
  SQL
end