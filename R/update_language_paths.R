# Update shared asset paths after multilingual migration.
#
# Usage:
# source(here::here("R", "update_language_paths.R"))
# update_language_paths()

update_language_paths <- function() {

  here::i_am("R/update_language_paths.R")

  config <- yaml::read_yaml(here::here("languages.yml"))
  languages <- unlist(config$active, use.names = FALSE)

  replacements <- list(

    "index.qmd" = c(
      "css: css/panoramic.css" =
        "css: ../css/panoramic.css"
    ),

    "sections/welcome.qmd" = c(
      "](../images/brand/logo.svg)" =
        "](../../images/brand/logo.svg)"
    ),

    "presentations/_metadata.yml" = c(
      "- ../css/brand.css" =
        "- ../../css/brand.css",
      "- ../css/presentation.css" =
        "- ../../css/presentation.css"
    )
  )

  for (language in languages) {

    for (file in names(replacements)) {

      path <- here::here(language, file)

      if (!file.exists(path)) {
        stop("Missing file: ", path)
      }

      original <- readLines(path, encoding = "UTF-8")
      updated <- original

      changes <- replacements[[file]]

      for (old in names(changes)) {

        updated <- gsub(
          pattern = old,
          replacement = changes[[old]],
          x = updated,
          fixed = TRUE
        )
      }

      if (!identical(original, updated)) {

        writeLines(
          enc2utf8(updated),
          con = path,
          useBytes = TRUE
        )

        message("Updated: ", language, "/", file)

      } else {

        message("Unchanged: ", language, "/", file)
      }
    }
  }

  invisible(languages)
}
