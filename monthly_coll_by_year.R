#' @title Highest Number of Collisions Per Month By Year 
#' @name monthly_coll_by_year
#' @description Displays a bar chart of the number of collisions per month given a year
#' @param year an integer of the year in YYYY format; range of values are 2011-2026
#' @return 
#' @examples
#'

library(ggplot2)
library(tidyverse)

function (year) {
  data = read.csv("data/02_Collision_Data.csv")

  data_2011_2026 = data %>%
    filter(Year >= 2011) %>%
    filter(!is.na(Year))
  
  data_of_year = data_2011_2026 %>%
    filter(Year == year)
  
  plot = ggplot(data = data_of_year, mapping = aes(x = ))
  
}



