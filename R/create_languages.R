# Create language-specific content trees from languages.yml.
#
# Usage:
# source(here::here("R", "create_languages.R"))
# create_languages()

create_languages <- function() {

  here::i_am("R/create_languages.R")

  root <- here::here()
  config_path <- here::here("languages.yml")

  if (!file.exists(here::here("_quarto.yml"))) {
    stop("Cannot locate the Quarto project.")
  }

  if (!file.exists(config_path)) {
    stop("Run configure_languages() first.")
  }

  if (!requireNamespace("yaml", quietly = TRUE)) {
    stop("Install the yaml package: install.packages('yaml')")
  }

  # Read language configuration
  config <- yaml::read_yaml(config_path)

  languages <- unlist(config$active, use.names = FALSE)
  default <- config$default

  # Validate language configuration
  if (!is.character(languages) ||
      !length(languages) ||
      anyNA(languages) ||
      any(!grepl("^[a-z]{2}$", languages)) ||
      anyDuplicated(languages)) {
    stop("Invalid active languages in languages.yml.")
  }

  if (!is.character(default) ||
      length(default) != 1L ||
      is.na(default) ||
      !default %in% languages) {
    stop("The default language must be an active language.")
  }

  if (!all(languages %in% names(config$languages))) {
    stop("Missing language definitions in languages.yml.")
  }

  # Language-specific content
  directories <- c(
    "sections",
    "legal",
    "posts",
    "resources",
    "presentations",
    "includes"
  )

  assets <- c("index.qmd", directories)

  # Determine whether this is an initial migration
  root_directories <- file.path(root, directories)
  initial_migration <- all(dir.exists(root_directories))

  if (!initial_migration &&
      any(file.exists(root_directories))) {
    stop("Incomplete migration: inspect root content directories.")
  }

  # Select the source of placeholder content
  source_dir <- if (initial_migration) {
    root
  } else {
    here::here(default)
  }

  source_assets <- file.path(source_dir, assets)

  missing <- assets[!file.exists(source_assets)]

  if (length(missing)) {
    stop(
      "Missing source assets: ",
      paste(missing, collapse = ", ")
    )
  }

  # Identify existing and missing languages
  existing <- languages[dir.exists(file.path(root, languages))]
  pending <- setdiff(languages, existing)

  if (initial_migration && length(existing)) {
    stop(
      "Language directories already exist during initial migration: ",
      paste(existing, collapse = ", ")
    )
  }

  if (!length(pending)) {
    message("All configured languages already exist.")
    return(invisible(languages))
  }

  # Record source file inventory
  files <- c(
    "index.qmd",
    unlist(
      lapply(directories, function(directory) {
        file.path(
          directory,
          list.files(
            file.path(source_dir, directory),
            recursive = TRUE,
            all.files = TRUE,
            no.. = TRUE
          )
        )
      }),
      use.names = FALSE
    )
  )

  # Calculate source checksums
  checksums <- unname(
    tools::md5sum(file.path(source_dir, files))
  )

  if (anyNA(checksums)) {
    stop("Cannot verify all source files.")
  }

  # Create missing language directories
  for (language in pending) {

    target_dir <- here::here(language)

    if (!dir.create(target_dir)) {
      stop("Cannot create directory: ", target_dir)
    }

    copied <- file.copy(
      from = source_assets,
      to = target_dir,
      recursive = TRUE,
      overwrite = FALSE
    )

    if (!all(copied)) {
      stop("Copy failed for language: ", language)
    }

    # Verify copied file contents
    target_checksums <- unname(
      tools::md5sum(file.path(target_dir, files))
    )

    if (!identical(checksums, target_checksums)) {
      stop("File verification failed for: ", language)
    }

    message("Created and verified: ", language, "/")
  }

  # Remove redundant directories after initial migration
  if (initial_migration) {

    for (directory in directories) {

      path <- here::here(directory)

      if (unlink(path, recursive = TRUE) != 0L ||
          file.exists(path)) {
        stop("Cannot remove original directory: ", path)
      }

      message("Removed: ", directory, "/")
    }
  }

  # Report inactive language directories
  inactive <- setdiff(
    names(config$languages),
    languages
  )

  inactive <- inactive[
    dir.exists(file.path(root, inactive))
  ]

  if (length(inactive)) {
    message(
      "Preserved inactive languages: ",
      paste(inactive, collapse = ", ")
    )
  }

  message(
    "Active languages: ",
    paste(languages, collapse = ", "),
    ". Default: ", default, "."
  )

  invisible(languages)
}
