library(readxl)
library(stringr)
library(tidyverse)
library(magrittr)
library(urbnmapr)


#### Map Settings ####
fill.color.1 <- "#012169"
fill.color.2 <- "#00693E"
background <- "#CCCCCC"
border.color <- "#333333"

#### Process the Data ####
counties <- get_urbn_map("counties", sf = TRUE) 
counties <- counties %>% 
  filter(counties$state_abbv != "AK")

states <- get_urbn_map(map = "states", sf = TRUE) 
states <- states %>% 
  filter(states$state_abbv != "AK")

GTO.Feeder.Path <- "C:/Users/rniederman/Documents/GTO Map Feeder.xlsx"
GTO.Feeder <- read_excel(GTO.Feeder.Path)

gto_fips <- GTO.Feeder %>% 
  select(FIPS, Bin) %>% 
  mutate(FIPS = str_pad(FIPS, 5, pad = "0")) %>% 
  set_colnames(c("county_fips", "bin"))

combo <- counties %>%  
  left_join(., gto_fips, by = "county_fips")

color.key <- c("Current" = fill.color.1, "New" = fill.color.2)


#### Build the Map ####
p <- ggplot(combo)
p <- p + geom_sf(data = combo, mapping = aes(fill = bin), color = NA)
p <- p + geom_sf(data = states, fill = NA, color = border.color, size = 0.25)
p <- p + scale_fill_manual(values = color.key, na.value = background)
p <- p + theme(legend.position = "none",
               panel.grid = element_blank(),
               axis.title = element_blank(),
               axis.text = element_blank(),
               axis.ticks = element_blank(),
               panel.background = element_blank())
p

# https://stackoverflow.com/questions/60841840/overlay-state-outlines-on-county-plot-using-urbanmapr-in-r  
# https://patsier.com/fips-lookup/
