# Generate a branded panoramic placeholder banner.
#
# Usage:
# source(here::here("R", "update_banner.R"))
# update_banner()

update_banner <- function(variables = NULL) {
  here::i_am("R/update_banner.R")

  if (is.null(variables)) {
    source(here::here("R", "update_brand.R"))
    variables <- update_brand()
  }

  hero_dir <- here::here("images", "hero")

  source_path <- file.path(
    hero_dir, "placeholder-source.svg"
  )

  output_path <- file.path(
    hero_dir, "placeholder.svg"
  )

  if (!file.exists(source_path)) {
    stop("Missing placeholder banner source.")
  }

  svg <- readLines(source_path, warn = FALSE)

  # Replace the original template colours.
  replacements <- c(
    "#243746" = variables[["primary"]],
    "#F2C230" = variables[["accent"]],
    "#FFFFFF" = variables[["on-primary"]]
  )

  # Use intermediate tokens to prevent cascading replacements.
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

  writeLines(svg, output_path)

  message("Generated: images/hero/placeholder.svg")

  invisible(output_path)
}
