# Render and assemble the multilingual Quarto website.
#
# Usage:
# source(here::here("R", "render_site.R"))
# render_site()

render_site <- function() {

  here::i_am("R/render_site.R")

  root <- here::here()
  build_dir <- here::here("_build")
  site_dir <- here::here("_site")

  message("Preparing multilingual website.")
  message("Project directory: ", root)

  # Validate dependencies.
  packages <- c("yaml", "quarto", "jsonlite", "xml2")

  available <- vapply(
    packages,
    requireNamespace,
    quietly = TRUE,
    FUN.VALUE = logical(1)
  )

  if (!all(available)) {
    stop(
      "Missing R packages: ",
      paste(packages[!available], collapse = ", ")
    )
  }

  # Read and validate language configuration.
  config_path <- here::here("languages.yml")

  if (!file.exists(config_path)) {
    stop("Run configure_languages() first.")
  }

  config <- yaml::read_yaml(config_path)

  languages <- unlist(config$active, use.names = FALSE)
  default <- config$default
  n_languages <- length(languages)

  if (!n_languages ||
      anyNA(languages) ||
      any(!grepl("^[a-z]{2}$", languages)) ||
      anyDuplicated(languages)) {
    stop("Invalid active languages in languages.yml.")
  }

  if (length(default) != 1L ||
      !default %in% languages) {
    stop("The default language must be active.")
  }

  if (!all(languages %in% names(config$languages))) {
    stop("Missing language definitions.")
  }

  message("Validating language configuration.")

  profiles <- file.path(
    root,
    paste0("_quarto-", languages, ".yml")
  )

  if (!all(file.exists(profiles))) {
    stop(
      "Missing Quarto profiles: ",
      paste(basename(profiles[!file.exists(profiles)]),
            collapse = ", "),
      ". Run update_quarto() first."
    )
  }

  homepages <- file.path(root, languages, "index.qmd")

  if (!all(file.exists(homepages))) {
    stop(
      "Missing source homepages: ",
      paste(homepages[!file.exists(homepages)],
            collapse = ", ")
    )
  }

  message("Active languages: ",
          paste(languages, collapse = ", "))

  message("Default language: ", default)
  message("Configuration validated.")

  # Prepare intermediate build directory.
  message("\nPreparing intermediate build directory.")

  if (dir.exists(build_dir)) {
    unlink(build_dir, recursive = TRUE)
  }

  if (dir.exists(build_dir)) {
    stop("Cannot remove previous build: ", build_dir)
  }

  if (!dir.create(build_dir, recursive = TRUE)) {
    stop("Cannot create build directory: ", build_dir)
  }

  # Render each language.
  message(
    "\nRendering multilingual website (",
    n_languages, " language versions)."
  )

  for (i in seq_along(languages)) {

    language <- languages[i]
    dictionary <- config$languages[[language]]

    message(
      "\nRendering ", i, "/", n_languages,
      ": ", dictionary$name, " (", language, ")"
    )

    quarto::quarto_render(
      input = root,
      profile = language
    )

    # Validate rendered homepage.
    homepage <- file.path(
      build_dir, language, language, "index.html"
    )

    message("\nValidating rendered language: ", language)
    message("Expected homepage: ", homepage)

    # Allow for a short filesystem delay.
    for (attempt in seq_len(10L)) {

      if (file.exists(homepage)) {
        break
      }

      Sys.sleep(0.5)
    }

    if (!file.exists(homepage)) {

      available_homepages <- list.files(
        build_dir,
        pattern = "^index\\.html$",
        recursive = TRUE,
        full.names = TRUE
      )

      message(
        "Available index.html files:\n",
        paste(available_homepages, collapse = "\n")
      )

      stop("Missing rendered homepage: ", homepage)
    }

    message("Homepage validated.")

    message(
      "Rendering completed: ", i, "/", n_languages,
      " (", language, ")"
    )
  }

  message("\nAll language versions rendered successfully.")

  # Prepare publication directory.
  publication <- file.path(build_dir, "publication")

  if (!dir.create(publication)) {
    stop("Cannot create publication directory.")
  }

  search_entries <- list()
  sitemap_entries <- character()

  # Assemble rendered language versions.
  message("\nAssembling multilingual website.")

  for (i in seq_along(languages)) {

    language <- languages[i]
    dictionary <- config$languages[[language]]

    message(
      "\nAssembling ", i, "/", n_languages,
      ": ", dictionary$name, " (", language, ")"
    )

    source_dir <- file.path(build_dir, language)

    files <- list.files(
      source_dir,
      recursive = TRUE,
      all.files = TRUE,
      no.. = TRUE
    )

    # Exclude intermediate builds and root-level metadata.
    files <- files[
      !grepl("^(_build|_site[^/]*|\\.quarto)/", files) &
        !files %in% c(
          "index.html",
          "search.json",
          "sitemap.xml",
          "robots.txt"
        )
    ]

    message("Processing ", length(files), " files.")

    copied <- 0L
    shared <- 0L

    for (file in files) {

      from <- file.path(source_dir, file)
      to <- file.path(publication, file)

      dir.create(
        dirname(to),
        recursive = TRUE,
        showWarnings = FALSE
      )

      if (file.exists(to)) {

        if (unname(tools::md5sum(from)) !=
            unname(tools::md5sum(to))) {
          stop("Conflicting shared file: ", file)
        }

        shared <- shared + 1L

      } else {

        if (!file.copy(from, to)) {
          stop("Cannot copy: ", file)
        }

        copied <- copied + 1L
      }
    }

    message("Files copied: ", copied)
    message("Identical shared files reused: ", shared)

    # Collect search entries.
    search_path <- file.path(source_dir, "search.json")

    if (file.exists(search_path)) {

      entries <- jsonlite::fromJSON(
        search_path,
        simplifyVector = FALSE
      )

      search_entries <- c(search_entries, entries)

      message("Search entries collected: ", length(entries))

    } else {

      message("No search index found for: ", language)
    }

    # Collect sitemap entries.
    sitemap_path <- file.path(source_dir, "sitemap.xml")

    if (file.exists(sitemap_path)) {

      sitemap <- xml2::read_xml(sitemap_path)
      xml2::xml_ns_strip(sitemap)

      urls <- xml2::xml_find_all(sitemap, ".//url/loc")

      sitemap_entries <- c(
        sitemap_entries,
        xml2::xml_text(urls)
      )

      message("Sitemap URLs collected: ", length(urls))

    } else {

      message("No sitemap found for: ", language)
    }

    message(
      "Assembly completed: ", i, "/", n_languages,
      " (", language, ")"
    )
  }

  # Write combined search index.
  message("\nGenerating shared website metadata.")

  if (length(search_entries)) {

    jsonlite::write_json(
      search_entries,
      file.path(publication, "search.json"),
      auto_unbox = TRUE,
      pretty = TRUE
    )

    message(
      "Combined search index: ",
      length(search_entries), " entries."
    )
  }

  # Write combined sitemap.
  if (length(sitemap_entries)) {

    sitemap <- xml2::xml_new_root(
      "urlset",
      xmlns = "http://www.sitemaps.org/schemas/sitemap/0.9"
    )

    for (url in unique(sitemap_entries)) {

      node <- xml2::xml_add_child(sitemap, "url")
      xml2::xml_add_child(node, "loc", url)
    }

    xml2::write_xml(
      sitemap,
      file.path(publication, "sitemap.xml")
    )

    message(
      "Combined sitemap: ",
      length(unique(sitemap_entries)), " unique URLs."
    )
  }

  # Preserve robots.txt from the default language build.
  robots <- file.path(build_dir, default, "robots.txt")

  if (file.exists(robots)) {

    if (!file.copy(robots, publication)) {
      stop("Cannot copy robots.txt.")
    }

    message("robots.txt created.")
  }

  # Create default language entry point.
  destination <- paste0(default, "/index.html")
  locale <- config$languages[[default]]$locale

  message("\nCreating default language entry point.")
  message("Default destination: ", destination)

  writeLines(
    enc2utf8(c(
      "<!DOCTYPE html>",
      sprintf('<html lang="%s">', locale),
      "<head>",
      '<meta charset="UTF-8">',
      sprintf(
        '<meta http-equiv="refresh" content="0; url=%s">',
        destination
      ),
      sprintf(
        '<link rel="canonical" href="%s">',
        destination
      ),
      "</head>",
      "<body>",
      sprintf(
        '<a href="%s">%s</a>',
        destination,
        config$languages[[default]]$name
      ),
      "</body>",
      "</html>"
    )),
    file.path(publication, "index.html"),
    useBytes = TRUE
  )

  # Validate assembled publication.
  message("\nValidating assembled website.")

  required <- c(
    "index.html",
    paste0(languages, "/index.html")
  )

  for (file in required) {

    path <- file.path(publication, file)

    if (!file.exists(path)) {
      stop("Missing publication file: ", path)
    }

    message("Validated: ", file)
  }

  message("Publication validation successful.")

  # Replace previous publication, preserving a backup.
  message("\nPublishing multilingual website.")

  backup <- file.path(build_dir, "previous_site")
  previous_site <- dir.exists(site_dir)

  if (previous_site) {

    message("Preserving previous publication.")

    if (!file.rename(site_dir, backup)) {
      stop("Cannot move previous publication.")
    }
  }

  if (!file.rename(publication, site_dir)) {

    if (previous_site) {

      if (!file.rename(backup, site_dir)) {
        stop("Publication failed. Backup retained at: ", backup)
      }
    }

    stop("Cannot move publication to _site.")
  }

  message("Publication created: ", site_dir)

  # Remove intermediate builds.
  message("\nCleaning intermediate build files.")

  unlink(build_dir, recursive = TRUE)

  if (dir.exists(build_dir)) {
    warning("Could not completely remove: ", build_dir)
  } else {
    message("Intermediate build files removed.")
  }

  # Report successful completion.
  message("\nMultilingual website ready.")
  message("Language versions: ", n_languages)
  message("Default language: ", default)
  message("Publication directory: ", site_dir)
  message("Entry point: ", file.path(site_dir, "index.html"))

  invisible(site_dir)
}
