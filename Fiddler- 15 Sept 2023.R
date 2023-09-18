# https://thefiddler.substack.com/p/how-likely-is-a-lopsided-league
library(dplyr)
library(magrittr)
library(pbapply)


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
  
  total.teams <- total.teams <- total.divisions * team.per.division
  
  win.percs <- runif(total.teams)
  divs <- split(win.percs, ceiling(seq_along(win.percs) / team.per.division))
  
  bottom.teams <- lapply(divs, min) %>% unname %>% unlist
  best.teams <- lapply(divs, max) %>% unname %>% unlist
  
  # Let the Enigma League East division be 1 
  # Let the Enigma League Central division be 2
  bottom.east <- bottom.teams[1] %>% unname
  best.central <- best.teams[2] %>% unname
  
  b <- 0
  for (lo in bottom.teams) {
    g <- lo > best.teams
    b <- b + sum(g)
  }
  
  tester1 <- bottom.east > best.central
  tester2 <- b >= 2

  return(c(tester1, tester2))
}


n1 <- 10^6
multi <- 25
n2 <- n1 * multi

Q <- pbreplicate(n2, Fiddler.Baseball(30, 6)) %>% t
Q[,1] %>% perc.format(4)
Q[,2] %>% perc.format(4)
