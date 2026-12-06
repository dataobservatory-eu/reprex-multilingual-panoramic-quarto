source(here::here("R", "configure_languages.R"))

# Initialise language configuration only if missing.
if (!file.exists(here::here("languages.yml"))) {
  source(here::here("R", "configure_languages.R"))

  configure_languages(
    languages = c("hu", "en"),
    default = "hu"
  )
}

source(here::here("R", "create_languages.R"))
create_languages()

source(here::here("R", "update_language_paths.R"))
update_language_paths()

# For unsuccessful attempts
unlink(
  here::here("_build"),
  recursive = TRUE
)

# Generate branding CSS.
source(here::here("R", "update_brand.R"))
update_brand()

# Generate the branded SVG icon library.
source(here::here("R", "update_icons.R"))
update_icons()

# Generate page-specific illustrations.
source(here::here("R", "update_page_icons.R"))
update_page_icons()

# Generate language-specific Quarto profiles.
source(here::here("R", "update_quarto.R"))
update_quarto()

# Render and assemble the website.
source(here::here("R", "render_site.R"))
render_site()

browseURL(here::here("_site", "index.html"))
