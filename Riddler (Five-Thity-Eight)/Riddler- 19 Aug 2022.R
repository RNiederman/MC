# https://fivethirtyeight.com/features/can-you-find-your-pills/

library(magrittr)
library(pbapply)

Riddler.Pills <- function(dose = 1.5, days = 10) {

  pills <- dose * days

  days2 <- days - 1
  bottle <- rep(1, pills)

  for (d in 1:days2) {
    bottle <- sample(bottle)
  
    draw <- bottle[1:2]
    bottle <- bottle[-1:-2]

    check.sum <- sum(draw)
    if (check.sum < dose) {
      draw <- c(draw, bottle[1])
      bottle <- bottle[-1]
      check.sum <- sum(draw)
    }
  
    put.back <- check.sum - dose
    if (put.back > 0) {bottle <- c(bottle, put.back)}
  }
  
  draw <- bottle[1:2]
  check.sum <- sum(draw)

  tester <- check.sum == dose
  return(tester)
}

n1 <- 10^6
multi <- 5
n2 <- n1 * multi

Q <- pbreplicate(n2, Riddler.Pills(1.5, 10) )

Q %>% sum %>% divide_by(n2) %>% multiply_by(100) %>% sprintf("%1.2f%%", .)

# 79%
# https://fivethirtyeight.com/features/can-you-escape-the-traffic-jam-again/