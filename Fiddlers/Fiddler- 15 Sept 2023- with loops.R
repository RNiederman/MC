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
breaker <- 250000

start.time <- Sys.time()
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
    sb <- paste(comma(k), comma(trials), sep = " / ")
    u1 <- v1 %>% divide_by(k) %>% multiply_by(100) %>% sprintf("%1.4f%%", .)
    u2 <- v2 %>% sum %>% divide_by(k) %>% multiply_by(100) %>% sprintf("%1.4f%%", .)
    cat(sb, "\n", paste(u1, u2, sep = " | "))
    cat("\n")
  }
}  
stop.time <- Sys.time()

v1 %>% divide_by(trials) %>% multiply_by(100) %>% sprintf("%1.4f%%", .)
v2 %>% sum %>% divide_by(trials) %>% multiply_by(100) %>% sprintf("%1.4f%%", .)

barplot(v2)
v2

run.time <- stop.time - start.time
print(run.time)

rm(sb, u1, u2)
rm(start.time, stop.time)

# https://thefiddler.substack.com/p/can-you-shape-the-peloton
