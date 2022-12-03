# https://fivethirtyeight.com/features/can-you-find-the-luckiest-coin/

library(magrittr)
library(pbapply)

as.percent <- function(p, decs = 0, raw = TRUE) {
  frmt <- paste0("%1.", decs, "f%%")
  multi <- ifelse(!raw, 1, 100)
  sprintf(frmt, p * multi)
}

Lucky.Coin <- function(coin.count = 1000000, prob = .5) {
  coins <- coin.count
  while (coins > 1) {
    temp <- rbinom(1, coins, prob)
    coins <- temp
  }
  return(coins)
}

c <- 999999 + 1
p <- 1/2
n <- 999999 + 1

q <- pbreplicate(n, Lucky.Coin(c, p) ) 

q %>% sum %>% divide_by(n) %>% as.percent(3)

rm(c, p)

# https://fivethirtyeight.com/features/can-you-visualize-the-vertex/