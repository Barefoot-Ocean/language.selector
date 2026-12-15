# language.selector

Interactive language selector component for Shiny applications built with React.

## Installation

```r
# Install from GitHub
remotes::install_github("Blue-Ventures-Conservation/language.selector")
```

## Usage

```r
library(shiny)
library(language.selector)

ui <- fluidPage(
  select_languageInput(
    inputId = "language",
    default_language = "en",
    languages = language.selector::languages
  ),
  textOutput("selected")
)

server <- function(input, output, session) {
  output$selected <- renderText({
    paste("Selected language:", input$language)
  })
}

shinyApp(ui, server)
```

## Positioning

By default the button floats in the bottom-left corner of the viewport. Use
`position = "inline"` to render it in normal document flow, e.g. next to other
icons in a navbar. An inline selector opens a modal on every screen size unless
you override `display`:

```r
div(
  class = "navbar-controls",
  actionButton("filters", "Filters"),
  select_languageInput(
    inputId = "language",
    default_language = "en",
    languages = language.selector::languages,
    position = "inline"          # display defaults to "modal" here
  )
)
```

| `position` | `display` default | Behaviour |
|------------|-------------------|-----------|
| `"fixed"`  | `"auto"`          | Floating bottom-left; horizontal menu on desktop, modal on mobile |
| `"inline"` | `"modal"`         | In document flow; modal on all screen sizes |

`display` can always be forced to `"auto"`, `"modal"` or `"menu"`.

The container gets modifier classes you can target from your own CSS:
`language-select-container--fixed`, `--inline`, `--menu`, `--modal`.

## Features

- Responsive design: horizontal menu on desktop, modal popup on mobile/tablet
- Floating (fixed corner) or inline placement, with the popup style selectable
- Built-in flag icons for 10 languages
- Click outside to close on both desktop and mobile
- CSS class-based icons (easily extensible)
- Smooth animations

## Built-in Languages

| Code | Language | Flag |
|------|----------|------|
| en | English | England |
| ceb | Cebuano | Philippines |
| es | Spanish | Spain |
| fil | Filipino | Philippines |
| fr | French | France |
| id | Indonesian | Indonesia |
| mg | Malagasy | Madagascar |
| pt | Portuguese | Portugal |
| sw | Swahili | Tanzania |
| tet | Tetum | East Timor |

View all available flags:

```r
language.selector::language_flags
```

## Adding Custom Languages

Use `generate_icon_css()` to add custom language icons:
```r
# Generate CSS from your flag images
generate_icon_css(
  images_dir = "raw_flags",
  output_dir = "www/custom_flags",
  prefix = "language-flag-",
  mapping = list(
    "germany.png" = "de",
    "italy.png" = "it"
  )
)
```

Then include the CSS in your app:
```r
ui <- fluidPage(
  tags$head(
    tags$link(rel = "stylesheet", href = "custom_flags/custom-languages.css")
  ),
  select_languageInput(
    inputId = "language",
    default_language = "en",
    languages = list(
      list(name = "English", lang = "en", icon = "england.png"),
      list(name = "German", lang = "de", icon = "germany.png"),
      list(name = "Italian", lang = "it", icon = "italy.png")
    )
  )
)
```

## Updating from Server

```r
server <- function(input, output, session) {
  observeEvent(input$switch_lang, {
    updateSelect_languageInput(session, "language", value = "fr")
  })
}
```

## API Reference

### select_languageInput()

| Parameter | Description |
|-----------|-------------|
| `inputId` | The input slot for accessing the value |
| `default_language` | Default language code (e.g., "en") |
| `languages` | List of language configs with `name`, `lang`, `icon` |
| `position` | `"fixed"` (floating bottom-left, default) or `"inline"` (in document flow) |
| `display` | `"auto"` (responsive), `"modal"` or `"menu"`; defaults to `"auto"` for fixed and `"modal"` for inline |

### updateSelect_languageInput()

| Parameter | Description |
|-----------|-------------|
| `session` | Shiny session object |
| `inputId` | The input id to update |
| `value` | New language code |
| `configuration` | Optional new configuration |

## Development

Build the JavaScript bundle:

```bash
npm install
npm run build
```

Watch mode for development:

```bash
npm run watch
```

## License
MIT
