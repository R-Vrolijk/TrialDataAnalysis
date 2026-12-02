library(shiny)
library(readr)
library(ggplot2)

server <- function(input, output, session) {
  
  uploaded_data <- reactive({
    
    req(input$csv_file)
    
    read_csv(
      input$csv_file$datapath,
      show_col_types = FALSE
    )
    
  })
  
  output$dataset_info <- renderUI({
    
    req(uploaded_data())
    
    cols <- names(uploaded_data())
    
    tagList(
      
      div(
        style = "
          padding:15px;
          border-radius:8px;
          background-color:#f8f9fa;
          border:1px solid #dee2e6;
        ",
        
        h4("✅ File successfully loaded"),
        
        p(strong("File:"), input$csv_file$name),
        
        p(strong("Rows:"), nrow(uploaded_data())),
        
        p(strong("Columns:"), ncol(uploaded_data())),
        
        h5("Detected columns"),
        
        tags$ul(
          lapply(cols, tags$li)
        )
        
      )
      
    )
    
  })
  
  output$validation_status <- renderUI({
    
    req(uploaded_data())
    
    cols <- names(uploaded_data())
    
    has_row <- "row" %in% cols
    has_column <- "column" %in% cols
    has_value <- "value" %in% cols
    
    tagList(
      
      tags$ul(
        
        tags$li(
          if (has_row) "✅ row found"
          else "❌ row missing"
        ),
        
        tags$li(
          if (has_column) "✅ column found"
          else "❌ column missing"
        ),
        
        tags$li(
          if (has_value) "✅ value found"
          else "❌ value missing"
        )
        
      ),
      
      br(),
      
      if (has_row & has_column & has_value)
        div(
          style = "color:green;font-weight:bold;",
          "Ready to generate heatmap"
        )
      else
        div(
          style = "color:red;font-weight:bold;",
          "Cannot generate heatmap"
        )
      
    )
    
  })
  
  output$heatmap_plot <- renderPlot({
    
    req(uploaded_data())
    
    cols <- names(uploaded_data())
    
    validate(
      need("row" %in% cols, "Missing column: row"),
      need("column" %in% cols, "Missing column: column"),
      need("value" %in% cols, "Missing column: value")
    )
    
    df <- uploaded_data()
    
    ggplot(
      df,
      aes(
        x = column,
        y = -row,
        fill = value
      )
    ) +
      geom_tile(color = "white") +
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
    
  })
  
}
