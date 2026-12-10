# Extract all VC codes from a text field.
# Parameter:
#   x: A single character string containing vehicle codes.
# Returns:
#   A character vector of extracted VC codes.
#   Returns an empty character vector if no codes are found.
# Example:
#   extract_vc_codes("VC 22350 and VC 22450")
#   Returns: c("VC 22350", "VC 22450")
extract_vc_codes <- function(x) {
  if (is.na(x) || x == "") {
    return(character(0))
  }
  
  matches <- gregexpr(
    "VC [0-9]+(?:\\.[0-9]+)?",
    x,
    perl = TRUE
  )
  
  regmatches(x, matches)[[1]]
}


# Categorize traffic violations into five predefined categories.
# Parameter:
#   code: A single extracted VC code as a character string.
# Returns:
#   A character string representing the assigned category.
#   Returns NA_character_ if the code is missing or unclassified.
# Example:
#   categorize_stop_violation("VC 22350")
#   Returns: "Speed"

categorize_stop_violation <- function(code) {
  
  if (is.na(code) || code == "") {
    return(NA_character_)
  }
  
  # 1. Speed
  if (grepl(
    "^VC (22350|22352|23109)$",
    code
  )) {
    return("Speed")
  }
  
  # 2. Traffic Sign / Traffic Signal
  if (grepl(
    "^VC (21451|21453|21457|21461|21462|22450|38300)$",
    code
  )) {
    return("Traffic Sign / Signal")
  }
  
  # 3. Failure to Yield
  if (grepl(
    "^VC (21800|21801|21802|21803|21804|21806|21950|21954)$",
    code
  )) {
    return("Failure to Yield")
  }
  
  # 4. Turning / Lane / Movement
  if (grepl(
    "^VC (21650|21650\\.1|21650\\.5|21651|21657|21658|21663|21703|21750|21751|21755|21760|22100|22101|22102|22106|22107|22108|22109|22110)$",
    code
  )) {
    return("Turning / Lane / Movement")
  }
  
  # 5. DUI / Impaired Driving
  if (grepl(
    "^VC (23136|23152|23153|21200\\.5|21235)$",
    code
  )) {
    return("DUI / Impaired Driving")
  }
  
  # Not included in our five categories
  return(NA_character_)
}


# Categorize primary contributing factors from Collision Data.
# Parameter:
#   x: A single character string describing a collision factor.
# Returns:
#   The first recognized category based on extracted VC codes
#   or matching descriptive keywords.
#   Returns NA_character_ if no category can be assigned.
# Example:
#   categorize_collision_factor("Unsafe Speed")
#   Returns: "Speed"
categorize_collision_factor <- function(x) {
  
  if (is.na(x) || x == "") {
    return(NA_character_)
  }
  
  # Extract the VC code from the collision description
  codes <- extract_vc_codes(x)
  
  # Categorize based on the VC code
  if (length(codes) > 0) {
    
    for (code in codes) {
      
      category <- categorize_stop_violation(code)
      
      if (!is.na(category)) {
        return(category)
      }
    }
  }
  
  # Additional collision descriptions without a matching VC code
  if (grepl(
    "unsafe speed",
    x,
    ignore.case = TRUE
  )) {
    return("Speed")
  }
  
  if (grepl(
    "failure to yield",
    x,
    ignore.case = TRUE
  )) {
    return("Failure to Yield")
  }
  
  if (grepl(
    "under the influence|DUI",
    x,
    ignore.case = TRUE
  )) {
    return("DUI / Impaired Driving")
  }
  
  return(NA_character_)
}

