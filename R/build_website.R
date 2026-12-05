source(here::here("R", "configure_languages.R"))

configure_languages(
  languages = c("hu", "en"),
  default = "hu"
)

source(here::here("R", "create_languages.R"))
create_languages()

source(here::here("R", "update_language_paths.R"))

update_language_paths()

# For unsuccessful attempts
unlink(
  here::here("_build"),
  recursive = TRUE
)

source(here::here("R", "update_quarto.R"))

update_quarto()

quarto::quarto_render(
  input = here::here(),
  profile = "hu"
)

html <- readLines(
  here::here("_build", "hu", "hu", "index.html"),
  encoding = "UTF-8",
  warn = FALSE
)

grep(
  'href=.*(hu|en)/index',
  html,
  value = TRUE
)

browseURL(
  here::here("_site-hu", "hu", "index.html")
)

quarto::quarto_render(
  input = here::here(),
  profile = "hu"
)

quarto::quarto_render(
  input = here::here(),
  profile = "en"
)

browseURL(
  here::here("_site-en", "en", "index.html")
)


dir(here::here(), recursive = TRUE)
