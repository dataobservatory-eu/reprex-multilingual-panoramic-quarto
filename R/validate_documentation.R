# Validate software citation and documentation metadata.
#
# Usage:
# source(here::here("R", "validate_documentation.R"))
# validate_documentation()

validate_documentation <- function() {

  message("Validate CITATION.cff and codemata.json\n")
  here::i_am("R/validate_documentation.R")
  cff_path <- here::here("CITATION.cff")
  json_path <- here::here("codemeta.json")

  # Check that the metadata files exist.
  required <- c(cff_path, json_path)
  missing <- required[!file.exists(required)]

  if (length(missing)) {
    stop("Missing files: ", paste(missing, collapse = ", "))
  }

  # Validate YAML syntax.
  cff <- tryCatch(
    yaml::read_yaml(cff_path),
    error = function(e) {
      stop("Invalid CITATION.cff: ", conditionMessage(e))
    }
  )

  message("CITATION.cff: valid YAML syntax.")

  # Validate JSON syntax.
  json_text <- paste(
    readLines(json_path, warn = FALSE, encoding = "UTF-8"),
    collapse = "\n"
  )

  if (!jsonlite::validate(json_text)) {
    stop("Invalid JSON syntax in codemeta.json.")
  }

  codemeta <- jsonlite::fromJSON(
    json_text,
    simplifyVector = FALSE
  )

  message("codemeta.json: valid JSON syntax.")

  # Validate required metadata fields.
  check_fields <- function(x, fields, filename) {
    missing <- fields[vapply(fields, function(field) {
      value <- x[[field]]
      is.null(value) || !length(value)
    }, logical(1))]

    if (length(missing)) {
      stop(
        filename, ": missing fields: ",
        paste(missing, collapse = ", ")
      )
    }
  }

  check_fields(
    cff,
    c(
      "cff-version",
      "message",
      "title",
      "authors",
      "version",
      "date-released",
      "repository-code"
    ),
    "CITATION.cff"
  )

  check_fields(
    codemeta,
    c(
      "@context",
      "@type",
      "name",
      "description",
      "version",
      "datePublished",
      "codeRepository",
      "author"
    ),
    "codemeta.json"
  )

  message("Required project metadata fields present.")

  # Validate author metadata.
  for (author in cff$authors) {
    check_fields(
      author,
      c("given-names", "family-names", "orcid"),
      "CITATION.cff author"
    )
  }

  for (author in codemeta$author) {
    check_fields(
      author,
      c("givenName", "familyName", "@id"),
      "codemeta.json author"
    )
  }

  message("Author metadata present.")

  # Compare shared metadata.
  check_equal <- function(a, b, field) {
    if (!identical(a, b)) {
      stop("Inconsistent metadata: ", field)
    }

    message(field, ": consistent.")
  }

  check_equal(
    cff$title,
    codemeta$name,
    "Project name"
  )

  check_equal(
    cff$version,
    codemeta$version,
    "Version"
  )

  check_equal(
    cff[["repository-code"]],
    codemeta$codeRepository,
    "Repository URL"
  )

  # Compare author identities.
  cff_authors <- vapply(
    cff$authors,
    function(x) {
      paste(x[["given-names"]], x[["family-names"]], x$orcid)
    },
    character(1)
  )

  json_authors <- vapply(
    codemeta$author,
    function(x) {
      paste(x$givenName, x$familyName, x[["@id"]])
    },
    character(1)
  )

  check_equal(
    cff_authors,
    json_authors,
    "Authors"
  )

  # Compare keywords independently of their order.
  check_equal(
    sort(unique(unlist(cff$keywords))),
    sort(unique(unlist(codemeta$keywords))),
    "Keywords"
  )

  # Compare release and modification dates.
  release_date <- codemeta$dateModified

  if (is.null(release_date)) {
    release_date <- codemeta$datePublished
  }

  check_equal(
    as.character(cff[["date-released"]]),
    as.character(release_date),
    "Release date"
  )

  message("\nDocumentation metadata validation successful.")
  message("Version: ", cff$version)

  invisible(TRUE)
}
