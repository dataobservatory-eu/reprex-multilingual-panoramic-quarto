# Generate branding CSS from the native Quarto brand configuration.
#
# Usage:
# source(here::here("R", "update_brand.R"))
# update_brand()

update_brand <- function() {
  here::i_am("R/update_brand.R")

  brand_path <- here::here("_brand.yml")
  css_path <- here::here("css", "brand.css")

  if (!file.exists(brand_path)) {
    stop("Cannot locate _brand.yml.")
  }

  brand <- yaml::read_yaml(brand_path)
  colours <- brand$color
  palette <- colours$palette

  # Resolve palette references or hexadecimal colours.
  resolve_colour <- function(value) {
    if (!is.character(value) ||
        length(value) != 1L ||
        is.na(value)) {
      stop("Missing or invalid brand colour.")
    }

    if (value %in% names(palette)) {
      value <- palette[[value]]
    }

    if (!grepl("^#[0-9A-Fa-f]{6}$", value)) {
      stop("Invalid hexadecimal brand colour: ", value)
    }

    value
  }

  # Resolve institutional colours.
  primary <- resolve_colour(colours$primary)
  accent <- resolve_colour(colours$secondary)
  background <- resolve_colour(colours$background)
  foreground <- resolve_colour(colours$foreground)
  link <- resolve_colour(brand$typography$link$color)
  border <- resolve_colour("border")

  # Derive shadow colour from the primary colour.
  rgb <- grDevices::col2rgb(primary)

  shadow <- sprintf(
    "rgba(%d, %d, %d, 0.18)",
    rgb[1], rgb[2], rgb[3]
  )

  variables <- c(
    primary = primary,
    accent = accent,
    background = background,
    foreground = foreground,
    link = link,
    border = border,
    shadow = shadow
  )

  css <- c(
    "/* Reprex Multilingual Panoramic Quarto */",
    "/* Generated from _brand.yml. */",
    "/* Do not edit manually. */",
    "",
    ":root {",
    paste0(
      "  --brand-", names(variables),
      ": ", variables, ";"
    ),
    "}"
  )

  dir.create(
    dirname(css_path),
    recursive = TRUE,
    showWarnings = FALSE
  )

  writeLines(css, css_path)

  message("Generated: css/brand.css")

  invisible(variables)
}
