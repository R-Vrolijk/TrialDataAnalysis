validate_dataset <- function(df) {
  
  cols <- names(df)
  
  has_row <- "row" %in% cols
  has_column <- "column" %in% cols
  has_value <- "value" %in% cols
  
  list(
    has_row = has_row,
    has_column = has_column,
    has_value = has_value,
    is_valid = all(
      has_row,
      has_column,
      has_value
    )
  )
  
}