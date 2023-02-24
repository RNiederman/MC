# https://fivethirtyeight.com/features/how-many-rectangles-can-you-make/

library(dplyr)
library(magrittr)


deck <- 1:10 %>% 
  rep(., 4)

words <- 1:3 %>% 
  rep_len(., length.out = 40)  

stopifnot(length(deck) == length(words))

Riddler.Solitaire <- function() {
  deck <- sample(deck)
  tester <- deck == words
  lose <- any(tester)

  return(!lose)
}

n1 <- 10^6
multi <- 25
n2 <- n1*multi

pb <- txtProgressBar(min = 0, max = n2, width = 90, initial = 0, style = 3, char = "=") 
mc <- 0

starter <- Sys.time()
for (m in 1:n2) {

  mc <- mc + Riddler.Solitaire()
  setTxtProgressBar(pb, m)
  
}
stopper <- Sys.time()

close(pb)
rm(pb)

odds <- mc/n2
odds %>% 
  multiply_by(100) %>% 
  sprintf("%1.3f%%", .) %>% 
  print

# 0.831%
# https://fivethirtyeight.com/features/can-you-pack-the-ellipses/

print(stopper - starter)
rm(stopper, starter)

