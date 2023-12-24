# https://fivethirtyeight.com/features/can-you-find-your-pills/

library(scales)
library(magrittr)
library(foreach)
library(doParallel)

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


loops <- 5000
while (n2 %% loops != 0) {
  n2 <- n2 + 1}

n0 <- n2/loops

cores <- detectCores()
cores <- ifelse(cores > 5, 5, cores - 1)

while (n0 %% cores != 0) {
  n0 <- n0 + 1}

n00 <- n0/cores

registerDoParallel(cores = cores)
Q <- 0

for (i in 1:loops) {
  temp <- foreach(j = 1:cores, .combine = 'c') %dopar% {
    replicate(n00, Riddler.Pills(1.5, 10) ) }
  
  Q <- Q + sum(temp)
  
  Z <- Q %>% divide_by(i * n0) %>% multiply_by(100) %>% sprintf("%1.2f%%", .)

  paste(comma(i), comma(loops), sep = " / ") %>% 
    paste(Z, sep = " --> ") %>% 
    print
}

stopImplicitCluster()

rm(temp, i, Z)
rm(cores, loops)

Q %>% divide_by(n2) %>% multiply_by(100) %>% sprintf("%1.2f%%", .)

# 79%

# rm(n1, n2, multi, n0, n00)

# https://fivethirtyeight.com/features/can-you-escape-the-traffic-jam-again/