# https://fivethirtyeight.com/features/can-you-calculate-the-long-shot/

library(dplyr)
library(magrittr)
library(pbapply)

Monty.Hall <- function(p = 100, roc = -80, prize, guess) {
  require(dplyr)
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
  exp.value = ifelse(orig.guess == "2", p, p/doors) %>% 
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
    doors <- doors - 1
    exp.value = p/doors %>% 
      add(roc) %>% 
      add(winnings)
  }
  
  return(winnings)

}

n <- 10^6
end.set <- c(1, 3)

# complete Random Placement + Guess
set.seed(42)
s0 <- pbreplicate(n, Monty.Hall()) 

# Monty Random Placement, I always pick Middle Door
set.seed(42)
s1 <- pbreplicate(n, Monty.Hall(100, -80, NA, 2)) 

# Monty places Randomly, I go End
set.seed(42)
s2 <- pbreplicate(n, Monty.Hall(100, -80, NA, sample(end.set, 1)))


# I randomly guess, Monty Places on End
set.seed(42)
s3 <- pbreplicate(n, Monty.Hall(100, -80, sample(end.set, 1), NA))                  

# I go random, Monty Places in the Middle
set.seed(42)
s4 <- pbreplicate(n, Monty.Hall(100, -80, 2, NA)) 

a0 <- mean(s0)
a1 <- mean(s1)
a2 <- mean(s2)
a3 <- mean(s3)
a4 <- mean(s4)

# Monty needs to stay random to avoid higher payouts. 
# IF Monty sticks to the center too often he's paying 
# If Monty goes "Ends Only", contestants can adapt at guarantee a $60 payout 
# 1/2 * 100 + 1/2 * 20
# Contestant Dominant Strategy is no Stay in the Middle as Long as Monty stays Random