# https://thefiddler.substack.com/p/round-round-get-a-round-i-get-a-round

library(magrittr)
library(parallel)
library(furrr)


Fiddler_Rounder <- function(n_numbers=2) {
  require(magrittr)
  
  randos <- runif(n_numbers)
  
  A1 <- randos %>% round %>% sum # Round First, then Sum
  B2 <- randos %>% sum %>% round # Sum First, then Round
  tester <- A1 == B2
  
  return(tester)
}


trials <- 10^6 %>% multiply_by(5)
maxx <- 500

scorecard <- rep(NA,maxx)
scorecard[1] <- 1
test_set <- 2:maxx

worker.cores <- detectCores() %>% subtract(1)

options(future.rng.onMisuse = "ignore")
plan(multisession, workers = worker.cores)

for (n in test_set) {
  run_set <- rep(n, trials)
  mc <- future_map_lgl(run_set, Fiddler_Rounder)
  perc <- sum(mc)/trials
  scorecard[n] <- perc
  sprintf("%d --> %1.2f%%", n, perc*100) %>% print
}

plan(sequential)

sprintf("%1.2f%%", scorecard*100)
# 75%
plot(scorecard)

rm(n, run_set, mc, perc)
rm(worker.cores, maxx, test_set, trials)


# https://thefiddler.substack.com/p/can-you-turn-a-right-triangle-into


library(dplyr)
library(clipr)

excel_df <- data.frame(scorecard) %>% 
  mutate(n_numbers = row_number()) %>% 
  select(n_numbers, scorecard)

write_clip(excel_df)
