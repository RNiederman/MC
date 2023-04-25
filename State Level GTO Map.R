library(readxl)
library(stringr)
library(tidyverse)
library(magrittr)
library(urbnmapr)


#### Map Settings ####
state.codes <- c("CO")
label.size <- 3

fill.color.1 <- "#0099B7"
fill.color.2 <- "#00A979"
background <- "#CCCCCC"
border.color <- "#333333"

#### Process the Data ####
counties <- get_urbn_map("counties", sf = TRUE) 
state.code.ref <- counties %>% 
  pull(state_abbv) %>% 
  unique
state.name.ref <- counties %>% 
  pull(state_name) %>% 
  unique
state.names <- state.name.ref[which(state.code.ref %in% state.codes)]

GTO.Feeder.Path <- "C:/Users/rniederman/Documents/GTO Map Feeder.xlsx"
GTO.Feeder <- read_excel(GTO.Feeder.Path)

gto_fips <- GTO.Feeder %>% 
  filter(State %in% state.names) %>% 
  select(FIPS, Bin) %>% 
  mutate(FIPS = str_pad(FIPS, 5, pad = "0")) %>% 
  set_colnames(c("county_fips", "bin"))

combo <- counties %>% 
  filter(counties$state_abbv %in% state.codes) %>%  
  left_join(., gto_fips, by = "county_fips") %>% 
  mutate(county_lab = sub(" County", "", county_name))

color.key <- c(fill.color.1,fill.color.2, background)

#### Build the Map ####
gg <- ggplot(combo)
gg <- gg + geom_sf(data = combo, mapping = aes(fill = bin), color = border.color)
gg <- gg + scale_fill_manual(values = color.key, na.value = background)
gg <- gg + geom_sf_text(aes(label = county_lab), size = label.size)
gg <- gg + scale_color_identity()
gg <- gg + coord_sf(datum = NA)
gg <- gg + theme_bw()
gg <- gg + theme(panel.border = element_blank())
gg <- gg + theme(legend.position = "none")
gg <- gg + theme(axis.title.x = element_blank(), axis.title.y = element_blank())
gg


# https://stackoverflow.com/questions/60841840/overlay-state-outlines-on-county-plot-using-urbanmapr-in-r  
# https://patsier.com/fips-lookup/
