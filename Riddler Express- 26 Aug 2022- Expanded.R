# https://fivethirtyeight.com/features/can-you-escape-the-traffic-jam-again/

library(dplyr)
library(magrittr)
library(tidyr)
library(foreach)
library(doParallel)

Riddler.Game <- function(cards = 10, draws = 5) {
  
  losing.card <- sample(cards, 1)
  outcome <- ifelse(draws < losing.card, draws, 0)
  
  return(outcome)
}

n <- 10^6
max.cards <- 100
card.set <- 2:max.cards

cores <- detectCores()
cores <- ifelse(cores > 5, 5, cores - 1)

while (n %% cores != 0) {
  n <- n + 1}
n0 <- n/cores

registerDoParallel(cores = c)

headers <- c("cards", "op.draws", "exp.wins")
ledger <- matrix(ncol = 3, nrow = max.cards) %>% 
  set_colnames(headers)

for (ncards in card.set) {
  scorecard <- rep(0, ncards)
  paste("~~~", ncards, "Cards", "~~~") %>% print
  
  for (d in 1:ncards) {
    Q1 <- foreach(j = 1:cores, .combine = 'c') %dopar% {
      replicate(n0, Riddler.Game(ncards, d) ) }
    Q2 <- mean(Q1)
    scorecard[d] <- Q2
    paste(d, Q2, sep = " --> ") %>% print
  }
  mx <- max(scorecard)[1]
  Q3 <- which(scorecard == mx)
  rw <- c(ncards, Q3, mx)

  ledger[ncards,] <- rw
  plot(scorecard)
  print(rw[2:3])
  print("")
}

stopImplicitCluster()

ledger <- ledger %>% 
  data.frame %>% 
  drop_na

rm(n, n0, cores)
rm(Q1, Q2, Q3)
rm(mx, rw)
rm(ncards, d, scorecard)
rm(max.cards, card.set)
rm(headers)

plot(ledger$op.draws~ ledger$cards)
plot(ledger$exp.wins ~ ledger$cards)

# Optimal Strategy is to draw N/2 cards.
# Round up if N is an odd number.
# Or down, it doesn't really matter
# Average wins is N/4 with this strategy.

# https://fivethirtyeight.com/features/the-seventh-battle-for-riddler-nation/