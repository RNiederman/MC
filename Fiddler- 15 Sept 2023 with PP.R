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
  m <- outer(bottom.teams, best.teams, FUN = ">")
  
  tester1 <- m[1, 2]
  tester2 <- any(m)
  
  return(c(tester1, tester2))
}

n1 <- 10^6
multi <- 10
n2 <- n1 * multi

interations <- 1000
n0 <- n2 %/% interations

ncores <- detectCores()
ncores <- ifelse(ncores > 5, 5, ncores - 1)

start.time <- Sys.time()
registerDoParallel(cores = ncores)

Z <- foreach(j = 1:interations, .combine = 'rbind') %dopar% {
                require(magrittr)               
                replicate(n0, Fiddler.Baseball(6, 5)) %>% t
              }

stopImplicitCluster()
stop.time <- Sys.time()

Z[,1] %>% perc.format(4)
Z[,2] %>% perc.format(4)

run.time <- stop.time - start.time
print(run.time)

rm(n1, multi, n0)
rm(ncores, interations)
rm(start.time, stop.time)

# https://thefiddler.substack.com/p/can-you-shape-the-peloton