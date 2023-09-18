# https://thefiddler.substack.com/p/how-likely-is-a-lopsided-league
library(dplyr)
library(data.table)

total.divisions <- 6
team.per.division <- 5
total.teams <- total.divisions * team.per.division

tester1 <- FALSE
tester2 <- FALSE
tester8 <- c(tester1, tester2)

i <- 0

while (!any(tester8)) {
  i <- i + 1
  
  win.percs <- runif(total.teams)
  divs <- split(win.percs, ceiling(seq_along(win.percs) / team.per.division))

  bottom.teams <- lapply(divs, min) %>% unname %>% unlist
  best.teams <- lapply(divs, max) %>% unname %>% unlist
  
  bottom.east <- bottom.teams[1] %>% unname %>%  as.character %>% as.double
  best.central <- best.teams[2] %>% unname %>%  as.character %>% as.double
  

  # Method 1- More Elegant, but slow
  cross.df <- table(bottom.teams, best.teams) %>% 
    data.frame %>% 
    mutate(rn = row_number()) %>% 
    filter(Freq == 0) %>% 
    select(-Freq) %>% 
    mutate_all(as.character) %>% 
    mutate_all(as.double) %>% 
    mutate(Tester = bottom.teams > best.teams)
  
  cross.df2 <- cross.df %>% 
    filter(bottom.teams == bottom.east) %>% 
    filter(best.teams == best.central) %>% 
    filter(Tester)
  
  a <- sum(cross.df$Tester)
  
  # tester1 <- cross.df2 %>% pull(Tester)
  # tester2 <- sum(cross.df$Tester) >= 2
  
  # Method 2- Faster
  b <- 0
  for (lo in bottom.teams) {
    g <- lo > best.teams
    b <- b  + sum(g)
  }
  
  print(a == b)
  
  tester1 <- bottom.east > best.central
  tester2 <- b >= 2
  
  tester8 <- c(tester1, tester2)
}  
 