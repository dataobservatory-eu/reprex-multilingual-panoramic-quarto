source(here::here("R", "configure_languages.R"))

# Initialise language configuration only if missing.
if (!file.exists(here::here("languages.yml"))) {
  source(here::here("R", "configure_languages.R"))

  configure_languages(
    languages = c("hu", "en"),
    default = "hu"
  )
}

source(here::here("R", "update_language_paths.R"))
update_language_paths()

# For unsuccessful attempts
unlink(
  here::here("_build"),
  recursive = TRUE
)

# Generate branding CSS.
source(here::here("R", "update_brand.R"))
brand_variables <- update_brand()

# Generate default logo and favicon.
source(here::here("R", "update_logo.R"))
update_logo(variables = brand_variables)

# Generate the branded SVG icon library.
source(here::here("R", "update_icons.R"))
update_icons()

# Generate page-specific illustrations.
source(here::here("R", "update_page_icons.R"))
update_page_icons()

# Generate the branded placeholder banner.
source(here::here("R", "update_banner.R"))
update_banner(variables = brand_variables)

# Generate language-specific Quarto profiles.
source(here::here("R", "update_quarto.R"))
update_quarto()

# Render and assemble the website.
source(here::here("R", "render_site.R"))
render_site()

browseURL(here::here("_site", "index.html"))

source(here::here("R", "render_page.R"))
render_page("en/index.qmd")
