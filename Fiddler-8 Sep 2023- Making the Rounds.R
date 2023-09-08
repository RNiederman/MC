# https://thefiddler.substack.com/p/can-you-bob-and-weave

library(dplyr)
library(stringr)


vect2numb <- function(vect) {
  require(dplyr)
  
  vect %>% 
    paste(., collapse = "") %>% 
    as.numeric
}


numb2vect <- function(numb) {
  require(dplyr)
  require(stringr)
  
  numb %>% 
    as.character %>% 
    strsplit(., "") %>% 
    unlist %>% 
    as.numeric
}


numbs <- sample(0:9, 4)
v <- vect2numb(numbs)

i <- 0
match <- FALSE

while (!match) {
  i <- i + 1
  
  temp <- tester
  
  x <- numbs %>% 
    sort(., decreasing = TRUE) %>% 
    paste(., collapse = "") %>% 
    as.numeric
  y <- numbs %>% 
    sort(., decreasing = FALSE) %>% 
    paste(., collapse = "") %>% 
    as.numeric
  
  tester <- x - y
  numbs <- numb2vect(tester) 

  v <- c(v, tester)
  match <- tester == temp
  
}

print(v)

# https://medium.com/illumination/the-legend-of-6174-d29a629b1795
