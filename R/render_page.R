# Render an individual page and update the local website.
#
# Usage:
# source(here::here("R", "render_page.R"))
# render_page("hu/index.qmd")
# render_page("en/sections/about.qmd")

render_page <- function(page, browse = TRUE) {

  here::i_am("R/render_page.R")

  root <- here::here()
  site_dir <- here::here("_site")

  # Validate the source document.
  if (!is.character(page) || length(page) != 1L ||
      is.na(page) || !grepl("\\.qmd$", page)) {
    stop("Provide a project-relative .qmd file path.")
  }

  page <- gsub("\\\\", "/", page)

  if (!grepl("^[a-z]{2}/", page) ||
      grepl("(^|/)\\.\\.(/|$)", page)) {
    stop("Provide a language-specific document path.")
  }

  input <- file.path(root, page)

  if (!file.exists(input)) {
    stop("Source document not found: ", page)
  }

  # Identify the language profile.
  language <- strsplit(page, "/", fixed = TRUE)[[1]][1]

  config <- yaml::read_yaml(
    here::here("languages.yml")
  )

  if (!language %in% unlist(config$active)) {
    stop("Inactive or unknown language: ", language)
  }

  profile <- here::here(
    paste0("_quarto-", language, ".yml")
  )

  if (!file.exists(profile)) {
    stop("Missing Quarto profile: ", profile)
  }

  # Require an existing complete website.
  if (!file.exists(file.path(site_dir, "index.html")) ||
      !all(file.exists(file.path(
        site_dir, unlist(config$active), "index.html"
      )))) {
    stop("Run render_site() before incremental rendering.")
  }

  build_dir <- here::here("_build", language)

  # Remove stale intermediate files for this language.
  if (dir.exists(build_dir)) {
    unlink(build_dir, recursive = TRUE)
  }

  if (dir.exists(build_dir)) {
    stop("Cannot remove previous intermediate build.")
  }

  # Render the selected document.
  message("Rendering: ", page)
  message("Language profile: ", language)

  quarto::quarto_render(
    input = input,
    profile = language,
    as_job = FALSE
  )

  # Validate the rendered document.
  html <- sub("\\.qmd$", ".html", page)
  rendered <- file.path(build_dir, html)

  if (!file.exists(rendered)) {
    stop("Rendered document not found: ", rendered)
  }

  # Identify generated files and supporting assets.
  files <- list.files(
    build_dir,
    recursive = TRUE,
    all.files = TRUE,
    no.. = TRUE
  )

  # Protect combined multilingual website metadata.
  files <- files[
    !grepl("^(_build|_site[^/]*|\\.quarto)/", files) &
      !files %in% c(
        "index.html",
        "search.json",
        "sitemap.xml",
        "robots.txt"
      )
  ]

  # Do not replace unrelated rendered HTML documents.
  files <- files[
    !grepl("\\.html$", files) | files == html
  ]

  # Update the existing local website.
  message("Updating local website.")

  copied <- 0L
  unchanged <- 0L

  for (file in files) {

    from <- file.path(build_dir, file)
    to <- file.path(site_dir, file)

    if (file.exists(to)) {

      if (identical(
        unname(tools::md5sum(from)),
        unname(tools::md5sum(to))
      )) {
        unchanged <- unchanged + 1L
        next
      }
    }

    dir.create(
      dirname(to),
      recursive = TRUE,
      showWarnings = FALSE
    )

    if (!file.copy(from, to, overwrite = TRUE)) {
      stop("Cannot update: ", to)
    }

    copied <- copied + 1L
  }

  # Validate the updated page.
  destination <- file.path(site_dir, html)

  if (!file.exists(destination)) {
    stop("Updated page not found: ", destination)
  }

  # Remove temporary rendering files.
  unlink(build_dir, recursive = TRUE)

  if (dir.exists(build_dir)) {
    warning("Could not remove intermediate build directory.")
  }

  message("Files updated: ", copied)
  message("Identical files retained: ", unchanged)
  message("Page ready: ", destination)
  message("Combined search index and sitemap preserved.")

  if (browse) {
    browseURL(destination)
  }

  invisible(destination)
}
