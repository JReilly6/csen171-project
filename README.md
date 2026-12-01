# csen171-project
Ruby project for CSEN171, Group 6
## How to Run
Install the three ruby files and ensure they are in the same folder, then cd into that folder. 
### MacOS:
On MacOS run these commands in terminal. After running step 4, make sure that the version for Ruby
is at least 3.0+ since otherwise case/in doesn't work.
1. brew install ruby
2. echo 'export PATH="$(brew --prefix ruby)/bin:$PATH"' >> ~/.zshrc
3. source ~/.zshrc
4. ruby -v
5. gem install sqlite3
6. ruby main.rb
