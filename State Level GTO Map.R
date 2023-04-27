library(readxl)
library(stringr)
library(tidyverse)
library(magrittr)
library(urbnmapr)
library(sf)


#### Map Settings ####
state.codes <- c("CO")
label.size <- 3

crop <- !TRUE
hide.labs <- !TRUE

fill.color.1 <- "#0099B7"
fill.color.2 <- "#00A979"
background <- "#CCCCCC"
border.color <- "#333333"

buffer <- 250
new_crs <- 3857 # EPSG3857 is the most common CRS for online maps (WGS84)


#### Process the Data ####
state.codes <- state.codes %>% 
  toupper %>% 
  str_replace_all("[^[A-Z]]", "")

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
  mutate(county_lab = sub(" County", "", county_name)) %>% 
  mutate(blank.lab.flag = (hide.labs * is.na(bin)) %>% as.logical) %>% 
  mutate(county_lab = ifelse(blank.lab.flag, NA, county_lab)) %>% 
  st_transform(new_crs)

color.key <- c("Current" = fill.color.1, "New" = fill.color.2)


#### Cropping Variables ####
if (crop) {
  coords <- combo %>% 
    filter(!is.na(bin)) %>% 
    pull(geometry) %>% 
    unlist
  
  latts <- coords[coords >= 0]
  longs <- coords[coords < 0]
  
  n <- max(latts) %>% add(buffer)
  s <- min(latts) %>% subtract(buffer)
  e <- max(longs) %>% add(buffer)
  w <- min(longs) %>% subtract(buffer)
}

#### Build the Map ####
gg <- ggplot(combo)
gg <- gg + geom_sf(data = combo, mapping = aes(fill = bin), color = border.color)
gg <- gg + scale_fill_manual(values = color.key, na.value = background)
gg <- gg + geom_sf_text(aes(label = county_lab), size = label.size, na.rm = TRUE)
if (crop) {
  gg <- gg + coord_sf(xlim = c(e, w), ylim = c(n, s), expand = TRUE)
}
gg <- gg + theme(legend.position = "none",
                 panel.grid = element_blank(),
                 axis.title = element_blank(),
                 axis.text = element_blank(),
                 axis.ticks = element_blank(),
                 panel.background = element_blank())
gg

# https://stackoverflow.com/questions/60841840/overlay-state-outlines-on-county-plot-using-urbanmapr-in-r  
# https://patsier.com/fips-lookup/
