require_relative 'database'

class TaskManager
  def initialize
    init_db
  end

  def add(name)
    db.execute(
      "INSERT INTO tasks (name) VALUES (?)",
      [name]
    )

    puts "Added task #{db.last_insert_row_id}: #{name}"
  end

  def complete(id)
    db.execute(
      "UPDATE tasks SET completed = 1 WHERE id = ?",
      [id]
    )

    if db.changes > 0
      puts "Task #{id} completed."
    else
      puts "Task not found."
    end
  end

  def remove(id)
    db.execute(
      "DELETE FROM tasks WHERE id = ?",
      [id]
    )

    if db.changes > 0
      puts "Task #{id} removed."
    else
      puts "Task not found."
    end
  end

  def list
    tasks = db.execute("SELECT * FROM tasks ORDER BY id")

    if tasks.empty?
      puts "No tasks available."
      return
    end

    tasks.each do |task|
      # Convert string keys to symbols
      task = task.transform_keys(&:to_sym)

      # Hash pattern matching
      case task
      in { id: id, name: name, completed: 1 }
        puts "#{id}. #{name} [Completed]"

      in { id: id, name: name, completed: 0 }
        puts "#{id}. #{name} [Pending]"
      end
    end
  end

  def help
    puts "Available commands:"
    puts "add <task name>"
    puts "complete <task id>"
    puts "remove <task id>"
    puts "list"
    puts "help"
    puts "exit"
  end

  def execute(input)
    tokens = input.split

    # Array pattern matching
    case tokens
    in ["add", first, *rest]
      command = "add"
      arguments = [[first, *rest].join(" ")]

    in ["complete" | "remove" => action, id] if id.match?(/\A\d+\z/)
      command = action
      arguments = [id.to_i]

    in ["list" | "help" => action]
      command = action
      arguments = []

    in ["exit"]
      return false

    else
      puts "Invalid command."
      return true
    end

    # Dynamic method lookup
    if respond_to?(command)
      public_send(command, *arguments)
    end

    return true
  end
end