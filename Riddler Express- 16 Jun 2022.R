# https://fivethirtyeight.com/features/can-you-solve-middle-square-madness/
library(pbapply)


run.start <- function(v, run.len) {
  rle.v <- rle(v)
  lengths.v <- rle.v$lengths
  filter.lengths.v <- lengths.v[lengths.v >= run.len]
  first.v <- filter.lengths.v[1]
  positions.v <- which(lengths.v == first.v)
  run.start <- min(positions.v)
  return(run.start)
}

Riddler.Express.16Jun <- function(Big.N=999) {

  coin.flips <- sample(2, Big.N, replace = TRUE)
  die.throws <- sample(6, Big.N, replace = TRUE)

  CF <- run.start(coin.flips, 3)
  DT <- run.start(die.throws, 2)

  winner <- NA
  if (CF < DT) {winner <- 2} # coins have 2 sides
  if (DT < CF) {winner <- 6} # most dice have 6 sides

  return(c(CF, DT, winner))
}

n <- 10^6
z <- pbreplicate(n, Riddler.Express.16Jun(100))
z <- t(z)

# coin flips
sprintf("%1.2f", mean(z[,1])) # 4

# die throws
sprintf("%1.2f", mean(z[,2])) # 6

# Who will Win more Often?
table(z[,3])

# Check the max values
print(max(z[,1]))
print(max(z[,2]))
