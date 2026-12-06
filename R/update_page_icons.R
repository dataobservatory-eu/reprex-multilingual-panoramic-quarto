# Place branded icons according to section page metadata.
#
# Usage:
# source(here::here("R", "update_page_icons.R"))
# update_page_icons()

update_page_icons <- function(
    icon_dir = here::here("images", "icons", "branded"),
    output_dir = here::here()
) {
  here::i_am("R/update_page_icons.R")

  config <- yaml::read_yaml(here::here("languages.yml"))
  languages <- config$active

  if (!length(languages)) {
    stop("No active languages configured.")
  }

  if (!dir.exists(icon_dir)) {
    stop("Cannot locate the branded icon library.")
  }

  # Read the YAML front matter of a Quarto document.
  read_metadata <- function(path) {
    lines <- readLines(path, warn = FALSE, encoding = "UTF-8")

    if (!length(lines) || trimws(lines[1]) != "---") {
      return(list())
    }

    end <- which(trimws(lines[-1]) == "---")

    if (!length(end)) {
      stop("Unclosed YAML metadata: ", path)
    }

    yaml::yaml.load(
      paste(lines[seq_len(end[1] - 1L) + 1L], collapse = "\n")
    )
  }

  # Validate a scalar character value.
  valid_string <- function(x) {
    is.character(x) &&
      length(x) == 1L &&
      !is.na(x) &&
      nzchar(x)
  }

  generated <- character()
  skipped <- 0L

  for (language in languages) {
    if (!grepl("^[a-zA-Z0-9-]+$", language)) {
      stop("Invalid language code: ", language)
    }

    section_dir <- here::here(language, "sections")

    if (!dir.exists(section_dir)) {
      stop("Missing section directory: ", section_dir)
    }

    pages <- list.files(
      section_dir,
      pattern = "\\.qmd$",
      recursive = TRUE
    )

    for (page in pages) {
      path <- file.path(section_dir, page)
      metadata <- read_metadata(path)

      # Preserve illustrations without an icon assignment.
      if (is.null(metadata$icon)) {
        skipped <- skipped + 1L
        next
      }

      icon <- metadata$icon
      image <- metadata$image

      # Validate the icon identifier.
      if (!valid_string(icon) ||
          !grepl("^[a-zA-Z0-9_-]+$", icon)) {
        stop("Invalid icon identifier: ", path)
      }

      # Only generate local SVG illustrations.
      if (!valid_string(image) ||
          !grepl("^[a-zA-Z0-9_-]+\\.svg$", image)) {
        stop("Invalid SVG destination: ", path)
      }

      source <- file.path(icon_dir, paste0(icon, ".svg"))

      if (!file.exists(source)) {
        stop("Icon not found: ", icon, " (", path, ")")
      }

      destination <- file.path(
        output_dir,
        language,
        "sections",
        dirname(page),
        image
      )

      if (destination %in% generated) {
        stop("Duplicate icon destination: ", destination)
      }

      dir.create(
        dirname(destination),
        recursive = TRUE,
        showWarnings = FALSE
      )

      copied <- file.copy(
        source,
        destination,
        overwrite = TRUE
      )

      if (!copied) {
        stop("Cannot write icon: ", destination)
      }

      generated <- c(generated, destination)

      message(language, "/", page, ": ", icon, " -> ", image)
    }
  }

  message("Generated page icons: ", length(generated))
  message("Skipped pages: ", skipped)

  invisible(generated)
}
