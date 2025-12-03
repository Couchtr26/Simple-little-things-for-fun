puts "Deck_of_cards"

deck = [
  "2H", "3H", "4H", "5H", "6H", "7H", "8H", "9H", "10H", "JH", "QH", "KH", "AH",
  "2D", "3D", "4D", "5D", "6D", "7D", "8D", "9D", "10D", "JD", "QD", "KD", "AD",
  "2C", "3C", "4C", "5C", "6C", "7C", "8C", "9C", "10C", "JC", "QC", "KC", "AC",
  "2S", "3S", "4S", "5S", "6S", "7S", "8S", "9S", "10S", "JS", "QS", "KS", "AS"
  ]

puts "The deck has #{deck.length} cards." 

puts "Here are the cards in the deck:"
deck.each do |card|
  puts card
end 

puts "Shuffling the deck..."

shuffled_deck = deck.shuffle    

puts "Here are the cards in the shuffled deck:"
shuffled_deck.each do |card|
  puts card
end

puts "Dealing a hand of 5 cards..."

loop do
  puts "Press Enter to deal your hand."
  input = gets.chomp
  break if input == ""
end

hand = shuffled_deck.shift(5)
if hand.length < 5
  puts "Not enough cards left in the deck to deal a full hand."
  exit 
else
  puts "Your hand of 5 cards is:"
end
hand.each do |card|
  puts card
end

