library(shiny)
library(readr)
library(ggplot2)

source("../R/validation.R")
source("../R/heatmap.R")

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
    
    df <- uploaded_data()
    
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
        
        p(strong("Rows:"), nrow(df)),
        
        p(strong("Columns:"), ncol(df)),
        
        h5("Detected columns"),
        
        tags$ul(
          lapply(
            names(df),
            tags$li
          )
        )
        
      )
      
    )
    
  })
  
  output$validation_status <- renderUI({
    
    req(uploaded_data())
    
    result <- validate_dataset(
      uploaded_data()
    )
    
    tagList(
      
      tags$ul(
        
        tags$li(
          if (result$has_row)
            "✅ row found"
          else
            "❌ row missing"
        ),
        
        tags$li(
          if (result$has_column)
            "✅ column found"
          else
            "❌ column missing"
        ),
        
        tags$li(
          if (result$has_value)
            "✅ value found"
          else
            "❌ value missing"
        )
        
      ),
      
      br(),
      
      if (result$is_valid)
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
    
    df <- uploaded_data()
    
    result <- validate_dataset(df)
    
    validate(
      need(
        result$is_valid,
        "Dataset cannot be plotted."
      )
    )
    
    create_heatmap(df)
    
  })
  
}