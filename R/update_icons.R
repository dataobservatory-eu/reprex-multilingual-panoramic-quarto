# Generate branded SVG icons from the shared icon library.
#
# Usage:
# source(here::here("R", "update_icons.R"))
# update_icons()

update_icons <- function(
    output_dir = here::here("images", "icons", "branded"),
    size = 160,
    padding = 4,
    radius = 3
) {
  here::i_am("R/update_icons.R")

  source_dir <- here::here("images", "icons", "source")
  brand_path <- here::here("_brand.yml")

  if (!dir.exists(source_dir)) {
    stop("Cannot locate the SVG icon library.")
  }

  if (!file.exists(brand_path)) {
    stop("Cannot locate _brand.yml.")
  }

  brand <- yaml::read_yaml(brand_path)
  colours <- brand$color
  palette <- colours$palette

  # Resolve palette references.
  resolve_colour <- function(value) {
    if (!is.character(value) ||
        length(value) != 1L ||
        is.na(value)) {
      stop("Missing or invalid brand colour.")
    }

    if (value %in% names(palette)) {
      value <- palette[[value]]
    }

    if (!grepl("^#[0-9A-Fa-f]{6}$", value)) {
      stop("Invalid brand colour: ", value)
    }

    value
  }

  background <- resolve_colour(colours$primary)
  foreground <- resolve_colour(colours$secondary)

  # Find all source SVG assets.
  files <- list.files(
    source_dir,
    pattern = "\\.svg$",
    full.names = TRUE,
    ignore.case = TRUE
  )

  if (!length(files)) {
    stop("No source SVG icons found.")
  }

  dir.create(
    output_dir,
    recursive = TRUE,
    showWarnings = FALSE
  )

  if (identical(
    normalizePath(source_dir),
    normalizePath(output_dir)
  )) {
    stop("The output directory cannot be the source directory.")
  }

  # Generate each branded icon.
  generated <- vapply(files, function(path) {
    svg <- xml2::read_xml(path)
    root <- xml2::xml_root(svg)

    if (xml2::xml_name(root) != "svg") {
      stop("Invalid SVG document: ", basename(path))
    }

    # Read the original SVG canvas.
    viewbox <- xml2::xml_attr(root, "viewBox")

    dimensions <- as.numeric(
      strsplit(trimws(viewbox), "[ ,]+")[[1]]
    )

    if (length(dimensions) != 4L ||
        any(!is.finite(dimensions)) ||
        any(dimensions[3:4] <= 0)) {
      stop("Invalid SVG viewBox: ", basename(path))
    }

    x <- dimensions[1] - padding
    y <- dimensions[2] - padding
    width <- dimensions[3] + 2 * padding
    height <- dimensions[4] + 2 * padding

    # Set output dimensions and padded canvas.
    xml2::xml_set_attr(root, "width", as.character(size))
    xml2::xml_set_attr(root, "height", as.character(size))

    xml2::xml_set_attr(
      root,
      "viewBox",
      paste(x, y, width, height)
    )

    # Replace currentColor with the institutional accent.
    nodes <- c(list(root), as.list(xml2::xml_find_all(root, ".//*")))

    for (node in nodes) {
      for (attribute in c("stroke", "fill", "color")) {
        value <- xml2::xml_attr(node, attribute)

        if (!is.na(value) && value == "currentColor") {
          xml2::xml_set_attr(node, attribute, foreground)
        }
      }
    }

    # Add the institutional background.
    rectangle <- sprintf(
      paste0(
        '<rect xmlns="http://www.w3.org/2000/svg" ',
        'x="%s" y="%s" width="%s" height="%s" ',
        'rx="%s" fill="%s" stroke="none"/>'
      ),
      x, y, width, height, radius, background
    )

    xml2::xml_add_child(
      root,
      xml2::read_xml(rectangle),
      .where = 0
    )

    # Write the branded SVG.
    destination <- file.path(output_dir, basename(path))

    xml2::write_xml(svg, destination)

    destination
  }, character(1), USE.NAMES = FALSE)

  message(
    "Generated ", length(generated),
    " branded SVG icons in ", output_dir
  )

  invisible(generated)
}
