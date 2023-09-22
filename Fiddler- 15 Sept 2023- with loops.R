# https://thefiddler.substack.com/p/how-likely-is-a-lopsided-league

library(dplyr)
library(magrittr)
library(scales)

total.divisions <- 6
teams.per.division <- 5
total.teams <- total.divisions * teams.per.division

k <- 0
v1 <- 0
v2 <- rep(0, 5)

trials <- 10^6
multi <- 10
trials <- trials * multi
breaker <- 10^5 * 5

start_time <- Sys.time()
while (k < trials) {
  k <- k + 1
  
  win.percs <- runif(total.teams)
  divs <- split(win.percs, ceiling(seq_along(win.percs) / teams.per.division))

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

  if (k %% breaker == 0) {
    paste(comma(k), comma(trials), sep = " / ") %>% 
      print
  }
  
}  
stop_time <- Sys.time()

v1 %>% divide_by(trials) %>% multiply_by(100) %>% sprintf("%1.4f%%", .)
v2 %>% sum %>% divide_by(trials) %>% multiply_by(100) %>% sprintf("%1.4f%%", .)

barplot(v2)
v2

run_time <- stop_time - start_time
print(run_time)
rm(start_time, stop_time)

# https://thefiddler.substack.com/p/can-you-shape-the-peloton