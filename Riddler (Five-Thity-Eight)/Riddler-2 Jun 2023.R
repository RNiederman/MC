# https://fivethirtyeight.com/features/can-you-calculate-the-long-shot/

library(dplyr)
library(magrittr)
library(pbapply)

Monty.Hall <- function(p = 100, roc = -80, prize, guess) {
  require(magrittr)

  doors <- 3
  if (missing(prize) || is.na(prize)) {prize <- sample(doors, 1)}
  if (missing(guess) || is.na(guess)) {guess <- sample(doors, 1)}
  prize <- prize %>% as.character
  guess <- guess %>% as.character

  door.set <- 1:doors %>% as.character
  orig.guess <- guess
  
  winnings <- 0
  
  # Open the 1st Door
  if (guess == prize) {
    winnings <- winnings + p
    p <- 0
  } 
  doors <- doors - 1
  
  # Eval Opening the 2nd Door
  exp.value <- ifelse(orig.guess == "2", p, p/doors) %>% 
    add(roc) %>% 
    add(winnings)
  
  # Open the 2nd Door & possibly the 3rd Door
  while (exp.value > winnings & p > 0) {
    door.set <- setdiff(door.set, guess) # Remove the last guess from the set of doors to open
    winnings <- winnings + roc # Pay $80 to open another door
    guess <- ifelse(orig.guess == "2", prize, sample(door.set, 1)) # guess another door
    if (guess == prize) {
      winnings <- winnings + p
      p <- 0
    } 
    # Eval Opening the 3rd Door
    exp.value = p %>% 
      add(roc) %>% 
      add(winnings)
  }
  
  return(winnings)

}

n <- 10^6
end.set <- c(1, 3)

# complete random placement + guesses
s0 <- pbreplicate(n, Monty.Hall()) 

# Monty random placement, I always pick the middle door
s1 <- pbreplicate(n, Monty.Hall(100, -80, NA, 2)) 

# Monty places randomly, I go end
s2 <- pbreplicate(n, Monty.Hall(100, -80, NA, sample(end.set, 1)))


# I randomly guess, Monty places on end
s3 <- pbreplicate(n, Monty.Hall(100, -80, sample(end.set, 1), NA))                  

# I go random, Monty places in the middle
s4 <- pbreplicate(n, Monty.Hall(100, -80, 2, NA)) 

a0 <- mean(s0)
a1 <- mean(s1)
a2 <- mean(s2)
a3 <- mean(s3)
a4 <- mean(s4)

table(s0)
table(s1)
table(s2)
table(s3)
table(s4)

rm(list = ls(pattern = "^s\\d+"))
rm(end.set)


# If the game is non-repetitive, then Monty should go end & ensure a $20 payout
# If the game is repetitive, then Monty needs to stay random to avoid higher payouts. 
  # If Monty sticks to the center too often, he's paying $100 a pop
  # If Monty goes "Ends Only", a contestant can adapt for a $60 expected value:
    # 1/2 * 100 + 1/2 * 20
# The contestant's dominant strategy is go middle as long as Monty stays random


# https://fivethirtyeight.com/features/can-you-defeat-a-troll-with-your-calculator/