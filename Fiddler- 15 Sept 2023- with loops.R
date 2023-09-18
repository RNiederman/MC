# https://thefiddler.substack.com/p/how-likely-is-a-lopsided-league

library(dplyr)
library(magrittr)

total.divisions <- 6
team.per.division <- 5
total.teams <- total.divisions * team.per.division

k <- 0
v1 <- 0
v2 <- rep(0, 5)

runs <- 10^6
multi <- 5
runs <- runs * multi

while (k < runs) {
  k <- k + 1
  
  win.percs <- runif(total.teams)
  divs <- split(win.percs, ceiling(seq_along(win.percs) / team.per.division))

  bottom.teams <- lapply(divs, min) %>% unname %>% unlist
  best.teams <- lapply(divs, max) %>% unname %>% unlist
  
  bottom.east <- bottom.teams[1]
  best.central <- best.teams[2]
  a <- bottom.east > best.central
  
  b <- 0
  for (lo in bottom.teams) {
    g <- lo > best.teams
    b <- b + any(g)
  }
  
  v1 <- v1 + a
  v2[b] <- v2[b] + 1
}  


v1 %>% divide_by(runs) %>% multiply_by(100) %>% sprintf("%1.4f%%", .)
v2[-1] %>% sum %>% divide_by(runs) %>% multiply_by(100) %>% sprintf("%1.4f%%", .)
