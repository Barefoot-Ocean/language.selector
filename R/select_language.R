#' Language Selector Input
#'
#' Creates an interactive language selector component for Shiny applications.
#' Features a radial button that expands to show language options with flag icons.
#' Responsive design adapts to mobile (modal popup) and desktop (horizontal menu).
#'
#' Built-in language flag icons are automatically loaded via CSS classes.
#' Use \code{language_flags} to see available flags, or \code{\link{generate_icon_css}}
#' to add custom icons.
#'
#' @param inputId The input slot that will be used to access the value.
#' @param default_language The default selected language code (e.g., "en", "fr").
#' @param languages A list of language configurations. Each entry should have:
#'   \describe{
#'     \item{name}{Full language name}
#'     \item{lang}{Language code abbreviation (used as CSS class: language-flag-{lang})}
#'     \item{icon}{Icon filename (for reference, actual display uses CSS classes)}
#'   }
#'   Use \code{language.selector::languages} for built-in configuration.
#' @param position Where the selector button is rendered:
#'   \describe{
#'     \item{\code{"fixed"}}{(default) Floating button pinned to the bottom-left
#'       corner of the viewport. This is the original behaviour.}
#'     \item{\code{"inline"}}{Rendered in normal document flow, so it can be placed
#'       next to other controls (e.g. in a navbar or header).}
#'   }
#' @param display How the language options are shown after clicking the button:
#'   \describe{
#'     \item{\code{"auto"}}{Horizontal menu on desktop, modal popup on mobile
#'       (viewport width <= 768px). Default when \code{position = "fixed"}.}
#'     \item{\code{"modal"}}{Always open a centered modal popup. Default when
#'       \code{position = "inline"}, since an expanding horizontal menu would push
#'       neighbouring controls around.}
#'     \item{\code{"menu"}}{Always open the horizontal menu.}
#'   }
#'
#' @return A Shiny input element that can be placed in UI definitions.
#'
#' @examples
#' \dontrun{
#' library(shiny)
#' library(language.selector)
#'
#' ui <- fluidPage(
#'   select_languageInput(
#'     inputId = "language",
#'     default_language = "en",
#'     languages = language.selector::languages
#'   ),
#'   textOutput("selected")
#' )
#'
#' server <- function(input, output, session) {
#'   output$selected <- renderText({
#'     paste("Selected language:", input$language)
#'   })
#' }
#'
#' shinyApp(ui, server)
#'
#' # Inline in a header, next to other controls (opens a modal on all screen sizes)
#' ui <- fluidPage(
#'   div(
#'     style = "display: flex; justify-content: space-between; align-items: center;",
#'     h1("My app"),
#'     div(
#'       style = "display: flex; gap: 1rem; align-items: center;",
#'       actionButton("filters", "Filters"),
#'       select_languageInput(
#'         inputId = "language",
#'         default_language = "en",
#'         languages = language.selector::languages,
#'         position = "inline"
#'       )
#'     )
#'   )
#' )
#' }
#'
#' @importFrom reactR createReactShinyInput
#' @importFrom htmltools htmlDependency tags
#'
#' @seealso \code{\link{updateSelect_languageInput}} for updating the selector
#' @seealso \code{\link{languages}} for the built-in language configuration
#' @seealso \code{\link{language_flags}} for available flag icons
#' @seealso \code{\link{generate_icon_css}} for adding custom icons
#'
#' @export
select_languageInput <- function(inputId,
                                 default_language,
                                 languages,
                                 position = c("fixed", "inline"),
                                 display = c("auto", "modal", "menu")) {

  position <- match.arg(position)

  # When `display` is not given explicitly, an inline selector defaults to the
  # modal so that opening it never reflows neighbouring controls; the fixed
  # (floating) selector keeps the original responsive behaviour.
  if (missing(display)) {
    display <- if (position == "inline") "modal" else "auto"
  } else {
    display <- match.arg(display)
  }

  # Single dependency with bundle, CSS, and icons
  bundle_dep <- htmltools::htmlDependency(
    name = "select_language-input",
    version = "1.0.0",
    src = c(file = "www/language.selector/main_bundle"),
    package = "language.selector",
    script = "bundle.js",
    stylesheet = "languages.css",
    all_files = TRUE
  )

  reactR::createReactShinyInput(
    inputId,
    "select_language",
    bundle_dep,
    default = default_language,
    list(
      languages = languages,
      position = position,
      display = display
    ),
    htmltools::tags$span
  )
}

#' Update Language Selector Input
#'
#' Change the value or configuration of a language selector from the server.
#'
#' @param session The Shiny session object.
#' @param inputId The id of the input to update.
#' @param value The new selected language code.
#' @param configuration Optional list to update the configuration. May contain
#'   \code{languages}, \code{position} and/or \code{display} (see
#'   \code{\link{select_languageInput}}). Keys that are omitted fall back to
#'   their defaults on the client, so pass the full list when changing it.
#'
#' @return Called for side effects (updating the input).
#'
#' @examples
#' \dontrun{
#' server <- function(input, output, session) {
#'   observeEvent(input$switch_to_french, {
#'     updateSelect_languageInput(session, "language", value = "fr")
#'   })
#' }
#' }
#'
#' @seealso \code{\link{select_languageInput}} for creating the selector
#'
#' @export
updateSelect_languageInput <- function(session, inputId, value, configuration = NULL) {
  message <- list(value = value)
  if (!is.null(configuration)) {
    message$configuration <- configuration
  }
  session$sendInputMessage(inputId, message)
}
