library(ggplot2)

create_heatmap <- function(df) {
  
  ggplot(
    df,
    aes(
      x = column,
      y = -row,
      fill = value
    )
  ) +
    geom_tile(color = "white") +
    geom_text(
      aes(label = value),
      size = 4
    ) +
    scale_fill_gradient(
      low = "lightblue",
      high = "darkred"
    ) +
    labs(
      x = "Column",
      y = "Row",
      fill = "Value"
    ) +
    coord_equal() +
    theme_minimal() +
    theme(
      panel.grid = element_blank()
    )
  
}