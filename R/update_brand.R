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

  # Calculate relative luminance.
  luminance <- function(colour) {
    rgb <- grDevices::col2rgb(colour) / 255

    rgb <- ifelse(
      rgb <= 0.04045,
      rgb / 12.92,
      ((rgb + 0.055) / 1.055)^2.4
    )

    sum(rgb * c(0.2126, 0.7152, 0.0722))
  }

  # Calculate contrast ratio.
  contrast_ratio <- function(a, b) {
    values <- c(luminance(a), luminance(b))

    (max(values) + 0.05) / (min(values) + 0.05)
  }

  # Select a readable foreground colour.
  contrast_colour <- function(background, preferred = NULL) {
    if (!is.null(preferred) &&
        contrast_ratio(background, preferred) >= 4.5) {
      return(preferred)
    }

    if (contrast_ratio(background, "#FFFFFF") >=
        contrast_ratio(background, "#000000")) {
      return("#FFFFFF")
    }

    "#000000"
  }

  # Resolve institutional colours.
  primary <- resolve_colour(colours$primary)
  accent <- resolve_colour(colours$secondary)
  background <- resolve_colour(colours$background)
  foreground <- resolve_colour(colours$foreground)
  link <- resolve_colour(brand$typography$link$color)
  border <- resolve_colour("border")

  # Derive contrasting foreground colours.
  on_primary <- contrast_colour(primary)
  on_accent <- contrast_colour(accent, primary)
  accent_on_primary <- contrast_colour(primary, accent)
  primary_on_background <- contrast_colour(background, primary)

  # Derive shadow colour from the primary colour.
  rgb <- grDevices::col2rgb(primary)

  shadow <- sprintf(
    "rgba(%d, %d, %d, 0.18)",
    rgb[1], rgb[2], rgb[3]
  )

  # Resolve panoramic banner proportions.
  banner_ratio <- brand$defaults$bootstrap$defaults[[
    "banner-aspect-ratio"
  ]]

  if (is.null(banner_ratio)) {
    banner_ratio <- "3 / 1"
  }

  if (!is.character(banner_ratio) ||
      length(banner_ratio) != 1L ||
      is.na(banner_ratio) ||
      !grepl("^[1-9][0-9]*\\s*/\\s*[1-9][0-9]*$", banner_ratio)) {
    stop("Invalid banner aspect ratio.")
  }

  variables <- c(
    primary = primary,
    accent = accent,
    background = background,
    foreground = foreground,
    link = link,
    border = border,
    shadow = shadow,
    "banner-aspect-ratio" = banner_ratio,
    "on-primary" = on_primary,
    "on-accent" = on_accent,
    "accent-on-primary" = accent_on_primary,
    "primary-on-background" = primary_on_background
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
