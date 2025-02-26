# https://thefiddler.substack.com/p/can-you-win-at-rock-paper-scissors
# https://www.youtube.com/watch?v=x5Q6-wMx-K8

library(parallel)
library(furrr)
library(tictoc)

# R - Rock
# P - Paper
# S - Scissors
# Z - Lizard
# K - Spock

key <- cbind(
    c("S", "P", "R", "Z", "K"), # Element
    c("P", "R", "Z", "K", "S"), # Defeats
    c("Z", "K", "S", "P", "R")  # Also Defeats
)
elements <- key[,1]
valid_combos <- c(2, 3)


RPSLS <- function(players=3) {
  
  win <- FALSE
  
  throw <- sample(elements, players, replace = TRUE)
  unique_elements <- length(unique(throw))
  loop_it <- any(unique_elements == valid_combos)
  
  if (loop_it) {
    player_set <- 1:length(throw) 
    for (p in player_set) {
      us <- throw[p]
      them <- throw[-p]
      rw <- which(elements == us)
      defeats <- key[rw, 2:3]
      remain <- setdiff(them, defeats)
      win <- length(remain) == 0
      if (win) {break}
    }
  }
  return(win)
}


trials <- 10^7
worker_cores <- detectCores() - 1

tic.clearlog()

options(future.rng.onMisuse = "ignore")
plan(multisession, workers = worker_cores)

# 3 Players
tic(msg = "3 Players")
  mc_3 <- future_map_lgl(1:trials, ~RPSLS(3))
toc(log = TRUE)
win_perc_3 <- sum(mc_3)/trials
rm(mc_3)

# 4 Players
tic(msg = "4 Players")
  mc_4 <- future_map_lgl(1:trials, ~RPSLS(4))
toc(log = TRUE)
win_perc_4 <- sum(mc_4)/trials
rm(mc_4)

# 5 Players
tic(msg = "5 Players")
  mc_5 <- future_map_lgl(1:trials, ~RPSLS(5))
toc(log = TRUE)

plan(sequential)

win_perc_5 <- sum(mc_5)/trials
rm(mc_5, worker_cores)

sprintf("%1.2f%%", win_perc_3*100)
# 48%

sprintf("%1.2f%%", win_perc_4*100)
# 25.6%

sprintf("%1.2f%%", win_perc_5*100)
# 12.8%

time_log <- tic.log(format = TRUE)
print(time_log)

# https://thefiddler.substack.com/p/how-many-dice-can-you-roll-the-same