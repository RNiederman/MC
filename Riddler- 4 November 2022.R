# https://fivethirtyeight.com/features/when-will-the-fall-colors-peak/

library(dbplyr)
library(magrittr)
library(lubridate)
library(pbapply)


Riddler.Tree <- function(season = 90) {
  require(magrittr)
  
  tree <- rep(0, season)
  change <- runif(1, 0, season)
  drop <- runif(1, change, season) %>% subtract(1)
  color <- change:drop %>% round
  tree[color] <- 1
  
  return(tree)
}


Riddler.Peak.Leaves <- function(season.len = 90, forest.min = 100, forest.max = 25000) {
  require(dbplyr)
  require(magrittr)

  forest.size <- sample(forest.min:forest.max, 1)
  forest <- replicate(forest.size, Riddler.Tree(season.len) )
  max.perc <- rowSums(forest) %>% max %>% divide_by(forest.size)
  
  return(max.perc)
}


starter <- "2022-09-22" %>% yday
ender <- "2022-12-21" %>% yday
season.length <- ender - starter


min.trees <- 500
max.trees <- 25000
n <- 5000

Q1 <- pbreplicate(n, Riddler.Peak.Leaves(season.length, min.trees, max.trees) )
Q2 <- mean(Q1)
print(Q2 %>% multiply_by(100) %>% sprintf("%1.2f%%", .) )
# 36.46%

hist(Q1)

rm(starter, ender, season.length)
rm(min.trees, max.trees)

# https://fivethirtyeight.com/features/can-you-knock-down-the-gates/