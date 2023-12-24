# https://fivethirtyeight.com/features/can-you-make-room-for-goats/

library(dplyr)
library(magrittr)
library(foreach)
library(doParallel)


Clean.Up <- TRUE

Riddler.Goat.Tower <- function(goats = 10) {

  g2 <- goats + 1
  prefs <- sample(goats, replace = TRUE)
  tower <- rep(FALSE, goats)

  for (i in 1:goats) {
    p <- prefs[i]
  
    while (p <= goats) {
      test <- tower[p]
      if (!test) {tower[p] <- TRUE; p <- g2} else {p <- p + 1}
    }
  }

return(sum(tower))

}

n <- 10^6

c <- detectCores()
c <- ifelse(c > 5, 5, c - 1)

while (n %% c != 0) {
  n <- n + 1}
n0 <- n/c

max.goats <- 100
goat.set <- 1:max.goats

V <- vector()

registerDoParallel(cores = c)

for (G in goat.set) {
  Q0 <- foreach(j = 1:c, .combine = 'c') %dopar% {
    replicate(n0, Riddler.Goat.Tower(G) )
  }

  Q1 <- which(Q0 == G) %>% length %>% divide_by(n)

  V <- c(V, Q1)
  
  plot(V)
  
  paste(G, sprintf("%1.2f%%", Q1 * 100), sep = " --> ") %>% print
}

stopImplicitCluster()

goat.df <- data.frame(goat.set, V) %>% 
  mutate(Perc = sprintf("%1.2f%%", V * 100 ) )

write.csv(goat.df, "C:/Dev/Python Projects/MC/Goat Riddler.csv", row.names = FALSE)

if (Clean.Up) {
  rm(Q0, Q1)
  rm(G, max.goats, goat.set)
  rm(n, c, n0)
}

rm(Clean.Up)

# https://fivethirtyeight.com/features/how-high-should-you-climb-up-the-tower/
