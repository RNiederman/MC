library(magrittr)
library(pbapply)

Craps.Sicherman <- function(wager = 1) {
  
  D1 <- c(1, 2, 2, 3, 3, 4)
  D2 <- c(1, 3, 4, 5, 6, 8)
  ## <- c( 1,  2,  3,  4,  5,  6, 7,  8,  9,  10, 11, 12)
  M1 <- c(NA, -1, -1, NA, NA, NA, 1, NA, NA,  NA,  1, -1)
  S <- NA
  k <- NA
  roll <- c(sample(D1, 1), sample(D2, 1))
  marker <- sum(roll)
  check1 <- M1[marker]
  if (is.na(check1))
  {
    M2 <- rep(0, 12)
    M2[7] <- (-1)
    M2[marker] <- 1
    check2 <- 0
    k <- 0
    while (check2 == 0)
    {
      k <- k + 1
      roll2 <- c(sample(D1, 1), sample(D2, 1))
      S <- sum(roll2)
      check2 <- M2[S]
    }
  }
  check3 <- ifelse(is.na(check1), check2, check1)
  outcome <- c(check3, check3*(-1))*wager
  if (marker == 12) {outcome[2] <- 0}
  return(c(roll, marker, S, k, outcome))
}

as.currency <- function(n, dp = 0, curr_sign = "$") {
  neg <- ifelse(n < 0 ,"-", "")
  nn <- formatC(abs(n), digits = dp, big.mark = ",", format = "f")
  paste0(neg, curr_sign, nn) }

n <- 10^6
ledger <- pbreplicate(n, Craps.Sicherman()) %>% 
  t %>% 
  set_colnames( c("d1","d2", "opening_roll", "final_roll", "rolls", "pass", "do not pass") )

# Pass Bet Results
sum(ledger[,6]) %>% as.currency
table(ledger[,6]) %>% multiply_by(100/n) %>% sprintf("%1.2f%%", .)

# Do not Pass Bet Results
sum(ledger[,7]) %>% as.currency
table(ledger[,7]) %>% multiply_by(100/n) %>% sprintf("%1.2f%%", .)

hist(ledger[,3], breaks = seq(from = 0, to = 12, by = 1))
