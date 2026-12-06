# Generate the default branded logo and favicon.
#
# Usage:
# source(here::here("R", "update_logo.R"))
# update_logo()

update_logo <- function(variables = NULL) {
  here::i_am("R/update_logo.R")

  if (!requireNamespace("rsvg", quietly = TRUE)) {
    stop("Please install the rsvg package.")
  }

  if (is.null(variables)) {
    source(here::here("R", "update_brand.R"))
    variables <- update_brand()
  }

  brand_dir <- here::here("images", "brand")

  source_path <- file.path(
    brand_dir, "logo-source.svg"
  )

  logo_path <- file.path(
    brand_dir, "logo-default.svg"
  )

  favicon_path <- file.path(
    brand_dir, "favicon-default.png"
  )

  if (!file.exists(source_path)) {
    stop("Missing default logo source.")
  }

  svg <- readLines(source_path, warn = FALSE)

  # Replace the original template colours.
  replacements <- c(
    "#243746" = variables[["primary"]],
    "#F2C230" = variables[["accent"]],
    "#FFFFFF" = variables[["on-primary"]]
  )

  # Prevent cascading colour replacements.
  tokens <- paste0(
    "__BRAND_COLOUR_", seq_along(replacements), "__"
  )

  for (i in seq_along(replacements)) {
    svg <- gsub(
      names(replacements)[i],
      tokens[i],
      svg,
      fixed = TRUE
    )
  }

  for (i in seq_along(replacements)) {
    svg <- gsub(
      tokens[i],
      replacements[i],
      svg,
      fixed = TRUE
    )
  }

  writeLines(svg, logo_path)

  rsvg::rsvg_png(
    svg = logo_path,
    file = favicon_path,
    width = 64,
    height = 64
  )

  message("Generated: images/brand/logo-default.svg")
  message("Generated: images/brand/favicon-default.png")

  invisible(c(
    logo = logo_path,
    favicon = favicon_path
  ))
}
