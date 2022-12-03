# https://fivethirtyeight.com/features/can-you-build-the-longest-ladder/

library(dplyr)
library(magrittr)
library(foreach)
library(doParallel)


Riddler.Elevator <- function(start.floor = 10, end.floor = 1){
  
  floor <- start.floor
  i <- 0
  
  while (floor != end.floor) {
    i <- i + 1
    set <- end.floor:(floor - 1)
    floor <- sample(set, 1)
  }
  return(i)
}


n <- 999999 + 1
c <- detectCores()
c <- ifelse(c > 5, 5, c - 1)

while (n %% c != 0) {
  n <- n + 1
}
n0 <- n/c

bttm <- 3
tp <- 250
floor.set <- bttm:tp
avg.stops <- vector(mode = "numeric")

registerDoParallel(cores = c)

for (fl in floor.set) {
  Q1 <- foreach(j = 1:c, .combine = 'c') %dopar% {replicate(n0, Riddler.Elevator(fl, 1))}
  Q2 <- mean(Q1)
  avg.stops <- c(avg.stops, Q2)
  paste(fl, tp, sep = " / ") %>% paste(., Q2, sep = " --> ") %>% print
  total.floors <- bttm:fl
  plot(avg.stops ~ total.floors)
}

stopImplicitCluster()
