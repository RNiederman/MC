# https://fivethirtyeight.com/features/can-you-find-the-luckiest-coin/

library(magrittr)

as.percent <- function(p, decs = 0, raw = TRUE) {
  frmt <- paste0("%1.", decs, "f%%")
  multi <- ifelse(!raw, 1, 100)
  sprintf(frmt, p * multi)
}

n1 <- 999999 + 1
multi <- 50
n2 <- n1 * multi
yu <- runif(n2, 0.0, 1.0)
me <- runif(n2, 0.1, 0.8)

wins <- me > yu

wins %>% sum %>% divide_by(n2) %>% as.percent(2)

# https://fivethirtyeight.com/features/can-you-visualize-the-vertex/