# Write Quarto-compatible YAML 1.2 boolean values.
write_quarto_yaml <- function(x, path) {

  content <- yaml::as.yaml(x)

  content <- gsub(
    ": (yes|'true')([ \t]*\n|$)",
    ": true\\2",
    content
  )

  content <- gsub(
    ": (no|'false')([ \t]*\n|$)",
    ": false\\2",
    content
  )

  writeLines(
    enc2utf8(content),
    con = path,
    useBytes = TRUE
  )

  invisible(path)
}
