# https://fivethirtyeight.com/features/can-you-salvage-your-rug/

library(dplyr)
library(magrittr)


Cal.Days <- 365
N <- 2
draws <- N * Cal.Days
v <- sample(Cal.Days, draws, replace = TRUE)

rolling.freq <- ave(v, v, FUN = seq_along)
p <- which(rolling.freq == N) %>% min

v2 <- v[1:p]

p
v
table(v2) %>% sort(decreasing = TRUE)

# https://fivethirtyeight.com/features/can-you-make-the-fidget-spinner-go-backwards/