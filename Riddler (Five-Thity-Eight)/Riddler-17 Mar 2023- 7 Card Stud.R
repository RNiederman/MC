# https://fivethirtyeight.com/features/can-you-stack-the-deck-with-suits/
# 7-Card Stud- No Wild Cards

library(magrittr)
library(dplyr)
library(scales)
library(data.table)


Straight_Tester <- function(vect) {
  require(magrittr)
  v0 <- vect %>% unique %>% as.numeric %>% sort
  a <- cumsum(c(1, diff(v0) - 1))
  b <- a[a == 1]
  c <- sum(b)
  d <- c >= 5
  return(d)
}


Hand_Evaluator <- function(card.hand) {
  require(magrittr)
  require(dplyr)
  require(data.table)
  
  tester <- paste(sort(table(card.hand[,1]), decreasing = TRUE), collapse = "")
  tester.5 <- paste(sort(table(card.hand[,2]), decreasing = TRUE), collapse = "") %>% 
    substr(. ,1, 1) %>% 
    as.numeric
  tester.79 <- max(table(card.hand[,1]))
  
  M <- case_when(
    tester.79 >= 5 ~ 9, # 5-of-a-Kind
    all(Straight_Tester(card.hand[,1]), tester.5 >= 5) ~ 8, # Straight Flush
    tester.79 == 4 ~ 7, # 4-of-a-Kind
    tester %like% "33" ~ 6, # Full House
    tester %like% "32" ~ 6, # Full House
    tester.5 >= 5 ~ 5, # Flush
    Straight_Tester(card.hand[,1]) ~ 4, # Straight
    tester %like% "31" ~ 3, # 3-of-a-Kind
    tester %like% "22" ~ 2, # Two Pair
    tester %like% "21" ~ 1, # Pair
    .default = 0) 
  
  return(M)
}


Deck_Builder <- function(card.values = 13, suits = 4) {
  deck_size <- card.values * suits
  suit.names <- as.character(1:suits) 
  the.deck <- matrix(c(rep(as.character(1:card.values), times = suits),
                       rep(suit.names, times = rep(card.values, suits))),
                     nrow = deck_size,
                     dimnames = list(NULL, c("number", "suit")))
  return(data.frame(the.deck))
}

n <- 10^2
cards.dealt <- 7
s <- 4
hand.names <- c( "Pair", "2 Pair", "3 of-a-Kind", "Straight", 
                 "Flush", "Full House", "4 of-a-Kind", "Straight Flush", "5 of-a-Kind")
n.hands <- length(hand.names)
Ace.Face <- c(2:10, "J", "Q", "K","A")

burper <- n / 25

headers <- c("Trial", "Hand Rank", "Hand", "C1", "C2", "C3", "C4", "C5", "C6", "C7")
cols <- length(headers)
Raw.Ledger <- matrix(nrow = n, ncol = cols) %>% 
  set_colnames(headers)

Big.Tester <- FALSE

while (!Big.Tester) {
  deck <- Deck_Builder(13, s)
  for (i in 1:n) { 
    hand <- sample_n(deck, cards.dealt)
    marker <- Hand_Evaluator(hand)
    
    if (marker > 0) {
      vals <- as.numeric(hand[,1])
      hand[,1] <- Ace.Face[vals]
      ledger.hand <- paste(hand[,1], hand[,2], sep = "|")
      Raw.Ledger[i,] <- c(i, marker, hand.names[marker],ledger.hand)
    }
    
    
    if (i %% burper == 0) {
      a <- paste(s, "suits:")
      b <- paste(comma(i), comma(n), sep = " / ") 
      print(paste(a, b))
    }

  }
  
  Ledger <- Raw.Ledger %>% na.omit
  
  temp <- factor(Ledger[,2], levels = 1:8) %>% 
    table
  straights <- temp[4]
  full.houses <- temp[6]
  Big.Tester <- full.houses > straights
  b <- paste("Straights:", straights, "Full-Boats:", full.houses)
  print(paste(a, b))
  print("")
 
  if (!Big.Tester) {
    s <- s + 1
    Raw.Ledger[] <- NA 
  }
}

print(s)

rm(a, b)
rm(burper, cards.dealt)
rm(cols, hand.names,n.hands, Ace.Face)
rm(deck, hand, ledger.hand, vals)
rm(marker)
rm(full.houses, straights)
rm(headers)
rm(i, n)