# https://thefiddler.substack.com/p/how-likely-is-a-lopsided-league

library(dplyr)
library(magrittr)
library(foreach)
library(doParallel)

perc.format <- function(vect, decimal.places=2) {
  require(magrittr)
  
  n <- length(vect)
  spformat <- paste0("%1.", decimal.places, "f%%")
  
  vect %>% 
    sum %>% 
    divide_by(n) %>% 
    multiply_by(100) %>% 
    sprintf(spformat, .)
}


Fiddler.Baseball <- function(total.divisions=6, teams.per.division=5) {
  require(dplyr)                           
  
  total.teams <- total.divisions * teams.per.division
  
  win.percs <- runif(total.teams)
  divs <- split(win.percs, ceiling(seq_along(win.percs) / teams.per.division))
  
  bottom.teams <- lapply(divs, min) %>% unname %>% unlist
  best.teams <- lapply(divs, max) %>% unname %>% unlist
  
  # Let the Enigma League East division be 4 
  # Let the Enigma League Central division be 5
  bottom.east <- bottom.teams[4]
  best.central <- best.teams[5]
  tester1 <- bottom.east > best.central
  
  b <- 0
  for (lo in bottom.teams) {
    g <- lo > best.teams
    b <- b + any(g)
  }
  
  return(c(tester1, b))
}

n1 <- 10^6
multi <- 25
n2 <- n1 * multi

interations <- 1000
n0 <- n2 %/% interations

ncores <- detectCores()
ncores <- ifelse(ncores > 5, 5, ncores - 1)

start_time <- Sys.time()
registerDoParallel(cores = ncores)

Z <- foreach(j = 1:interations, .combine = 'rbind') %dopar% {
                require(magrittr)               
                replicate(n0, Fiddler.Baseball(6, 5)) %>% t
              }

stopImplicitCluster()
stop_time <- Sys.time()

Z[,1] %>% perc.format(4)
Z20 <- Z[,2] >= 2
Z20 %>% perc.format(4)

hist(Z[,2])

run_time <- stop_time - start_time
print(run_time)

rm(ncores, interations)
rm(start_time, stop_time)

# https://thefiddler.substack.com/p/can-you-shape-the-peloton