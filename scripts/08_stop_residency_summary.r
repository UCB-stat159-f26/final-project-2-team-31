#' Returns an r dataframe with string percentage values of the proportion of vehicle violations, arrests, or use of force for those form Berkeley and those not from Berkeley 
#' @title stop_residency_summary function
#' @param df the cleaned dataframe with all mutated columns of interest
#' @return the summary dataframe table with percentages of outcomes 
library(dplyr)
stop_residency_summary <- function(df) {
# Part 1: Take in cleaned dataframe and detect any vehicle violations, arrests, or use of force using the any() function
stops <- df |>
group_by(LEA_Record_ID) |>
summarise(FromBerkeley = first(FromBerkeley), 
          Vehicle = any(VehicleOffense == "Vehicle Violation"),
          Arrest = any(IsArrest == "Arrest"),
          Force = any(UseOfForce == "Yes"))

# Part 2: Use sapply() to take the proportion of detected entries with vehicle violations, arrests, or use of force for both those from Berkeley and those not from Berkeley 
result <- sapply(split(df, df$FromBerkeley), function(d) 
{ 100 * c("Vehicle Violation" = mean(d$VehicleOffense == "Vehicle Violation"), 
            "Arrest" = mean(d$IsArrest == "Arrest"),
            "Force Used" = mean(d$UseOfForce == "Yes"))})
# Part 3: Use sprintf() to add a percentage sign to each numeric value displayed in the output table
result[] <- sprintf("%.1f%%", result)
noquote(result)
}