library(shiny)

ui <- fluidPage(
  
  titlePanel("Trial Data Analysis"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      fileInput(
        inputId = "csv_file",
        label = "Upload CSV file",
        accept = ".csv"
      ),
      
      selectInput(
        inputId = "selected_trait",
        label = "Select trait",
        choices = NULL
      )
      
    ),
    
    mainPanel(
      
      h3("Dataset information"),
      
      uiOutput("dataset_info"),
      
      br(),
      
      h3("Validation"),
      
      uiOutput("validation_status"),
      
      br(),
      
      h3("Heatmap"),
      
      plotOutput("heatmap_plot")
      
    )
    
  )
  
)