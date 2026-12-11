source("08_stop_reisdency_summary.r")

test_df <- data.frame(LEA_Record_ID  = c(1, 2, 3, 4), FromBerkeley   = c("From Berkeley", "From Berkeley", "Not From Berkeley", "Not From Berkeley"), VehicleOffense = c("Vehicle Violation", "Other", "Vehicle Violation", "Other"), IsArrest = c("Arrest", "No Arrest", "No Arrest", "No Arrest"), UseOfForce     = c("Yes", "No", "No", "No"))
result <- stop_residency_summary(test_df)

stopifnot(as.character(result["Vehicle Violation", "From Berkeley"]) == "50.0%",as.character(result["Arrest", "From Berkeley"]) == "50.0%", as.character(result["Force Used", "From Berkeley"]) == "50.0%"expect_equal(as.character(result["Vehicle Violation", "From Berkeley"]), "50.0%"))
    
