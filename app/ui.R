library(shiny)
library(DT)
library(bslib)

ui <- fluidPage(
  
  theme = bs_theme(
    version = 5,
    bootswatch = "flatly"
  ),
  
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
          
          downloadButton(
            outputId = "download_heatmap",
            label = "Download PNG"
          ),
          
          br(),
          br(),
          
          h3("Heatmap"),
          
          plotOutput(
            "heatmap_plot",
            height = "800px"
          )
          
        )
        
      )
      
    )
    
  )
  
)
