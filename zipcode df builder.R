library(dplyr)
library(magrittr)
library(zipcodeR)


state <- c(
     "AK", "AL","AR", "AZ", "CA", "CO", 
     "CT", "DC", "DE", "FL", "GA", "HI", "IA", "ID", "IL", 
     "IN", "KS", "KY", "LA", "MA", "MD", "ME", "MI", "MN", "MO", 
     "MS", "MT", "NC", "ND", "NE", "NH", "NJ", "NM", "NV", 
     "NY", "OH", "OK", "OR", "PA", "RI", "SC", "SD", "TN", 
     "TX", "UT", "VA", "VT", "WA", "WI", "WV", "WY")

M <- matrix(nrow = 0, ncol = 9)

for (s in state) {
  Z <- search_state(s)
  temp <- cbind(Z$state, Z$zipcode, Z$zipcode_type, Z$major_city, Z$post_office_city,
                   Z$county, Z$lat, Z$lng, Z$timezone)
  M <- rbind(M, temp)
  print(s)
}

headers <- c("State", "Zipcode", "Zipcode_Type", 
             "Major_city", "Post_Office_City", "County",
             "Lat", "Long", "Timezone")

ZipCode.DF <- M %>% 
  set_colnames(headers) %>% 
  data.frame %>% 
  tibble %>% 
  arrange(Zipcode)
  

rm(Z, temp, M)
rm(headers, state, s)

zip.count <- ZipCode.DF$State %>% 
  table %>% 
  data.frame %>% 
  arrange(desc(Freq))

n1 <- sum(zip.count$Freq) 
n2 <- nrow(ZipCode.DF)
n3 <- ZipCode.DF %>% 
  pull(Zipcode) %>% 
  unique %>% 
  length


all.equal(n1, n2, n3)