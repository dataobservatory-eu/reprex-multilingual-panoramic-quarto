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

config <- yaml::read_yaml(here::here("languages.yml"))

config$languages$hu$navigation$data
config$languages$en$navigation$data


config <- yaml::read_yaml(here::here("languages.yml"))

config$languages$hu$navigation$data <- "Adatok"
config$languages$en$navigation$data <- "Data"
config$languages$nl$navigation$data <- "Data"

source(here::here("R", "write_quarto_yaml.R"))

write_quarto_yaml(
  config,
  here::here("languages.yml")
)


config <- yaml::read_yaml(here::here("languages.yml"))

for (language in names(config$languages)) {
  config$languages[[language]]$navigation$reprex <- "Reprex"
}

source(here::here("R", "write_quarto_yaml.R"))
write_quarto_yaml(config, here::here("languages.yml"))

