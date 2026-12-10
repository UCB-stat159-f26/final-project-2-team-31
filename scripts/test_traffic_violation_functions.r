source("scripts/traffic_violation_functions.r")

# Test vehicle code extraction
stopifnot(identical(
  extract_vc_codes("VC 22350 and VC 22450"),
  c("VC 22350", "VC 22450")
))

stopifnot(identical(
  extract_vc_codes(NA_character_),
  character(0)
))

stopifnot(identical(
  extract_vc_codes("No vehicle code"),
  character(0)
))

# Test traffic violation categories
stopifnot(identical(
  categorize_stop_violation("VC 22350"),
  "Speed"
))

stopifnot(identical(
  categorize_stop_violation("VC 22450"),
  "Traffic Sign / Signal"
))

stopifnot(identical(
  categorize_stop_violation("VC 21950"),
  "Failure to Yield"
))

stopifnot(identical(
  categorize_stop_violation("VC 22107"),
  "Turning / Lane / Movement"
))

stopifnot(identical(
  categorize_stop_violation("VC 23152"),
  "DUI / Impaired Driving"
))

stopifnot(is.na(
  categorize_stop_violation("VC 99999")
))

# Test collision factor classification
stopifnot(identical(
  categorize_collision_factor("Unsafe Speed"),
  "Speed"
))

stopifnot(identical(
  categorize_collision_factor("VC 22450"),
  "Traffic Sign / Signal"
))

stopifnot(identical(
  categorize_collision_factor("Failure to Yield"),
  "Failure to Yield"
))

stopifnot(identical(
  categorize_collision_factor("Driving Under the Influence"),
  "DUI / Impaired Driving"
))

stopifnot(is.na(
  categorize_collision_factor("Unknown")
))

print("All tests passed")