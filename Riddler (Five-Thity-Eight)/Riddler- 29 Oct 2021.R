# https://fivethirtyeight.com/features/can-you-survive-squid-game-riddler/

library(magrittr)
library(foreach)
library(doParallel)
library(scales)


Squiddler <- function(Steps = 18, Competitors = 16) {
  require(magrittr)
  
  Last.Step <- NA
  Bridge <- rbinom(Steps, 1, 0.5)
  W <- 0
  
  for (j in 1:Competitors) {
    
    Path <- rbinom(Steps, 1, 0.5)
    if (j > 1) {Path[1:Last.Step] <- Bridge[1:Last.Step]}
    
    Walk <- Path == Bridge
    
    if (all(Walk)) {
      W <- W + 1
      break} 
    else 
    {Last.Step <- which(!Walk) %>% min}
  }
  
  W <- W + Competitors - j
  return(W)
}


steps <- 18
comp <- 16
comp.set <- 0:comp


n1 <- 10^6
multi <- 5
n2 <- n1 * multi

c <- 5

while (n2 %% c != 0) {
  n2 <- n2 + 1}
n0 <- n2/c

gc() %>% invisible

registerDoParallel(cores = c)

Start.Time <- Sys.time()
QQQ <- foreach(i = 1:c, .combine = 'c') %dopar% {
  replicate(n0, Squiddler(steps, comp) ) 
}
Stop.Time <- Sys.time()
stopImplicitCluster()

ST <- Stop.Time - Start.Time

print(ST)
ZZZ <- table(QQQ)
ZZZ %>% plot

rbind(comp.set, ZZZ ) %>% 
  rbind(., ZZZ %>% 
           divide_by(length(QQQ)) %>% 
           multiply_by(100) %>% 
           sprintf("%1.2f%%", .)
        )
summary(QQQ)


rm(n1, n2, multi, c, n0)
rm(ST, Stop.Time, Start.Time)
rm(steps, comp, comp.set)

# https://fivethirtyeight.com/features/how-many-friends-are-on-the-riddler-social-network/