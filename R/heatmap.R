library(ggplot2)
library(plotly)

create_heatmap <- function(df, trait) {
  
  p <- ggplot(
    df,
    aes(
      x = column,
      y = row,
      fill = .data[[trait]],
      text = paste(
        "Row:", row,
        "<br>Column:", column,
        paste0("<br>", trait, ": ", .data[[trait]])
      )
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
        hjust = 0.5
      ),
      axis.title = element_text(
        face = "bold"
      )
    )
  
  ggplotly(
    p,
    tooltip = "text"
  )
  
}