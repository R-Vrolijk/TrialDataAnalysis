library(shiny)
library(readr)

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
  
}
