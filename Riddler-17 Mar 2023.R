# https://fivethirtyeight.com/features/can-you-stack-the-deck-with-suits/
# 5-Card Stud- No Wild Cards

library(magrittr)
library(dplyr)
library(stringr)
library(scales)

#### Functions and Function Varbs ####

Straight_Tester <- function(vect) {
  require(magrittr)
  v0 <- vect %>% unique %>% as.numeric %>% sort
  a <- cumsum(c(1, diff(v0) - 1))
  b <- a[a == 1]
  c <- sum(b)
  d <- c >= 5
  return(d)
}


key <- c("21" = 1,
         "22" = 2,
         "31" = 3,
         "32" = 6,
         "33" = 6,
         "41" = 7,
         "42" = 7,
         "43" = 7,
         "51" = 9,
         "52" = 9,
         "61" = 9,
         "70" = 9)


Hand_Evaluator <- function(card.hand) {
  require(magrittr)
  require(dplyr)
  require(stringr)
  
  tester <- paste(sort(table(card.hand[,1]), decreasing = TRUE), collapse = "") %>% 
    substr(., 1, 2) %>% 
    str_pad(., 2, "right", 0)
  
  M <- key[tester] %>% unname
  
  if (is.na(M)) {
    tester.5 <- paste(sort(table(card.hand[,2]), decreasing = TRUE), collapse = "") %>% 
      substr(., 1, 1) %>% 
      as.numeric
    M <- case_when(
      all(Straight_Tester(card.hand[,1]), tester.5 >= 5) ~ 8, # Straight Flush
      tester.5 >= 5 ~ 5, # Flush
      Straight_Tester(card.hand[,1]) ~ 4, # Straight
      .default = 0)     
  }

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

#### Settings ####

n <- 10^4
cards.dealt <- 5
s <- 4

#### Named Stuff ####

hand.names <- c( "Pair", "2 Pair", "3 of-a-Kind", "Straight", 
                 "Flush", "Full House", "4 of-a-Kind", "Straight Flush", "5 of-a-Kind")
n.hands <- length(hand.names)
Ace.Face <- c(2:10, "J", "Q", "K", "A")
burper <- n / 25

headers <- c("Trial", "Hand Rank", "Hand", paste0("C", 1:cards.dealt))
cols <- length(headers)
Ledger <- matrix(nrow = n, ncol = cols) %>% 
  set_colnames(headers)


#### The Simulation ####

Big.Tester <- FALSE
while (!Big.Tester) {
  deck <- Deck_Builder(13, s)
  for (i in 1:n) { 
    hand <- sample_n(deck, cards.dealt)
    marker <- Hand_Evaluator(hand)
    
    vals <- as.numeric(hand[,1])
    hand[,1] <- Ace.Face[vals]
    ledger.hand <- paste(hand[,1], hand[,2], sep = "|")
    hn <- ifelse(marker > 0, hand.names[marker], "--")
    Ledger[i,] <- c(i, marker, hn,ledger.hand)
  
    if (i %% burper == 0) {
      a <- paste(s, "suits:")
      b <- paste(comma(i), comma(n), sep = " / ") 
      print(paste(a, b))
    }
  }


  rollup <- Ledger %>% 
    data.frame %>% 
    filter(Hand.Rank > 0) %>%
    pull(Hand.Rank) %>% 
    factor(., levels = 1:n.hands) %>% 
    table %>% 
    data.frame %>% 
    mutate(Hand.Name = hand.names) %>% 
    select(Hand.Name, Freq)
  straights <- rollup %>% 
    filter(Hand.Name == hand.names[4]) %>% 
    pull(Freq)
  full.houses <- rollup %>% 
    filter(Hand.Name == hand.names[6]) %>% 
    pull(Freq)
  
  Big.Tester <- full.houses > straights
  b <- paste("Straights:", straights, "Full-Boats:", full.houses)
  stop()
  print(paste(a, b))
  print("")
  if (!Big.Tester) {
    s <- s + 1
    Ledger[] <- NA 
  }
}

print(s)

#### Clean-Up ####

rm(a, b)
rm(burper, cards.dealt)
rm(cols, hand.names, n.hands, Ace.Face)
rm(deck, hand, hn, ledger.hand, marker, vals)
rm(full.houses, straights)
rm(headers)
rm(i, n)
rm(key)