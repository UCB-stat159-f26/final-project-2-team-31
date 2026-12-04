#Questions:
#1
#total injured per month per year; which month results in the most amount
#of collision injuries by year?
#   maybe the function here takes in a year and then spits out a bar chart organized by 
#   the months with the most to least number of collisions
#2
#Does the type of involved objects (i.e. driver, bicycle, etc.) result in more injuries than others?
#or more severe injuries than others

#!!!Remember that R code is wrapped in the MyST markdown file 
#   this is what species, title, columns, position, etc. 

#!!!I might want to throw an error if someone tries to put a year greater than 2026
#   or less than 2011

#(1) Injuries from Collisions in Berkeley, California
library(tidyverse)

data = read.csv("data/02_Collision_Data.csv")

data_2011_2026 = data %>%
  filter(Year >= 2011) %>%
  filter(!is.na(Year))

select(data_2011_2026, Involved.Objects)

#extracting all the objects involved
collision_objects = str_extract_all(data_2011_2026$Involved.Objects, pattern = "(?<=[:digit:]\\s)[:alpha:]+(\\s?)[:alpha:]*")

unique(unlist(collision_objects))

#2023 is when the data actually starts showing up
#total injuries per year over time, reason for omitting the rest of the data

data_2026 = data %>%
  filter(Year == 2026) %>%
  filter(!is.na(Year))

data_2026 %>%
  group_by(Month) %>%
  summarize(Total_Injuries = sum(Suspected.Minor.Injury, Suspected.Possible.Injury, Suspected.Serious.Injury)) %>%
  arrange(desc(Total_Injuries))

colnames(data_2011)

data_2017

unique(data_2011$Month)

filter(data, !is.na(Year))
