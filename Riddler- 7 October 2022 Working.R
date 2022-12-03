library(dplyr)
library(magrittr)

sock.pairs <- 14
socks <- 1:sock.pairs %>% as.character %>% rep(2) %>% sample
chair.slots <- 9
chair <- vector("character")
drawer <- vector("character")


for (s in socks) {

  tester <- s %in% chair
  
  if (tester) {
    chair <- chair[chair != s]
    drawer <- c(drawer, s, s)
  }
  else {
    if (length(chair) == chair.slots) {break}
    chair <- c(chair, s)
  }
}

print(length(drawer))
print(chair %>% sort)
print(length(chair))
print(s)
print(tail(drawer, 2))