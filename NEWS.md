# language.selector 0.2.0

## New features

* `select_languageInput()` gains a `position` argument:
  - `"fixed"` (default) keeps the floating button in the bottom-left corner.
  - `"inline"` renders the button in normal document flow so it can be placed
    next to other controls, e.g. in a navbar or page header.
* `select_languageInput()` gains a `display` argument controlling how options
  open: `"auto"` (menu on desktop, modal on mobile - the previous behaviour),
  `"modal"` (always modal) or `"menu"` (always horizontal menu). When
  `position = "inline"` and `display` is not supplied, the modal is used on all
  screen sizes so opening the selector never reflows neighbouring controls.
* The container now carries modifier classes
  (`language-select-container--fixed` / `--inline` and
  `language-select-container--menu` / `--modal`) for targeted styling.

## Bug fixes

* The highlighted flag now follows the value set from the server with
  `updateSelect_languageInput()` (previously only the Shiny input value changed).
* Pressing Escape closes the open menu or modal.
* Flag buttons expose the language name via `title` / `aria-label`.

# language.selector 0.1.1

* Updated build toolchain to webpack 5 to address security vulnerabilities
* Reduced JavaScript bundle size through improved build optimization

# language.selector 0.1.0

Initial CRAN release.
## Features

* `select_languageInput()` - Interactive language selector component
  - Responsive design with desktop horizontal menu and mobile modal popup
  - Built-in flag icons for 10 languages (en, ceb, es, fil, fr, id, mg, pt, sw, tet)
  - Click outside to close on both desktop and mobile
  - Smooth CSS animations

* `updateSelect_languageInput()` - Update selector from server

* `language_flags` - Data frame of available built-in language flags

* `languages` - Pre-configured list of language options

* `generate_icon_css()` - Helper function to generate CSS for custom flag icons

## Built-in Languages

- English (en)
- Cebuano (ceb)
- Spanish (es)
- Filipino (fil)
- French (fr)
- Indonesian (id)
- Malagasy (mg)
- Portuguese (pt)
- Swahili (sw)
- Tetum (tet)
