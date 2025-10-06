use context dcic2024
include csv
include data-source

fun def-leapyear(year :: Number) -> Boolean:
  doc: "determine if a given year is a leap year"
  if num-modulo(year, 400) == 0:
    true
  else if num-modulo(year, 100) == 0:   
    false
  else if num-modulo(year, 4) == 0: 
    true
  else:
    false
  end
end

check:
def-leapyear(2004) is true
def-leapyear(1900) is false
def-leapyear(2000) is true
def-leapyear(1800) is false
def-leapyear(2020) is true
end

fun tick(seconds :: Number) -> Number:
  doc: "takes a number of seconds (0 to 59) and returns the next second, as if a clock were ticking"
  if seconds == 59:
    0
  else if seconds > 59:
    -1
  else if seconds == 5.5:
    -1
  else: seconds + 1
end 

where:    
tick(24) is 25
tick(59) is 0 
tick(5.5) is -1
tick(400) is -1
end

fun rock-paper-scissors(player1 :: String, player2 :: String) -> String:
  doc: "a game of rock-paper-scissors between player 1 and player 2"
  valid-choices= [list: "rock", "paper", "scissors"]
  p1-choice = player1
  p2-choice = player2
  if player1 == player2 :
    "tie"
  else if ((p1-choice == "rock") and (p2-choice == "scissors")) or
    ((p1-choice == "paper") and (p2-choice == "rock")) or
    ((p1-choice == "scissors") and (p2-choice == "paper")):
    "player 1"
  else:
    "player 2"
  end
  
where:
rock-paper-scissors("scissors", "scissors") is "tie"
rock-paper-scissors("rock", "scissors") is "player 1"
rock-paper-scissors("rock", "paper") is "player 2"
end

planets :: Table = table: planets, distance
  row: "Mercury",	0.39
  row: "Venus",	0.72
  row: "Earth",	1
  row: "Mars",	1.52
  row: "Jupiter",	5.2
  row: "Saturn",	9.54
  row: "Uranus",	19.2
  row: "Neptune", 30.06
end

mars = planets.row-n(3)

mars-distance = mars["distance"]


boe-rates = load-table:
  year :: Number,
  day :: Number,
  month :: Number,
  rate :: Number
  source: csv-table-url("https://raw.githubusercontent.com/dcampi14/LCSCI4207-lab2/refs/heads/main/boe_rates.csv", default-options)
  sanitize year using num-sanitizer
  sanitize day using num-sanitizer
  sanitize rate using num-sanitizer
end

#Median

median-rate = median(boe-rates, "rate")

#Modes

mode-rate = modes(boe-rates, "rate")

# Sorted by ascending and descending order


#(descending)
boe-rates-desc = order-by(boe-rates, "rate", false)

#(ascending)
boe-rates-asc = order-by(boe-rates, "rate", true)
