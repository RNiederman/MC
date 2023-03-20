# https://fivethirtyeight.com/features/how-fast-can-you-make-the-track/

library(magrittr)
library(dplyr)
library(pbapply)

# 0 is a white marble, 1 is a red marble

bag1 <- c(1 ,0, 0)
bag2 <- c(0, 1, 0)
bag3 <- c(0, 0, 1)
bag4 <- c(0, 0, 0)
bag.set <- list(bag1, bag2, bag3, bag4)


Riddler.Express.Marbles <- function() {
  check.sum <- 1
  
  while (check.sum > 0) {
    draw.bag <- sample(bag.set, 1) %>% 
      unlist %>% 
      sample
    marbles <- draw.bag[1:2]
    check.sum <- sum(marbles)
  }
return(draw.bag[3])
}

n <- 10^6
multi <- 7.5
n <- n * multi
Q <- pbreplicate(n, Riddler.Express.Marbles())

sum(Q) %>% divide_by(n) %>% multiply_by(100) %>% sprintf("%1.2f%%", .)
# 50%

# https://fivethirtyeight.com/features/can-you-stack-the-deck-with-suits/