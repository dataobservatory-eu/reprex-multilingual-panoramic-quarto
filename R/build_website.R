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

source(here::here("R", "render_site.R"))
render_site()

browseURL(here::here("_site", "index.html"))


dir(here::here(), recursive = TRUE)
list.files(
  here::here("_build"),
  pattern = "^index\\.html$",
  recursive = TRUE
)

file.exists(
  here::here("_build", "hu", "hu", "index.html")
)
