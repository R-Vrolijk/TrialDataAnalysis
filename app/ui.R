library(shiny)
library(DT)

ui <- fluidPage(
  
  titlePanel("Trial Data Analysis"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      h4("Input"),
      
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
      
      tabsetPanel(
        
        tabPanel(
          
          "Dataset",
          
          br(),
          
          h3("Dataset Information"),
          
          uiOutput("dataset_info"),
          
          br(),
          
          h3("Validation"),
          
          uiOutput("validation_status")
          
        ),
        
        tabPanel(
          
          "Preview",
          
          br(),
          
          h3("Data Preview"),
          
          DTOutput("data_preview")
          
        ),
        
        tabPanel(
          
          "Heatmap",
          
          br(),
          
          plotOutput(
            "heatmap_plot",
            height = "700px"
          )
          
        )
        
      )
      
    )
    
  )
  
)