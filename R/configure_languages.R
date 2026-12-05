# Configure the languages of a Quarto website.
#
# Creates languages.yml without overwriting existing configuration.
#
# Usage:
# configure_languages(c("hu", "en"), default = "hu")

configure_languages <- function(languages = "en",
                                default = languages[1]) {

  here::i_am("R/configure_languages.R")

  config_path <- here::here("languages.yml")

  if (!file.exists(here::here("_quarto.yml"))) {
    stop("Cannot locate the Quarto project.")
  }

  if (file.exists(config_path)) {
    stop("languages.yml already exists. Edit it directly.")
  }

  if (!requireNamespace("yaml", quietly = TRUE)) {
    stop("Install the yaml package: install.packages('yaml')")
  }


  if (!requireNamespace("yaml", quietly = TRUE)) {
    stop("Install the yaml package: install.packages('yaml')")
  }

  # Available language definitions
  dictionary <- list(

    en = list(
      name = "English",
      locale = "en-GB",

      navigation = list(
        home = "Home",
        welcome = "Welcome",
        technology = "Technology",
        partners = "Partners",
        about = "About",
        posts = "News",
        resources = "Resources",
        presentations = "Presentations"
      ),

      footer = list(
        impressum = "Impressum",
        privacy = "Privacy",
        licensing = "Licensing"
      ),

      interface = list(
        explore = "Explore our project",
        language = "Language",
        github = "GitHub"
      )
    ),

    hu = list(
      name = "Magyar",
      locale = "hu-HU",

      navigation = list(
        home = "Főoldal",
        welcome = "Üdvözöljük",
        technology = "Technológia",
        partners = "Partnerek",
        about = "Rólunk",
        posts = "Hírek",
        resources = "Tudástár",
        presentations = "Prezentációk"
      ),

      footer = list(
        impressum = "Impresszum",
        privacy = "Adatvédelem",
        licensing = "Felhasználási feltételek"
      ),

      interface = list(
        explore = "Fedezze fel projektünket",
        language = "Nyelv",
        github = "GitHub"
      )
    ),

    nl = list(
      name = "Nederlands",
      locale = "nl-NL",

      navigation = list(
        home = "Home",
        welcome = "Welkom",
        technology = "Technologie",
        partners = "Partners",
        about = "Over ons",
        posts = "Nieuws",
        resources = "Bronnen",
        presentations = "Presentaties"
      ),

      footer = list(
        impressum = "Colofon",
        privacy = "Privacy",
        licensing = "Licenties"
      ),

      interface = list(
        explore = "Ontdek ons project",
        language = "Taal",
        github = "GitHub"
      )
    )
  )

  # Validate requested languages
  if (!is.character(languages) ||
      !length(languages) ||
      anyNA(languages) ||
      anyDuplicated(languages)) {
    stop("Provide unique language codes.")
  }

  unsupported <- setdiff(languages, names(dictionary))

  if (length(unsupported)) {
    stop(
      "Unsupported languages: ",
      paste(unsupported, collapse = ", ")
    )
  }

  if (!is.character(default) ||
      length(default) != 1L ||
      is.na(default) ||
      !default %in% languages) {
    stop("The default language must be an active language.")
  }

  # Assemble configuration
  configuration <- list(
    default = default,
    active = as.list(languages),
    languages = dictionary
  )

  # Write configuration
  yaml::write_yaml(
    configuration,
    file = config_path,
    fileEncoding = "UTF-8"
  )

  message(
    "Created languages.yml with active languages: ",
    paste(languages, collapse = ", "),
    ". Default: ", default, "."
  )

  invisible(configuration)
}
