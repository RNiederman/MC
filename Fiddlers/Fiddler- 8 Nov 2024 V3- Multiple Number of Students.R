# https://thefiddler.substack.com/p/where-will-the-sorting-hat-put-you

library(parallel)
library(furrr)
library(tictoc)

houses <- c("G", "R", "H", "S")
preferred_house <- houses[1]

Fiddler_Sorting_Hat <- function(students=10) {

  preferences <- sample(houses, students, replace = TRUE)
  preferences[students] <- preferred_house
  assignments <- rep(NA, students)

  preferred_house -> assignments[1] -> last_house_assignd

  for (s in 2:students) {
    eligble_houses <- setdiff(houses, last_house_assignd)
    pref <- preferences[s]
    assignments[s] <- ifelse(any(eligble_houses == pref), pref, sample(eligble_houses, 1))
    last_house_assignd <- assignments[s]
  }
  
  winner <- assignments[students] == preferred_house
  return(winner)
}


Vector_Slicer <- function(vect, label_set) {
  chunks <- length(label_set)
  sliced_vect <- split(vect, cut(seq_along(vect), chunks, labels = label_set))
  return(sliced_vect)
}


trials <- 10^6
student_set <- 2:25
run_set <- rep(student_set, each = trials)


worker_cores <- detectCores() - 1
options(future.rng.onMisuse = "ignore")
plan(multisession, workers = worker_cores)

tic()
  mc <- future_map_lgl(run_set, Fiddler_Sorting_Hat)
toc()

plan(sequential)

mc_split <- Vector_Slicer(mc, student_set)
win_percs <- lapply(mc_split, mean)

lapply(win_percs, function(m) sprintf("%1.1f%%", m*100))

rm(mc, mc_split)
rm(run_set, worker_cores)
rm(houses, preferred_house)
rm(student_set, trials)

# https://thefiddler.substack.com/p/can-you-figure-out-how-magna-tiles