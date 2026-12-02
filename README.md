# csen171-project
Ruby project for CSEN171, Group 6
## How to Run
Open a terminal and navigate to the src folder using cd. Ensure that main.rb, task_manager.rb, and database.rb are all in the same directory.
### Requirements
Ruby 3.0 or newer (required for case/in pattern matching).
SQLite3 Ruby gem.
RubyGems (included with standard Ruby installations).
No compilation is necessary because Ruby is an interpreted language
### macOS
On MacOS run these commands in terminal. After running step 4, make sure that the version for Ruby
is at least 3.0+ since otherwise case/in doesn't work.
1. brew install ruby
2. echo 'export PATH="$(brew --prefix ruby)/bin:$PATH"' >> ~/.zshrc
3. source ~/.zshrc
4. ruby -v
5. gem install sqlite3
6. ruby main.rb
### Windows
1. Navigate to https://rubyinstaller.org/downloads/.
2. Download a Ruby+Devkit installer for your system architecture (typically x64).
3. Run the installer and ensure that "Add Ruby executables to your PATH" is selected.
4. Complete the MSYS2 development toolchain installation when prompted.
5. Open a new Command Prompt or PowerShell window.
6. Navigate to the folder containing the three Ruby files.
7. Run ruby -v to verify that the installed Ruby version is at least 3.0.
8. Run gem install sqlite3 to install the required dependency.
9. Run ruby main.rb to start the program.
### Linux (Ubuntu/Debian)
1. Run the following commands in the terminal. After step 3, ensure that the installed Ruby version is at least 3.0.
2. sudo apt update
3. sudo apt install ruby-full build-essential libsqlite3-dev
4. ruby -v
5. gem install sqlite3 --user-install
6. ruby main.rb
If the package manager installs a Ruby version older than 3.0, install a newer version of Ruby using a version manager such as rbenv.
### Running the Program
Once the program starts, the user can enter the following commands:
| Command | Description |
| -------- | -------- |
| add <task name> | Add a new task to the database. |
| complete <task id> | Mark a task as completed. |
| remove <task id> | Remove a task from the database. |
| list | Display all tasks. |
| help | Display available commands. |
| exit | Terminate the program. |

The SQLite database file (tasks.db) is automatically generated in the current working directory when the program is first executed. Tasks are stored persistently and remain available after the program terminates. No manual database setup or separate database server is required.
