# https://fivethirtyeight.com/features/can-you-solve-middle-square-madness/

library(pbapply)


flipper <- function(sides, matches) {
  a <- sample(sides, 1, replace = TRUE)
  s <- 1
  i <- 1
  while (s < matches) {
    i <- i + 1
    b <- sample(sides, 1, replace = TRUE)
    s <- ifelse(b == a, s + 1, 1)
    a <- b
  }
  return(i)
}


Riddler.Express.16Jun <- function() {

  CF <- flipper(2, 3)
  DT <- flipper(6, 2)

  winner <- NA
  if (CF < DT) {winner <- 2} # coins have 2 sides
  if (DT < CF) {winner <- 6} # most dice have 6 sides

  return(c(CF, DT, winner))
}

n <- 10^6
z <- pbreplicate(n, Riddler.Express.16Jun())
z <- t(z)

# coin flips
sprintf("%1.2f", mean(z[,1])) # 7

# die throws
sprintf("%1.2f", mean(z[,2])) # 7

# Who will Win more Often?
table(z[,3])
# The die toss wins more frequently

# Check the min & max values
print(min(z[,1]))
print(min(z[,2]))


print(max(z[,1]))
print(max(z[,2]))

# https://fivethirtyeight.com/features/the-final-battle-for-riddler-nation/