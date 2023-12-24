# https://fivethirtyeight.com/features/can-you-make-it-to-2023/

library(magrittr)
library(pbapply)

Riddler.Gift.Exchange <- function(people=20) {
  require(magrittr)
  
  gifters <- LETTERS[1:people]
  
  i <- 0
  
  while (length(gifters) > 0) {
    i <- i + 1
    draw <- sample(gifters)

    pile1 <- ifelse(gifters != draw, paste0(gifters, draw), paste0("|", gifters, "|"))
    pile2 <- ifelse(gifters != draw, paste0(draw, gifters), paste0(">", draw, "<"))

    matches <- intersect(pile1, pile2) %>% 
      strsplit(., "") %>% 
      unlist %>% 
      unique

    gifters <- setdiff(gifters, matches)
  }

return(i)
}

n <- 10^6
q <- pbreplicate(n, Riddler.Gift.Exchange(20) )

summary(q)

# Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
# 3.00   16.00   19.00   20.01   24.00   72.00 

hist(q)