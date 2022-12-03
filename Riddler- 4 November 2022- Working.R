# https://fivethirtyeight.com/features/when-will-the-fall-colors-peak/

library(dbplyr)
library(magrittr)
library(lubridate)

Riddler.Tree <- function(season = 90) {
  require(magrittr)
  
  tree <- rep(0, season)
  change <- runif(1, 0, season)
  drop <- runif(1, change, season) %>% subtract(1)
  color <- change:drop %>% round
  tree[color] <- 1
  
  return(tree)
}



season <- 90
starter <- "2022-09-22" %>% yday
ender <- "2022-12-21" %>% yday
season.len <- ender - starter

min.trees <- 500
max.trees <- 25000

forest.size <- sample(min.trees:max.trees, 1)
forest <- replicate(forest.size, Riddler.Tree(season.len))

w.sums <- rowSums(forest) 
percs <- w.sums / forest.size

plot(percs)

max.perc <- max(percs)

# w.sums[1]
# w.sums[season.len]

# https://fivethirtyeight.com/features/can-you-knock-down-the-gates/


