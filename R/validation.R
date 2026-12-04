validate_dataset <- function(df) {
  
  cols <- names(df)
  
  has_row <- "row" %in% cols
  has_column <- "column" %in% cols
  
  trait_columns <- setdiff(
    cols,
    c("row", "column")
  )
  
  has_trait <- length(trait_columns) > 0
  
  list(
    has_row = has_row,
    has_column = has_column,
    has_trait = has_trait,
    trait_columns = trait_columns,
    is_valid = all(
      has_row,
      has_column,
      has_trait
    )
  )
  
}