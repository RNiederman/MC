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


Fiddler.Baseball <- function(total.divisions=6, team.per.division=5) {
  require(dplyr)                           
  
  total.teams <- total.divisions * team.per.division
  
  win.percs <- runif(total.teams)
  divs <- split(win.percs, ceiling(seq_along(win.percs) / team.per.division))
  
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

cores <- detectCores()
cores <- ifelse(cores > 5, 5, cores - 1)

n0 <- n2 %/% cores

registerDoParallel(cores = cores)

Q <- foreach(j = 1:cores, .combine = 'cbind') %dopar% {
    replicate(n0, Fiddler.Baseball(6, 5))} %>% t

stopImplicitCluster()


Q[,1] %>% perc.format(4)
Q20 <- Q[,2] >= 2
Q20 %>% perc.format(4)

hist(Q[,2])

