# https://fivethirtyeight.com/features/can-you-make-room-for-goats/

library(dplyr)
library(magrittr)

goats <- 75
g1 <- goats + 1
g2 <- goats + 2
prefs <- sample(goats, replace = TRUE)
tower <- rep(FALSE, goats )
roof <- 0

for (i in 1:goats) {
  p <- prefs[i]
  
  while (p <= goats) {
    test <- tower[p]
    if (!test) {tower[p] <- TRUE; p <- g2} else {p <- p + 1}
  }
  
  if (p == g1) {roof <- roof + 1}
}

sum(tower)
roof
sum(tower) + roof == goats