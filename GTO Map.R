library(readxl)
library(stringr)
library(tidyverse)
library(magrittr)
library(urbnmapr)

counties <- get_urbn_map("counties", sf = TRUE) 
counties <- counties %>% 
  filter(counties$state_abbv != 'AK')

states <- get_urbn_map(map = "states", sf = TRUE) 
states <- states %>% 
  filter(states$state_abbv != 'AK')

GTO.Feeder.Path <- "C:/Users/rniederman/Documents/GTO Map Feeder.xlsx"
GTO.Feeder <- read_excel(GTO.Feeder.Path)

gto_fips <- GTO.Feeder %>% 
  select(FIPS, Effective_Date) %>% 
  mutate(FIPS = str_pad(FIPS, 5, pad = "0")) %>% 
  mutate(Effective_Date = months(Effective_Date)) %>% 
  set_colnames(c("county_fips", "marker"))

fill.color.1 <- "navyblue"
fill.color.2 <- "forestgreen"
background <- "gray80"
border.color <- "gray20"
  
combo <- counties %>%  
  left_join(., gto_fips, by = "county_fips") %>% 
  mutate(outline = ifelse(is.na(marker), background, border.color))

color.key <- c(fill.color.1, fill.color.2, background)

p <- combo %>% ggplot()
p <- p + geom_sf(data = combo, mapping = aes(fill = marker, color = outline))
p <- p + geom_sf(data = states, fill = NA, color = border.color, size = 0.25)
p <- p + scale_fill_manual(values = color.key, na.value = background)
p <- p + scale_color_identity()
p <- p + coord_sf(datum = NA)
p <- p + theme_bw()
p <- p + theme(panel.border = element_blank())
p <- p + theme(legend.position = "none")
p

# https://stackoverflow.com/questions/60841840/overlay-state-outlines-on-county-plot-using-urbanmapr-in-r  
# https://patsier.com/fips-lookup/
