library(shiny)
library(readr)
library(DT)
library(plotly)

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
  
  observe({
    
    req(uploaded_data())
    
    df <- uploaded_data()
    
    trait_columns <- setdiff(
      names(df),
      c("row", "column")
    )
    
    updateSelectInput(
      session = session,
      inputId = "selected_trait",
      choices = trait_columns,
      selected = trait_columns[1]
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
          if (result$has_trait)
            paste(
              "✅",
              length(result$trait_columns),
              "trait column(s) found"
            )
          else
            "❌ no trait columns found"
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
  
  output$data_preview <- renderDT({
    
    req(uploaded_data())
    
    datatable(
      uploaded_data(),
      options = list(
        pageLength = 10,
        scrollX = TRUE
      ),
      rownames = FALSE
    )
    
  })
  
  output$heatmap_plot <- renderPlotly({
    
    req(uploaded_data())
    req(input$selected_trait)
    
    df <- uploaded_data()
    
    result <- validate_dataset(df)
    
    validate(
      need(
        result$is_valid,
        "Dataset cannot be plotted."
      )
    )
    
    create_heatmap(
      df = df,
      trait = input$selected_trait
    )
    
  })
  
  output$download_heatmap <- downloadHandler(
    
    filename = function() {
      
      paste0(
        "heatmap_",
        input$selected_trait,
        ".png"
      )
      
    },
    
    content = function(file) {
      
      req(uploaded_data())
      req(input$selected_trait)
      
      png(
        filename = file,
        width = 1200,
        height = 900,
        res = 150
      )
      
      print(
        ggplot(
          uploaded_data(),
          aes(
            x = column,
            y = row,
            fill = .data[[input$selected_trait]]
          )
        ) +
          geom_tile(color = "white") +
          scale_y_reverse()
      )
      
      dev.off()
      
    }
    
  )
  
}