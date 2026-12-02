library(shiny)

ui <- fluidPage(
  
  titlePanel("Trial Data Analysis"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      fileInput(
        inputId = "csv_file",
        label = "Upload CSV file",
        accept = ".csv"
      )
      
    ),
    
    mainPanel(
      
      h3("Output"),
      
      p("Heatmap will appear here.")
      
    )
    
  )
  
)