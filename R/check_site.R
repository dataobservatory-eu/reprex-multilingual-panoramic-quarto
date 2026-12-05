# Lightweight local checks.
# Run with source(here::here("R", "check_site.R")).

here::i_am("R/check_site.R")

required <- c(
  "_quarto.yml",
  "index.qmd",
  "css/brand.css",
  "css/styles.css",
  "sections/welcome.qmd",
  "sections/about.qmd",
  "sections/technology.qmd",
  "sections/partners.qmd",
  "legal/impressum.qmd",
  "legal/privacy.qmd",
  "legal/licensing.qmd",
  "images/brand/favicon.png"
)

missing <- required[!file.exists(here::here(required))]

if (length(missing)) {
  stop("Missing files: ", paste(missing, collapse = ", "))
}

message("Starter files present. Review legal and branding placeholders.")
