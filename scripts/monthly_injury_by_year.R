#' @title Highest Number of Collision Injuries Per Month By Year 
#' @name monthly_injury_by_year
#' @description Displays a bar chart of the collisions per month given the year in Berkeley, California, from highest to lowest
#' @param year a date-time variable of the year in YYYY format; range of values are 2011-2026, however only 2023-2026 contain data on collision injuries
#' @return a horizontal bar chart arranged from highest to lowest number of injuries per month per year in Berkeley, California
#' @examples
#' monthly_injury_by_year(2023)

library(ggplot2)
library(tidyverse)
library(lubridate)


monthly_injury_by_year = function (year) {
  data = read.csv("../data/02_Collision_Data.csv")

  data_2011_2026 = data %>%
    filter(Year >= 2011) %>%
    filter(!is.na(Year))

  #creating a table of total injuries per month in a year (specified by argument)
  data_of_year = data_2011_2026 %>%
    filter(Year == year) %>%
	  group_by(Month) %>%
	  summarize(
		  Total_Injuries = sum(Suspected.Serious.Injury, Suspected.Minor.Injury, Suspected.Possible.Injury)
		) %>%
    mutate(Month = month(Month, label = TRUE))
  
  #creating a horizontal bar chart of the total injuries per month per year
  plot = ggplot(data = data_of_year, mapping = aes(x = Total_Injuries, y = reorder(Month, Total_Injuries))) +
	geom_col(fill = "darkgreen", color = "white") +
  geom_text(aes(label = Total_Injuries), hjust = 0, size = 6, color = "darkgreen") +
  theme(
    panel.background = element_rect(fill = "white", color = "darkgray"),
    axis.ticks = element_line(color = "gray"),
    axis.text = element_text(color = "black"),
	  plot.title = element_text(size = 20),
    axis.title = element_text(size = 16),
    axis.text.x = element_text(size = 12),
	  axis.text.y = element_text(size = 12)
  ) +
  labs(x = "Total Injuries", title = paste0("Highest Total Injuries Per Month in ", as.character(year)), y = "Month") 
  
  plot
  
}



