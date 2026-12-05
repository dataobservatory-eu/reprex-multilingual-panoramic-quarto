# Update Quarto rendering configuration from languages.yml.
#
# Usage:
# source(here::here("R", "update_quarto.R"))
# update_quarto()

update_quarto <- function() {

  here::i_am("R/update_quarto.R")

  config_path <- here::here("languages.yml")
  quarto_path <- here::here("_quarto.yml")

  if (!file.exists(config_path)) {
    stop("Run configure_languages() first.")
  }

  if (!file.exists(quarto_path)) {
    stop("Cannot locate _quarto.yml.")
  }

  # Read configuration
  config <- yaml::read_yaml(config_path)
  quarto <- yaml::read_yaml(quarto_path)

  languages <- unlist(config$active, use.names = FALSE)

  if (!length(languages) ||
      anyNA(languages) ||
      any(!grepl("^[a-z]{2}$", languages)) ||
      anyDuplicated(languages)) {
    stop("Invalid active languages in languages.yml.")
  }

  if (!all(dir.exists(file.path(here::here(), languages)))) {
    stop("Run create_languages() first.")
  }

  # Language-specific rendering patterns
  patterns <- c(
    "index.qmd",
    "sections/**/*.qmd",
    "legal/*.qmd",
    "posts/**/*.qmd",
    "resources/**/*.qmd",
    "presentations/*.qmd"
  )

  language_render <- unlist(
    lapply(languages, function(language) {
      paste(language, patterns, sep = "/")
    }),
    use.names = FALSE
  )

  # Update rendering configuration
  quarto$project$render <- as.list(
    c(
      "index.qmd",
      language_render,
      "!layouts/**"
    )
  )

  # Save updated configuration
  yaml::write_yaml(
    quarto,
    file = quarto_path,
    fileEncoding = "UTF-8"
  )

  message(
    "Updated Quarto rendering for: ",
    paste(languages, collapse = ", ")
  )

  invisible(quarto)
}
