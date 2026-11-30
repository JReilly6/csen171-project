require_relative 'task_manager'

manager = TaskManager.new

puts "Student Task Manager"
puts "Type 'help' to view available commands."

loop do
  print "> "
  input = gets

  break if input.nil?
  break unless manager.execute(input.strip)
end

puts "Goodbye!"