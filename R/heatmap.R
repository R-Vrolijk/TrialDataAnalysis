library(ggplot2)

create_heatmap <- function(df, trait) {
  
  ggplot(
    df,
    aes(
      x = column,
      y = row,
      fill = .data[[trait]]
    )
  ) +
    geom_tile(
      color = "white",
      linewidth = 0.5
    ) +
    geom_text(
      aes(
        label = round(.data[[trait]], 1)
      ),
      size = 4
    ) +
    scale_fill_gradient(
      low = "lightblue",
      high = "darkred"
    ) +
    scale_y_reverse() +
    labs(
      title = paste("Heatmap:", trait),
      x = "Column",
      y = "Row",
      fill = trait
    ) +
    coord_equal() +
    theme_minimal() +
    theme(
      panel.grid = element_blank(),
      plot.title = element_text(
        face = "bold",
        hjust = 0.5,
        size = 14
      ),
      axis.title = element_text(
        face = "bold"
      )
    )
  
}