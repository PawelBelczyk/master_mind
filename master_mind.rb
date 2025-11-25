

CODE_LENGTH = 4
SYMBOLS = %w[1 2 3 4 5 6]
MAX_ATTEMPTS = 10


COLOR = {
  '1' => "\e[31m", #red
  '2' => "\e[32m", #green
  '3' => "\e[34m", #blue
  '4' => "\e[33m", #yellow
  '5' => "\e[33m", #magenta
  '6' => "\e[36m", #cyan
}

RESET = "\e[0m"

def colorize(arr)
  arr.map { |s| COLOR.fetch(s, "") + s + RESET}.join(' ')
end

def generate_secret
  Array.new(CODE_LENGTH) { SYMBOLS.sample}
end

def parse_input(input)
  s = input.strip
  parts = s.include?(' ') ? s.split : s.chars
  return nil unless parts.length == CODE_LENGTH
  return nil unless parts.all? {|p| SYMBOLS.include?(p)}
  parts
end


def hits (guess, secret)
  guess.zip(secret).count {|g,s| g == s}
end


def misplaced (guess, secret)
  total_matches = SYMBOLS.sum do |sym|
    [guess.count(sym), secret.count(sym)].min
  end
  total_matches - hits(guess, secret)
end

def play 
  secret = generate_secret
  # puts "secret: #{secret.join}" #wynik odkomentuj do Debugingu
  puts "Mastermind - choose #{CODE_LENGTH} - digits code, Symbols are : #{SYMBOLS}"
  puts "For example: 1 2 3 4 or 1234"
  puts 
  
  attempt = 0 
  loop do 
    attempt += 1 
    print "Attempt #{attempt}/#{MAX_ATTEMPTS}: "
    input = gets
    unless input 
      puts "\nEnd of input"
      break
    end

    guess = parse_input(input)
    unless guess
      puts "Try again. Bad input"
      attempt -= 1 
      next
    end

    h = hits(guess, secret)
    m = misplaced(guess, secret)

    puts "Your: #{colorize(guess)} => Hits: #{h}, Misplaced: #{m}"
    puts 

    if h == CODE_LENGTH
      puts "You win: #{colorize(secret)}"
      break
    end

    if attempt >= MAX_ATTEMPTS
      puts "You loose. The code is : #{colorize(secret)}"
      break 
    end
  end
end

play


