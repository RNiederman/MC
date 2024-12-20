# https://thefiddler.substack.com/p/where-will-the-sorting-hat-put-you

library(dplyr)


students <- 10

houses <- c("G", "R", "H", "S")
preferred_house <- houses[1]

preferences <- sample(houses, students, replace = TRUE)
preferences[c(1, students)] <- preferred_house

assignments <- rep(NA, students)
last_house_assignd <- NA

for (s in 1:students) {
  eligble_houses <- setdiff(houses, last_house_assignd)
  pref <- preferences[s]
  assignments[s] <- ifelse(pref %in% eligble_houses, pref, sample(eligble_houses, 1))
  last_house_assignd <- assignments[s]
}

winner <- assignments[students] == preferred_house

df <- cbind(preferences, assignments) %>% 
  data.frame %>% 
  mutate(win = preferences == assignments) %>% 
  mutate(checker = assignments != lag(assignments))

yyy <- df[9, 1] == preferred_house
zzz <- df[9, 2] == preferred_house

aaa <- sum(df$win) / nrow(df)

# https://thefiddler.substack.com/p/can-you-figure-out-how-magna-tiles