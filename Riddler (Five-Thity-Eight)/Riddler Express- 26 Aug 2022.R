# https://fivethirtyeight.com/features/can-you-escape-the-traffic-jam-again/

library(dplyr)
library(magrittr)
library(foreach)
library(doParallel)

Riddler.Game <- function(cards = 10, draws = 5) {
  
  deck <- rep(1, cards)
  deck[1] <- 0
  deck <- sample(deck)
  
  breaker <- which(deck == 0)
  outcome <- ifelse(draws < breaker, draws, 0)
  
  return(outcome)
}

n <- 10^6
ncards <- 10

cores <- detectCores()
cores <- ifelse(cores > 5, 5, cores - 1)

while (n %% cores != 0) {
  n <- n + 1}
n0 <- n/cores

scorecard <- rep(0, ncards)
registerDoParallel(cores = c)

for (d in 1:ncards) {
  Q1 <- foreach(j = 1:cores, .combine = 'c') %dopar% {
    replicate(n0, Riddler.Game(ncards, d) ) }
  Q2 <- mean(Q1)
  scorecard[d] <- Q2
  paste(d, Q2, sep = " --> ") %>% print
}
stopImplicitCluster()

plot(scorecard)

rm(ncards)
rm(n, n0, cores)
rm(d, Q1, Q2)

# Optimal Strategy is to draw N/2 cards. 
# Round up if N is an odd number. 
# Or down, it doesn't really matter
# Average wins is N/4 with this strategy.

# 10 --> 5 --> 2.49751
# 25 --> 13 --> 6.244745
# 40 --> 20 --> 10.00612
# 100 --> 50 --> 25.04765

# https://fivethirtyeight.com/features/the-seventh-battle-for-riddler-nation/