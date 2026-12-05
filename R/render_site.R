source(here::here("R", "check_site.R"))

file.copy(
  "layouts/panoramic.qmd",
  "index.qmd",
  overwrite = TRUE
)

quarto::quarto_render(
  input = here::here()
)


quarto::quarto_render(
  input = here::here("index.qmd")
)
