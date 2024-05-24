xc_deck <- 1:10
deck <- sample(xc_deck)
draw <- deck[1:2] # draw two cards since you can draw 19 max
deck <- deck[-1:-2]

keep_drawing <- TRUE

while (keep_drawing) {
  delta <- 21 - sum(draw)
  max_card <- max(deck)
  keep_drawing <- delta >= max_card
  if (keep_drawing) {
    draw <- c(draw, deck[1])
    deck <- deck[-1]
  }
  
}

print(sum(draw))
print(max_card)

length(draw) + length(deck) == length(xc_deck)
