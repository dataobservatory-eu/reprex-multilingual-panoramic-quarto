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

  config <- yaml::read_yaml(
    here::here("languages.yml")
  )

  languages <- unlist(config$active, use.names = FALSE)
  default <- config$default

  if (!length(languages) ||
      anyNA(languages) ||
      any(!grepl("^[a-z]{2}$", languages)) ||
      anyDuplicated(languages)) {
    stop("Invalid active languages in languages.yml.")
  }

  if (!default %in% languages) {
    stop("The default language must be active.")
  }

  profiles <- file.path(
    root,
    paste0("_quarto-", languages, ".yml")
  )

  if (!all(file.exists(profiles))) {
    stop("Run update_quarto() first.")
  }

  # Start with a clean intermediate build directory.
  unlink(build_dir, recursive = TRUE)
  dir.create(build_dir)

  # Render each language.
  for (language in languages) {

    message("Rendering: ", language)

    quarto::quarto_render(
      input = root,
      profile = language
    )

    homepage <- file.path(
      build_dir, language, language, "index.html"
    )

    if (!file.exists(homepage)) {
      stop("Missing rendered homepage: ", language)
    }
  }

  # Assemble the publication in a temporary directory.
  publication <- file.path(build_dir, "publication")
  dir.create(publication)

  search_entries <- list()
  sitemap_entries <- character()

  for (language in languages) {

    message("Assembling: ", language)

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

      } else {

        if (!file.copy(from, to)) {
          stop("Cannot copy: ", file)
        }
      }
    }

    # Collect search entries.
    search_path <- file.path(source_dir, "search.json")

    if (file.exists(search_path)) {

      entries <- jsonlite::fromJSON(
        search_path,
        simplifyVector = FALSE
      )

      search_entries <- c(search_entries, entries)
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
    }
  }

  # Write the combined search index.
  if (length(search_entries)) {

    jsonlite::write_json(
      search_entries,
      file.path(publication, "search.json"),
      auto_unbox = TRUE,
      pretty = TRUE
    )
  }

  # Write the combined sitemap.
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
  }

  # Preserve robots.txt from the default language build.
  robots <- file.path(build_dir, default, "robots.txt")

  if (file.exists(robots)) {
    file.copy(robots, publication)
  }

  # Create the default language entry point.
  destination <- paste0(default, "/index.html")
  locale <- config$languages[[default]]$locale

  writeLines(
    c(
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
    ),
    file.path(publication, "index.html"),
    useBytes = TRUE
  )

  # Validate all language homepages before publication.
  homepages <- file.path(
    publication, languages, "index.html"
  )

  if (!all(file.exists(homepages))) {
    stop("Incomplete publication.")
  }

  # Replace the previous publication.
  unlink(site_dir, recursive = TRUE)

  if (!file.rename(publication, site_dir)) {
    stop("Cannot move publication to _site.")
  }

  # Remove intermediate builds.
  unlink(build_dir, recursive = TRUE)

  message("Website ready: ", site_dir)

  invisible(site_dir)
}
