# Convert character BPD level labels to integers 1 through 4. Other labels yield NA.
force_level <- function(x) match(trimws(x), paste("Level", 1:4))

# Return the sole distinct observed value in vector x, or a typed NA if ambiguous.
one_value <- function(x) {
  observed <- unique(x[!is.na(x)])
  if (length(observed) == 1L) observed else x[NA_integer_]
}

# Collapse a BPD raw data frame to one row per identified subject within incident.
# Peak is the highest linked numbered level. Single requires all subject IDs known.
subject_records <- function(d) {
  id <- d$Subject_Incident.Number
  single <- ave(id, d$Incident.Number, FUN = function(x) {
    !anyNA(x) && length(unique(x)) == 1L
  })
  groups <- split(seq_len(nrow(d)), interaction(d$Incident.Number, id, drop = TRUE))
  level <- force_level(d$Use.of.Force.Level)
  race <- trimws(d$Race)
  race[race %in% c("", "Unknown")] <- NA_character_
  do.call(rbind, lapply(groups, function(i) {
    known <- level[i][!is.na(level[i])]
    data.frame(peak = if (length(known)) max(known) else NA_integer_,
               race = one_value(race[i]), age = one_value(d$Subject.Age[i]),
               single = as.logical(single[i[1]]))
  }))
}

# Return descriptive Cramer's V for a two-dimensional contingency table.
cramers_v <- function(counts) {
  counts <- counts[rowSums(counts) > 0, colSums(counts) > 0, drop = FALSE]
  if (min(dim(counts)) < 2) return(NA_real_)
  expected <- outer(rowSums(counts), colSums(counts)) / sum(counts)
  sqrt(sum((counts - expected)^2 / expected) / (sum(counts) * (min(dim(counts)) - 1)))
}
