# https://thefiddler.substack.com/p/can-you-even-the-odds

library(magrittr)
library(parallel)
library(furrr)
library(future)
library(tictoc)


die <- 1:6


Fiddler_Dice_Game <- function(winner=5) {
  require(magrittr)
  stopper <- FALSE
  
  while (!stopper) {
    rolls <- sample(die, 4, replace = TRUE)
    stopper <- any(rolls == winner)
  }
  
  marker <- which(rolls == winner) %>% min
  our_rolls <- c(1, 4)
  we_win <- marker %in% our_rolls
  
  return(we_win) 
}


n <- 10^6 %>% multiply_by(25)
test_set <- rep(5, n)

worker_cores <- detectCores()
worker_cores <- min(worker_cores, 5) 

tic()
  options(future.rng.onMisuse = "ignore")
  plan(multisession, workers = worker_cores)
    mc <- future_map_lgl(test_set, Fiddler_Dice_Game)
  plan(sequential)
toc()


win_perc <- sum(mc)/n
sprintf("%1.2f%%", win_perc*100)
# 50.82%
rm(mc, test_set, worker_cores)

# https://thefiddler.substack.com/p/can-you-hack-the-olympics