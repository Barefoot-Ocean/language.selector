library(shiny)
library(language.selector)

ui <- fluidPage(
  # Inline selector in a header row, next to other controls.
  # `position = "inline"` defaults to `display = "modal"` on every screen size.
  div(
    style = "display: flex; justify-content: space-between; align-items: center; padding: 0.5rem 0; border-bottom: 1px solid #eee;",
    h2("Language Selector Example", style = "margin: 0;"),
    div(
      style = "display: flex; gap: 1rem; align-items: center;",
      actionButton("filters", "Filters"),
      select_languageInput(
        inputId = "langInline",
        default_language = "en",
        languages = language.selector::languages,
        position = "inline"
      )
    )
  ),

  # Classic floating selector (bottom-left corner, responsive menu/modal)
  select_languageInput(
    inputId = "langInput",
    default_language = "en",
    languages = language.selector::languages
  ),

  hr(),
  h4("Selected Language (floating):"),
  textOutput("textOutput"),
  h4("Selected Language (inline):"),
  textOutput("textOutputInline"),

  hr(),
  h4("Available Language Flags:"),
  verbatimTextOutput("flagsOutput")
)

server <- function(input, output, session) {

  # Keep both selectors in sync (also demonstrates updateSelect_languageInput)
  observeEvent(input$langInput, {
    updateSelect_languageInput(session, "langInline", value = input$langInput)
  })
  observeEvent(input$langInline, {
    updateSelect_languageInput(session, "langInput", value = input$langInline)
  })

  output$textOutput <- renderText({
    sprintf("Language code: %s", input$langInput)
  })

  output$textOutputInline <- renderText({
    sprintf("Language code: %s", input$langInline)
  })

  output$flagsOutput <- renderPrint({
    language.selector::language_flags
  })
}

shinyApp(ui, server)
