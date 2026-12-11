library(dplyr)

source("07_monthly_injury_by_year.r")

plt = monthly_injury_by_year(2023)
data_2023 = filter(read.csv("../data/02_Collision_Data.csv"), Year == 2023)
    
#checks output is a ggplot object
stopifnot(inherits(plt, "ggplot"))

#checks title incorporates the year
stopifnot(
  identical(plt$labels$title,"Highest Total Injuries Per Month in 2023")
)

#checks plot contains 12 months
stopifnot(nrow(plt$data) == 12)

#checks that Total_Injuries is being calculated correctly
stopifnot(sum(plt$data$Total_Injuries) ==
        sum(
            data_2023$Suspected.Serious.Injury,
            data_2023$Suspected.Minor.Injury,
            data_2023$Suspected.Possible.Injury
        )
    )

print("All tests passed")