# Validate the multilingual website source structure.
#
# Usage:
# source(here::here("R", "check_site.R"))

check_site <- function() {
  here::i_am("R/check_site.R")

  root <- here::here()

  # Shared infrastructure.
  required <- c(
    "_quarto.yml",
    "_brand.yml",
    "languages.yml",
    "navigation.yml",
    "index.qmd",
    "css/brand.css",
    "css/styles.css",
    "css/panoramic.css",
    "css/presentation.css",
    "css/embedded.css",
    "css/application.css",
    "images/brand/logo-source.svg",
    "images/hero/placeholder-source.svg",
    "images/icons/manifest.yml"
  )

  check_files <- function(paths) {
    missing <- paths[!file.exists(file.path(root, paths))]

    if (length(missing)) {
      stop(
        "Missing files:\n",
        paste(missing, collapse = "\n"),
        call. = FALSE
      )
    }
  }

  check_files(required)

  # Read website configuration.
  config <- yaml::read_yaml(here::here("languages.yml"))
  brand <- yaml::read_yaml(here::here("_brand.yml"))
  navigation <- yaml::read_yaml(here::here("navigation.yml"))
  website <- yaml::read_yaml(here::here("_quarto.yml"))$website

  languages <- unlist(config$active, use.names = FALSE)

  # Validate active languages.
  if (!is.character(languages) ||
    !length(languages) ||
    anyNA(languages) ||
    any(!grepl("^[a-z]{2}$", languages)) ||
    anyDuplicated(languages)) {
    stop("Invalid active languages in languages.yml.")
  }

  if (!is.character(config$default) ||
    length(config$default) != 1L ||
    !config$default %in% languages) {
    stop("The default language must be active.")
  }

  if (!all(languages %in% names(config$languages))) {
    stop("Missing language definitions.")
  }

  # Validate configured branding assets.
  for (size in c("small", "medium", "large")) {
    asset <- brand$logo[[size]]

    if (!is.character(asset) ||
      length(asset) != 1L ||
      is.na(asset) ||
      !nzchar(asset)) {
      stop("Missing or invalid logo configuration: ", size)
    }

    check_files(asset)
  }

  # Validate optional website branding assets.
  website_assets <- list(
    favicon = website$favicon,
    navbar_logo = website$navbar$logo
  )

  for (name in names(website_assets)) {
    asset <- website_assets[[name]]

    if (is.null(asset)) {
      next
    }

    if (!is.character(asset) ||
      length(asset) != 1L ||
      is.na(asset) ||
      !nzchar(asset)) {
      stop("Invalid website branding asset: ", name)
    }

    check_files(asset)
  }

  # Validate generated default assets.
  check_files(c(
    "images/brand/logo-default.svg",
    "images/brand/favicon-default.png",
    "images/hero/placeholder.svg"
  ))

  # Validate navigation configuration.
  if (!length(navigation) ||
    is.null(names(navigation)) ||
    anyDuplicated(names(navigation))) {
    stop("Invalid navigation configuration.")
  }

  navbar_keys <- names(navigation)[
    vapply(
      navigation,
      function(x) !identical(x$navbar, FALSE),
      logical(1)
    )
  ]

  # Validate each active language.
  for (language in languages) {
    dictionary <- config$languages[[language]]

    check_files(c(
      paste0("_quarto-", language, ".yml"),
      file.path(language, "index.qmd"),
      file.path(language, "legal", "impressum.qmd"),
      file.path(language, "legal", "privacy.qmd"),
      file.path(language, "legal", "licensing.qmd")
    ))

    # Validate local navigation destinations.
    for (key in navbar_keys) {
      href <- navigation[[key]]$href
      label <- dictionary$navigation[[key]]

      if (!is.character(label) ||
        length(label) != 1L ||
        is.na(label) ||
        !nzchar(label)) {
        stop("Missing navigation label: ", language, "/", key)
      }

      if (!is.character(href) ||
        length(href) != 1L ||
        is.na(href) ||
        !nzchar(href)) {
        stop("Invalid navigation destination: ", key)
      }

      # Skip external URLs and site-relative links.
      if (grepl("^([a-zA-Z][a-zA-Z0-9+.-]*:|/|#)", href)) {
        next
      }

      # Remove query strings and fragment identifiers.
      path <- sub("[?#].*$", "", href)

      # Check local Quarto source documents.
      if (grepl("\\.qmd$", path)) {
        check_files(file.path(language, path))
      }
    }

    message("Validated language: ", language)
  }

  message("Website source checks passed.")
  message("Default language: ", config$default)
  message("Active languages: ", paste(languages, collapse = ", "))
  message("Review legal and institutional content before publication.")

  invisible(TRUE)
}

check_site()
