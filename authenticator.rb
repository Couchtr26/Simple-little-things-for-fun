users = [
  { username: "Thomas", password: "password1" },
  { username: "Alice", password: "password2" },
  { username: "Bob", password: "password3" },
  { username: "Eve", password: "password4" },
  { username: "Charlie", password: "password5" }
]

puts "Welcome to the authentication system."
25.times { print "-" }
puts

def authenticate(username, password, users)
  users.each do |user|
    if user[:username] == username && user[:password] == password
      return true
    end
  end
  false
end

attempts = 0
max_attempts = 3

while attempts < max_attempts
  print "Enter username: "
  input_username = gets.chomp
  print "Enter password: "
  input_password = gets.chomp

  if authenticate(input_username, input_password, users)
    puts "Authentication successful. Welcome, #{input_username}!"
    break
  else
    attempts += 1
    puts "Authentication failed. You have #{max_attempts - attempts} attempts left."
  end
end

if attempts == max_attempts
  puts "Maximum login attempts exceeded. Exiting."
end
