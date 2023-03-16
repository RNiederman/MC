library(tidyverse)
library(magrittr)
library(urbnmapr)

counties <- get_urbn_map("counties", sf = TRUE) 
counties <- counties %>% 
  filter(counties$state_abbv != 'AK')

states <- get_urbn_map(map = "states", sf = TRUE) 
states <- states %>% 
  filter(states$state_abbv != 'AK')

fips <- c('48029', '48439', '48113', '12086', '12011',
        '12099', '36047', '36081', '36005', '36085',
        '36061', '06073', '06037', '06075', '06081',
        '06085', '15001', '15009', '15007', '15003',
        '32003', '53033', '25025', '25017', '17031',
        '24031', '24003', '24033', '24027', '51013',
        '51059', '51510', '51610', '51600', '09001',
        '11001')


gto_fips <- fips %>% 
  data.frame %>% 
  mutate(marker = TRUE) %>% 
  set_colnames(c("county_fips", "marker"))
  
combo <- counties %>%  
  left_join(., gto_fips, by = "county_fips")

color.key <- c("blue3", "grey40")

p <- combo %>% ggplot()
p <- p + geom_sf(data = combo, mapping = aes(fill = marker), color = NA)
p <- p + geom_sf(data = states, fill = NA, color = "black", size = 0.25)
p <- p + scale_fill_manual(values = color.key, na.value = "white")
p <- p + coord_sf(datum = NA)
p <- p + theme_bw()
p <- p + theme(panel.border = element_blank())
p <- p + theme(legend.position = "none")
p

# https://stackoverflow.com/questions/60841840/overlay-state-outlines-on-county-plot-using-urbanmapr-in-r  

