# Quarto 2×2 Website Starter

[![REPREX](https://img.shields.io/badge/technology-reprex-4EC0E4.svg)](https://reprex.nl/)
[![dataobservatory](https://img.shields.io/badge/ecosystem-dataobservatory.eu-3EA135.svg)](https://github.com/dataobservatory-eu/)

A lightweight, reusable Quarto website starter for research
initiatives, observatory modules, partnerships and organisational
websites.

The starter provides two interchangeable homepage layouts,
configurable branding, reusable section pages, presentations,
documentation resources and legal notice placeholders.

**Status:** v0.1.1 — internal development release.
Content, illustrations, logos and legal wording are placeholders.

## Homepage layouts

Two alternative landing page designs are available.

### 2×2 grid

A responsive two-by-two grid of image-based navigation cards
leading to the Welcome, Technology, Partners and About sections.

This layout uses Quarto's native listing functionality and is
particularly suitable for research projects, institutional
websites and smaller initiatives.

### Panoramic landing page

A wide, replaceable hero banner followed by a horizontal row
of four navigation cards and introductory text.

The cards wrap into two columns on smaller screens.
This layout is particularly suitable for cultural institutions,
observatories, collections and projects with a strong visual
identity.

The panoramic layout is a visual landing page, not a catalogue
or search application.

Both layouts share the same branding, navigation, section pages,
presentations and legal notices.

## Quick start

1. Open `quarto_2x2_website.Rproj` in RStudio, or navigate to
   the repository root.
2. Select the preferred homepage layout.
3. Run `quarto preview` in a terminal, or use RStudio's
   Quarto preview.
4. Edit the site title, URL, GitHub links, navigation and
   footer in `_quarto.yml`.
5. Edit the colours in `css/brand.css` and replace the logo,
   favicon and navigation illustrations.
6. Replace the hero banner if using the panoramic layout.
7. Replace placeholder content in `sections/`.
8. Prepare appropriate legal notices under `legal/`
   before publishing.

The committed repository contains the starter assets.
The bootstrap script is not required for normal use of an
existing, complete repository.

## Selecting a homepage layout

The active homepage is always `index.qmd` in the repository root.

Alternative homepage sources are stored in `layouts/` and are
excluded from website rendering. They are intended to be copied
to the repository root, not rendered directly.

### Activate the 2×2 grid

From the repository root, run in R:

```r
file.copy(
  "layouts/grid.qmd",
  "index.qmd",
  overwrite = TRUE
)
```

### Activate the panoramic layout

```r
file.copy(
  "layouts/panoramic.qmd",
  "index.qmd",
  overwrite = TRUE
)
```

Both commands overwrite the active homepage.
Save any customised homepage content before switching layouts.

After selecting a layout, run:

```bash
quarto preview
```

The alternative layouts do not require changes to the global
website configuration or the shared section pages.

## Customising the panoramic banner

The panoramic layout uses:

- `images/hero/banner.svg` — editable vector placeholder.
- `images/hero/banner.png` — active banner image.
- `css/panoramic.css` — banner dimensions and layout rules.

The recommended banner aspect ratio is 3:1, for example
2400 × 800 pixels.

Replace `banner.png` with a project-specific illustration
or photograph. Other image formats can be used by updating
the corresponding background-image path in `css/panoramic.css`.

To regenerate the PNG from the SVG source, use the optional
R package `rsvg`:

```r
rsvg::rsvg_png(
  svg = "images/hero/banner.svg",
  file = "images/hero/banner.png",
  width = 2400,
  height = 800
)
```

The banner is cropped responsively using CSS.
Keep important visual elements away from the image edges.

## Site layout

| Path | Purpose |
|---|---|
| `_quarto.yml` | Global site configuration, metadata, navigation and footer |
| `index.qmd` | Active homepage |
| `layouts/grid.qmd` | Alternative 2×2 homepage source |
| `layouts/panoramic.qmd` | Alternative panoramic homepage source |
| `css/brand.css` | Project-specific colour variables |
| `css/styles.css` | Shared responsive layout and accessibility rules |
| `css/panoramic.css` | Panoramic homepage layout |
| `css/presentation.css` | Presentation-specific styling |
| `sections/welcome.qmd` | Introduction to the project |
| `sections/technology.qmd` | Technology, methods and presentations |
| `sections/partners.qmd` | Partners and collaboration |
| `sections/about.qmd` | Purpose, team and governance |
| `sections/*.svg` | Replaceable navigation illustrations |
| `sections/partners/` | Individual partner pages |
| `images/brand/` | Replaceable logo and favicon |
| `images/hero/` | Panoramic banner assets |
| `presentations/` | Reusable Reveal.js presentations |
| `legal/` | Impressum, privacy and licensing placeholders |
| `posts/` | Optional news and blog posts |
| `resources/` | Optional tutorials and documentation |
| `includes/` | Funding and acknowledgement components |
| `bib/` and `csl/` | Bibliography and citation style sources |
| `R/check_site.R` | Basic file-presence checks |
| `R/source.R` | Starter-assets bootstrap script |
| `R/source_presentations.R` | Presentation asset generation |
| `R/render_site.R` | Site rendering helper |
| `codemeta.json` | Software metadata |
| `CITATION.cff.R` | Citation metadata source script |
| `CHANGELOG.md` | Development and release history |
| `PROJECT_INSTRUCTIONS.md` | ChatGPT project instructions |

## Branding and visual identity

Project-specific colours are defined separately from the
shared layout rules in `css/brand.css`.

The default visual identity uses:

| Variable | Default |
|---|---|
| Primary colour | `#243746` |
| Accent colour | `#F2C230` |
| Link colour | `#806000` |
| Border colour | `#c5cdd3` |

Replace the logo, favicon, navigation illustrations and hero
banner when creating an independent website.

The placeholder SVG illustrations contain static colour
values. Changing the CSS variables does not automatically
recolour these assets.

## Presentations and documentation

The starter includes three placeholder Reveal.js presentations:

- Concepts
- Methods
- Applications

These provide a reusable structure for explaining the
conceptual foundations, methodology and practical applications
of a project.

The presentations can be customised independently of the
homepage layout.

The optional `resources/` directory can be used for tutorials,
specifications, publications and supporting documentation.

Bibliographies and citation styles can be maintained in
`bib/` and `csl/`.

## Making a different website

Create an independent repository from the starter, then:

1. Select the preferred homepage layout.
2. Change the project name, description and site URL.
3. Replace GitHub repository links and footer information.
4. Customise the branding colours and visual assets.
5. Replace the four principal section pages.
6. Add verified partner profiles and funding acknowledgements.
7. Customise or remove the example presentations.
8. Prepare project-specific legal notices.
9. Review all links and render the website.

For the grid homepage, change the card sequence through
`listing.contents` in `index.qmd`.

For the panoramic homepage, edit the navigation card blocks
in `index.qmd`.

Update the corresponding source in `layouts/` if the changes
should be retained when switching layouts later.

The underlying website infrastructure and shared CSS need
not change.

## Validation and rendering

The basic file-presence check requires the R package `here`.

```r
source("R/check_site.R")
```

This checks the principal website files but does not validate
Quarto syntax, rendered appearance or all optional assets.

Preview the website locally:

```bash
quarto preview
```

Render the complete website:

```bash
quarto render
```

The rendered website is written to `_site/`.

Before publication, review desktop and mobile layouts,
navigation links, image cropping, keyboard accessibility,
colour contrast and legal notices.

## Bootstrap and maintenance

The original starter-assets generator is located at
`R/source.R`.

It creates missing assets without overwriting existing
files, although it may extend `.gitignore`.

The bootstrap script currently contains legacy homepage
paths and attribution text from the initial development
version. It requires synchronisation with the current
repository before being used to regenerate missing assets.

For normal use, work directly with the committed source
files.

## Boundaries

- This is a reusable Quarto website starter, not a Quarto
  extension, CMS, catalogue application or R package.
- No additional JavaScript framework is required.
- The alternative homepage sources are not published as
  independent website pages.
- Neither `_site/` nor Quarto cache files should be committed.
- Legal notices are placeholders, not verified legal documents.
- Site owners must verify external links, rights to assets,
  accessibility and privacy disclosures.

## Copyright and development status

Copyright © 2026 Daniel Antal. All rights reserved.

Developed by Daniel Antal.

This repository contains a reusable Quarto website starter
developed from the author's earlier website projects,
including OPEN-HERIT.

Version 0.1.1 is an internal development release.
The starter has not yet been made available under an
open-source licence. Redistribution and reuse require
permission from the copyright holder.

Third-party components and assets remain subject to their
respective licences.

## Development roadmap

- Synchronise the bootstrap script with the current file
  inventory and copyright notices.
- Extend validation to cover both homepage layouts.
- Simplify homepage layout selection.
- Consolidate project naming and branding configuration.
- Improve accessibility and cross-browser compatibility.
- Document deployment workflows.
- Prepare additional reusable landing page layouts.

See [CHANGELOG.md](CHANGELOG.md) for the development history.
