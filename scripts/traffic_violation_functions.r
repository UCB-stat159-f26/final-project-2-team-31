# Extract all VC codes from a Stop Data citation field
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


# Categorize traffic violations from Stop Data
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


# Categorize primary contributing factors from Collision Data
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