# https://fivethirtyeight.com/features/is-it-anyones-birthday/

library(dplyr)
library(magrittr)
library(pbapply)

riddler.bdays <- function(people = 40, month = 3) {
  
  m <- 12
  all.months <- 1:m
  bdays <- sample(all.months, people, replace = TRUE)
  tally <- tabulate(bdays, m)

  q1 <- tally[month] == 0
  q2 <- min(tally) == 0

  return(c(q1, q2))
}

n1 <- 10^6
multi <- 25
n2 <- n1 * multi
Q <- pbreplicate(n2, riddler.bdays(40, 3))

Q[1,] %>% sum %>% divide_by(n2) %>% multiply_by(100) %>% sprintf("%1.2f%%", .)
Q[2,] %>% sum %>% divide_by(n2) %>% multiply_by(100) %>% sprintf("%1.2f%%", .)

# 3.08%
# 32.69%

rm(Q)


# https://fivethirtyeight.com/features/can-you-measure-the-mystery-planet/