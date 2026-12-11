source("05_force_helpers.r")
stopifnot(identical(force_level(c("Level 2 ", "Not Appl")), c(2L, NA_integer_)),
          is.na(one_value(c(2, 3))), one_value(c(2, NA, 2)) == 2,
          cramers_v(diag(2)) == 1, cramers_v(matrix(3, 2, 2)) == 0)
d <- data.frame(Subject_Incident.Number = c(1,1,2,1,NA), Incident.Number = c(1,1,1,2,2),
                Use.of.Force.Level = c("Level 1","Level 3","Not Appl","Level 2","Level 1"),
                Race = "Unknown", Subject.Age = 30)
s <- subject_records(d)
stopifnot(nrow(s) == 3, all(is.na(s$race)), all(!s$single),
          identical(sort(s$peak), c(2L,3L)), sum(is.na(s$peak)) == 1)

print("All tests passed")