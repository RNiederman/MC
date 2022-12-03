# https://fivethirtyeight.com/features/can-you-make-room-for-goats/

library(dplyr)
library(magrittr)
library(foreach)
library(doParallel)
library(scales)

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

n1 <- 10**6
multi <- 100
n2 <- n1 * multi

Loops <- 250

while (n2 %% Loops != 0) {
  n2 <- n2 + 1}
n0 <- n2 / Loops

c <- detectCores()
c <- ifelse(c > 5, 5, c - 1)

while (n0 %% c != 0) {
  n0 <- n0 + 1}
n00 <- n0/c

G <- 10
g.set <- 1:G
Q <- rep(0, G)

registerDoParallel(cores = c)

for (k in 1:Loops) {
  Q1 <- foreach(j = 1:c, .combine = 'c') %dopar% {
    replicate(n00, Riddler.Goat.Tower(G) )
  }
  Q2 <- factor(Q1, levels = g.set) %>% table
  Q <- Q + Q2
  
  plot(Q)
  paste(comma(k), comma(Loops), sep = "/") %>% 
    print
}

stopImplicitCluster()

Q
Q[G] %>% divide_by(n2) %>% multiply_by(100) %>% sprintf("%1.3f%%", .)
# 23.577%


if (Clean.Up) {
  rm(Q1, Q2)
  rm(c, Loops, k)
  rm(G, g.set)
  rm(n1, n2, multi, n0, n00)
}

rm(Clean.Up)

# https://fivethirtyeight.com/features/how-high-should-you-climb-up-the-tower/