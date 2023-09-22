# https://thefiddler.substack.com/p/how-likely-is-a-lopsided-league
library(dplyr)
library(magrittr)
library(parallel)
library(doSNOW)

perc.format <- function(vect, decimal.places=2) {
  require(magrittr)
  
  n <- length(vect)
  spformat <- paste0("%1.", decimal.places, "f%%")
  
  vect %>% 
    sum %>% 
    divide_by(n) %>% 
    multiply_by(100) %>% 
    sprintf(spformat, .)
}


Fiddler.Baseball <- function(total.divisions=6, teams.per.division=5) {
  require(dplyr)                           
  
  total.teams <- total.divisions * teams.per.division
  
  win.percs <- runif(total.teams)
  divs <- split(win.percs, ceiling(seq_along(win.percs) / teams.per.division))
  
  bottom.teams <- lapply(divs, min) %>% unname %>% unlist
  best.teams <- lapply(divs, max) %>% unname %>% unlist
  
  # Let the Enigma League East division be 1 
  # Let the Enigma League Central division be 2
  bottom.east <- bottom.teams[1]
  best.central <- best.teams[2]
  a <- bottom.east > best.central
  
  b <- 0
  for (lo in bottom.teams) {
    g <- lo > best.teams
    b <- b + any(g)
  }
  
  return(c(a, b))
}

n1 <- 10^6
multi <- 10
n2 <- n1 * multi

iterations <- 10000
n0 <- n2 %/% iterations

ncores <- detectCores()
ncores <- ifelse(ncores > 5, 5, ncores - 1)

start_time <- Sys.time()
cl <- makeCluster(ncores)
registerDoSNOW(cl)

pb <- txtProgressBar(max = iterations, style = 3)
progress <- function(n) setTxtProgressBar(pb, n)
opts <- list(progress = progress)

Q <- foreach(k = 1:iterations, .combine = rbind, .options.snow = opts) %dopar% {
                require(magrittr)              
                replicate(n0, Fiddler.Baseball(6, 5)) %>% t
              }

close(pb)
stopCluster(cl)
stop_time <- Sys.time()

Q[,1] %>% perc.format(4)
Q[,2] %>% sign %>% perc.format(4)

hist(Q[,2])

run_time <- stop_time - start_time
print(run_time)

rm(multi, n0)
rm(ncores, cl, iterations)
rm(pb, progress, opts)
rm(start_time, stop_time)

# https://thefiddler.substack.com/p/can-you-shape-the-peloton