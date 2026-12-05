# Generate language-specific Quarto profiles.
#
# Usage:
# source(here::here("R", "update_quarto.R"))
# update_quarto()

update_quarto <- function() {
  here::i_am("R/update_quarto.R")

  source(here::here("R", "write_quarto_yaml.R"))

  config_path <- here::here("languages.yml")
  quarto_path <- here::here("_quarto.yml")

  if (!file.exists(config_path)) {
    stop("Run configure_languages() first.")
  }

  if (!file.exists(quarto_path)) {
    stop("Cannot locate _quarto.yml.")
  }

  config <- yaml::read_yaml(config_path)
  quarto <- yaml::read_yaml(quarto_path)

  languages <- unlist(config$active, use.names = FALSE)
  default <- config$default

  if (!length(languages) ||
    anyNA(languages) ||
    any(!grepl("^[a-z]{2}$", languages)) ||
    anyDuplicated(languages)) {
    stop("Invalid active languages in languages.yml.")
  }

  if (!default %in% languages) {
    stop("The default language must be active.")
  }

  if (!all(languages %in% names(config$languages))) {
    stop("Missing language definitions.")
  }

  if (!all(dir.exists(file.path(here::here(), languages)))) {
    stop("Run create_languages() first.")
  }

  # Language-specific content
  patterns <- c(
    "index.qmd",
    "sections/**/*.qmd",
    "legal/*.qmd",
    "posts/**/*.qmd",
    "resources/**/*.qmd",
    "presentations/*.qmd"
  )

  ## Create navigation ------------------------------------------

  # Read and validate navigation configuration.
  navigation_path <- here::here("navigation.yml")

  if (!file.exists(navigation_path)) {
    stop("Missing navigation.yml.")
  }

  navigation <- yaml::read_yaml(navigation_path)

  if (!length(navigation) ||
    is.null(names(navigation)) ||
    anyDuplicated(names(navigation))) {
    stop("Invalid navigation configuration.")
  }

  for (key in names(navigation)) {
    href <- navigation[[key]]$href

    if (!is.character(href) ||
      length(href) != 1L ||
      is.na(href) ||
      !nzchar(href)) {
      stop("Missing or invalid navigation href: ", key)
    }
  }

  navbar_keys <- names(navigation)[
    vapply(
      navigation,
      function(x) !identical(x$navbar, FALSE),
      logical(1)
    )
  ]

  message("Navigation destinations: ", length(navigation))
  message("Navbar entries: ", length(navbar_keys))

  # Create legal -----------------------
  legal <- c(
    impressum = "legal/impressum.qmd",
    privacy = "legal/privacy.qmd",
    licensing = "legal/licensing.qmd"
  )

  # Preserve shared website settings --------------
  navbar_right <- quarto$website$navbar$right
  footer <- quarto$website$`page-footer`

  # Generate language profiles -----------------------------
  for (language in languages) {
    dictionary <- config$languages[[language]]

    # Main navigation
    navbar_left <- lapply(navbar_keys, function(key) {

      href <- navigation[[key]]$href
      label <- dictionary$navigation[[key]]
      target <- navigation[[key]]$target

      if (is.null(label) || !nzchar(label)) {
        stop("Missing navigation label: ", language, "/", key)
      }

      # Preserve absolute URLs and site-relative links.
      if (!grepl("^([a-zA-Z][a-zA-Z0-9+.-]*:|/|#)", href)) {
        href <- paste(language, href, sep = "/")
      }

      item <- list(
        href = href,
        text = label
      )

      # Optional link target.
      if (!is.null(target)) {
        item$target <- target

        if (identical(target, "_blank")) {
          item$rel <- "noopener noreferrer"
        }
      }

      item
    })

    # Language selector
    language_menu <- lapply(languages, function(code) {
      list(
        text = config$languages[[code]]$name,
        href = paste0(code, "/index.html")
      )
    })

    selector <- list(
      icon = "globe",
      text = dictionary$interface$language,
      menu = language_menu
    )

    # Localised footer
    footer_center <- lapply(names(legal), function(key) {
      list(
        text = dictionary$footer[[key]],
        href = paste(language, legal[[key]], sep = "/")
      )
    })

    # Profile configuration
    profile <- list(
      project = list(
        `output-dir` = paste0("_build/", language),
        render = as.list(
          paste(language, patterns, sep = "/")
        )
      ),
      lang = dictionary$locale,
      website = list(
        navbar = list(
          left = navbar_left,
          right = c(list(selector), navbar_right)
        ),
        `page-footer` = list(
          left = footer$left,
          center = footer_center,
          right = footer$right
        )
      )
    )

    profile_path <- here::here(
      paste0("_quarto-", language, ".yml")
    )

    write_quarto_yaml(profile, profile_path)

    message("Generated: ", basename(profile_path))
  }

  # Remove settings managed by language profiles
  quarto$project$render <- NULL
  quarto$website$navbar$left <- NULL
  quarto$website$`page-footer`$center <- NULL

  write_quarto_yaml(quarto, quarto_path)

  message("Updated: _quarto.yml")
  message("Default language: ", default)

  invisible(languages)
}
