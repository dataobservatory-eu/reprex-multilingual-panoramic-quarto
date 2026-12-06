# Reprex Multilingual Panoramic Quarto

[![REPREX](https://img.shields.io/badge/technology-reprex-4EC0E4.svg)](https://reprex.nl/)
[![dataobservatory](https://img.shields.io/badge/ecosystem-dataobservatory.eu-3EA135.svg)](https://github.com/dataobservatory-eu/)

A reusable multilingual Quarto website starter for research
initiatives, cultural institutions, observatories, partnerships
and organisational websites.

The template combines a responsive panoramic landing page,
configurable multilingual navigation, shared visual identity,
reusable presentations and documentation resources with a
unified website publication workflow.

**Status:** Internal development, preparing v0.1.0.

Content, illustrations, logos and legal wording are placeholders.

## Features

- Responsive panoramic landing page.
- Extensible image-based navigation cards.
- Configurable languages and default language.
- Localised navigation menus and legal links.
- Language selector integrated into the navigation bar.
- Internal and external navigation destinations.
- Configurable link targets.
- Shared branding, illustrations and visual assets.
- Language-specific content and presentations.
- Combined website search index and sitemap.
- Single publication directory.
- Native Quarto documents and CSS.
- R-assisted configuration and rendering.

No additional JavaScript framework is required.

## Panoramic landing page

The homepage consists of a wide, replaceable hero banner,
image-based navigation cards and introductory text.

The example website contains five principal sections:

- Welcome
- Technology
- Partners
- About
- Data

The number of sections is not fixed. Additional navigation
cards automatically wrap into new rows.

The desktop layout uses four columns. On smaller screens,
the cards are arranged in two columns.

The panoramic layout is a visual landing page, not a
catalogue or search application.

### Embedded presentation layout

The template supports titleless embedded presentation
pages that retain the website navigation bar while
maximising the space available for presentation content.

The Technology section demonstrates this layout.

Use the following document metadata:

```yaml
---
title: Technology
image: technology.svg
description: Methods, tools, documentation, and resources
page-layout: custom
title-block: false
format:
  html:
    css: ../../css/embedded.css
---
```

Embed the presentation index using an iframe:

```html
<iframe
  src="../presentations/index.html"
  title="Technology and learning resources"
  class="presentation-frame"
  allowfullscreen>
</iframe>
```

The title and description are retained as document
metadata, but the visible title block is suppressed.

The shared `css/embedded.css` stylesheet controls
the embedded presentation layout.

Presentations use a standard 16:9 aspect ratio,
with a default canvas of 1600 × 900 pixels.

The presentation index provides navigation between
the individual presentations without leaving the
website section.

Presentations can also be opened independently
of the surrounding website.

The embedded layout can be adapted for dashboards,
discovery portals and other web applications.
Application-specific dimensions may be required.

## Requirements

- [Quarto](https://quarto.org/)
- [R](https://www.r-project.org/)
- An editor supporting Quarto documents, such as RStudio
  or Visual Studio Code.

The multilingual configuration and rendering workflow
requires the following R packages:

```r
install.packages(c(
  "here",
  "yaml",
  "quarto",
  "jsonlite",
  "xml2"
))
```

The optional `rsvg` package can be used to convert SVG
illustrations into PNG images.

## Quick start

Create an independent repository from this starter and
open the RStudio project or navigate to the repository root.

The example website is configured with Hungarian and English
language versions, with Hungarian as the default language.

Generate the language-specific Quarto configurations:

```r
source(here::here("R", "update_quarto.R"))
update_quarto()
```

Render and assemble the complete multilingual website:

```r
source(here::here("R", "render_site.R"))
render_site()
```

The completed website is published locally in `_site/`.

Open `_site/index.html` to access the default language version.

## Repository structure

```text
.
├── R/
├── bib/
├── csl/
├── css/
├── images/
│   ├── brand/
│   └── hero/
├── layouts/
├── en/
│   ├── includes/
│   ├── legal/
│   ├── posts/
│   ├── presentations/
│   ├── resources/
│   ├── sections/
│   └── index.qmd
├── hu/
│   ├── includes/
│   ├── legal/
│   ├── posts/
│   ├── presentations/
│   ├── resources/
│   ├── sections/
│   └── index.qmd
├── _quarto.yml
├── _quarto-en.yml
├── _quarto-hu.yml
├── languages.yml
├── navigation.yml
└── index.qmd
```

Language directories contain independently editable content.

Branding, layout rules, bibliographies, citation styles
and build infrastructure are shared across languages.

## Configuration

The website separates global configuration, language
configuration and navigation structure.

| File | Purpose |
|---|---|
| `_quarto.yml` | Shared Quarto configuration and website metadata |
| `languages.yml` | Active languages, default language and translated labels |
| `navigation.yml` | Navigation destinations and display preferences |
| `_quarto-<language>.yml` | Generated language-specific Quarto profile |
| `css/brand.css` | Project-specific visual identity |
| `css/styles.css` | Shared layout and accessibility rules |
| `css/panoramic.css` | Panoramic homepage layout |
| `css/presentation.css` | Presentation-specific styling |

The language-specific Quarto profiles are generated from
the shared configuration files.

Regenerate these profiles after changing the language
or navigation configuration.

## Language configuration

The `languages.yml` file defines the active languages,
the default language and the language dictionaries.

The example configuration uses:

```yaml
default: hu
active:
- hu
- en
```

Each language dictionary contains:

- Language name.
- Locale.
- Navigation labels.
- Legal footer labels.
- Interface labels.

English, Hungarian and Dutch dictionaries are included.

Additional languages can be defined by extending the
configuration with the corresponding translated labels.

Language-specific content is stored in directories named
after the language code.

For example:

```text
en/sections/technology.qmd
hu/sections/technology.qmd
```

The filenames remain consistent across languages, while
the titles, descriptions and content can be translated
independently.

The language selector links to the homepage of each
active language version.

Content translation is not automated.

## Navigation configuration

The `navigation.yml` file defines the navigation destinations
and their order.

For example:

```yaml
home:
  href: index.qmd
  navbar: true
  card: false

technology:
  href: sections/technology.qmd
  image: sections/technology.svg
  navbar: true
  card: true

data:
  href: sections/data.qmd
  image: sections/data.svg
  navbar: true
  card: true
```

The configuration supports the following properties:

| Property | Purpose |
|---|---|
| `href` | Internal document path or external URL |
| `image` | Homepage navigation illustration |
| `navbar` | Include the destination in the navigation bar |
| `card` | Intended homepage card visibility |
| `target` | Optional link target |

The translated navigation labels are maintained in
`languages.yml`.

Internal document paths are resolved relative to the
corresponding language directory.

Absolute URLs are preserved.

### External navigation

A navigation destination does not require a local Quarto
document.

For example:

```yaml
reprex:
  href: https://reprex.nl/
  navbar: true
  card: false
  target: "_blank"
```

This creates a navigation menu item linking to the Reprex
website in a new browser tab.

External destinations can be used to connect related
observatories, institutional websites, applications,
repositories and other online services.

### Adding a section

To add another internal section:

1. Create the corresponding `.qmd` document in each
   active language directory.
2. Add the navigation illustrations, if required.
3. Add the destination to `navigation.yml`.
4. Add its translated labels to `languages.yml`.
5. Add the homepage card to each language's `index.qmd`,
   if required.
6. Regenerate the Quarto profiles and render the website.

The panoramic layout does not require CSS modifications
when additional cards are introduced.

**Current limitation:** Navbar generation is configuration-driven.
Homepage navigation cards are still maintained manually.
Automatic card generation from the `card` and `image`
properties is planned.

## Branding and visual identity

Project-specific colours are defined separately from
the shared layout rules in `css/brand.css`.

The default visual identity uses:

| Variable | Default |
|---|---|
| Primary colour | `#243746` |
| Accent colour | `#F2C230` |
| Link colour | `#806000` |
| Border colour | `#c5cdd3` |

Shared branding assets are located in `images/brand/`.

Replace the logo and favicon when creating an independent
website.

Navigation illustrations are stored in the corresponding
language-specific `sections/` directories.

The placeholder SVG illustrations contain static colour
values. Changing the CSS variables does not automatically
recolour these assets.

### Panoramic banner

The panoramic layout uses:

- `images/hero/banner.svg` — editable vector placeholder.
- `images/hero/banner.png` — active banner image.
- `css/panoramic.css` — banner dimensions and layout rules.

The recommended banner aspect ratio is 3:1, for example
2400 × 800 pixels.

Replace `banner.png` with a project-specific illustration
or photograph.

To regenerate the PNG from the SVG source, use:

```r
rsvg::rsvg_png(
  svg = here::here("images", "hero", "banner.svg"),
  file = here::here("images", "hero", "banner.png"),
  width = 2400,
  height = 800
)
```

The banner is cropped responsively using CSS.

Keep important visual elements away from the image edges.

### Reusable SVG icon library

The template includes a shared collection of 33 reusable
SVG icons for research, cultural heritage, music, data
infrastructure and institutional websites.

The collection covers four principal areas:

- Navigation and organisation.
- Technology and data.
- Cultural collections.
- Research and knowledge.

The icons are primarily derived from the
[Lucide icon library](https://lucide.dev/icons/).

#### Directory structure

```text
images/icons/
├── LICENSE
├── README.md
├── manifest.yml
├── source/
└── branded/
```

The `source/` directory contains neutral SVG assets
using `currentColor`.

The `branded/` directory contains variants adapted to
the default institutional colour palette.

Both language versions can use the same illustrations,
avoiding unnecessary duplication of visual assets.

The [icon catalogue](images/icons/README.md) provides
visual previews, filenames and suggested applications.

The `manifest.yml` file records the available icons,
their intended uses and provenance.

#### Using icons

Icons can be used in navigation cards, content pages,
documentation and Reveal.js presentations.

For example, a panoramic navigation card in a
language-specific `index.qmd` can use a shared icon:

```markdown
::: {.panoramic-card}
[![](../images/icons/branded/database.svg){fig-alt=""}](sections/data.qmd)

[Data](sections/data.qmd)
:::
```

The icon library can be extended independently of the
website layout and navigation configuration.

#### Rebranding

Source SVG assets are retained separately from their
branded variants to support reproducible recolouring.

Automatic generation of branded SVG variants from
`_brand.yml` is planned.

Project-specific illustrations and institutional logos
can be maintained alongside the reusable icon library.

#### Licensing

Third-party icons remain subject to their original
licences, including the ISC and MIT licences.

The applicable copyright and licence notices are
retained in [images/icons/LICENSE](images/icons/LICENSE).

The third-party icon licences are independent of the
copyright and licensing conditions of the website
starter itself.

## Presentations and documentation

Each language version includes three placeholder
Reveal.js presentations:

- Concepts
- Methods
- Applications

These provide a reusable structure for explaining the
conceptual foundations, methodology and practical
applications of a project.

Presentation styling is shared across languages.

The optional `resources/` directories can be used for
tutorials, specifications, publications and supporting
documentation.

The optional `posts/` directories can be used for news
and blog posts.

Bibliographies and citation styles are maintained in
the shared `bib/` and `csl/` directories.

## R infrastructure

The `R/` directory contains the configuration, maintenance
and rendering scripts.

| Script | Purpose |
|---|---|
| `configure_languages.R` | Create the language configuration |
| `create_languages.R` | Create or migrate language directories |
| `update_language_paths.R` | Adjust paths to shared assets |
| `update_quarto.R` | Generate language-specific Quarto profiles |
| `write_quarto_yaml.R` | Write Quarto-compatible YAML |
| `render_site.R` | Render and assemble the multilingual website |
| `build_website.R` | Website build orchestration |
| `check_site.R` | Basic website file checks |
| `source.R` | Original starter-assets bootstrap script |
| `source_presentations.R` | Presentation asset generation |

The committed repository contains the example website
and its assets.

The bootstrap script is not required for normal use
of an existing, complete repository.

The original bootstrap and validation scripts require
further synchronisation with the multilingual architecture.

## Rendering and publication

Each active language is rendered independently using
a generated Quarto profile.

The intermediate language builds are assembled into
a single publication directory.

The rendering workflow:

1. Validates the language configuration.
2. Renders each active language.
3. Validates the rendered language homepages.
4. Combines the language-specific websites.
5. Reuses identical shared assets.
6. Combines the search indexes.
7. Combines the sitemap entries.
8. Creates the default language entry point.
9. Validates and publishes the assembled website.
10. Removes intermediate build files after success.

The resulting publication structure is:

```text
_site/
├── index.html
├── en/
│   ├── index.html
│   └── ...
├── hu/
│   ├── index.html
│   └── ...
├── css/
├── images/
├── site_libs/
├── search.json
├── sitemap.xml
└── robots.txt
```

The root `index.html` redirects visitors to the configured
default language.

The entire `_site/` directory can be deployed to a
static website hosting service.

Intermediate builds are stored in `_build/`.

Neither `_site/`, `_build/` nor Quarto cache files
should be committed to the repository.

## Making an independent website

Create an independent repository from this starter, then:

1. Configure the active languages and default language.
2. Change the project name, description and site URL.
3. Replace GitHub links and footer information.
4. Configure the navigation destinations.
5. Customise the branding colours and visual assets.
6. Replace the panoramic banner.
7. Replace and translate the example section pages.
8. Add verified partner profiles and funding acknowledgements.
9. Customise or remove the example presentations.
10. Prepare project-specific legal notices.
11. Regenerate the Quarto profiles.
12. Render and review the complete multilingual website.

The underlying website infrastructure and shared
layout rules need not change for ordinary customisation.

## Validation

Before publishing an independent website, review:

- All active language homepages.
- Internal and external navigation links.
- Language switching.
- Default language redirection.
- Desktop and mobile layouts.
- Keyboard accessibility and colour contrast.
- Image cropping and alternative text.
- Website search functionality.
- Sitemap and website metadata.
- Presentation links and shared assets.
- Legal notices and privacy disclosures.

The site URL in `_quarto.yml` must be updated before
publication to ensure that generated website metadata
and sitemap URLs refer to the correct website.

The example legal notices are placeholders, not
verified legal documents.

## Boundaries

- This is a reusable Quarto website starter, not a
  Quarto extension, CMS, catalogue application or R package.
- Content translation is not automated.
- Homepage navigation card generation is not yet automated.
- The alternative layouts retained from the original
  starter are not the active multilingual homepages.
- No additional JavaScript framework is required.
- Site owners must verify external links, rights to assets,
  accessibility and privacy disclosures.

## Related projects

This template builds on the author's earlier website
development work.

- [Quarto 2×2 Website Starter](https://github.com/Eviota/quarto_2x2_website)
- [OPEN-HERIT](https://github.com/dataobservatory-eu/open-herit)
- [Reprex](https://reprex.nl/)
- [Data Observatory](https://dataobservatory.eu/)

The original Quarto 2×2 Website Starter remains a separate,
lightweight monolingual website starter.

## Copyright and development status

Copyright © 2026 Daniel Antal. All rights reserved.

Developed by Daniel Antal.

This repository contains a reusable multilingual Quarto
website starter developed from the author's earlier
website projects.

The starter is currently under internal development.
It has not yet been made available under an open-source
licence.

Redistribution and reuse require permission from the
copyright holder.

Third-party components and assets remain subject to
their respective licences.

## Development roadmap

- Generate homepage navigation cards from `navigation.yml`.
- Improve language configuration and validation.
- Simplify adding and removing language versions.
- Improve language-specific branding options.
- Synchronise the bootstrap script with the multilingual
  repository structure.
- Extend website validation.
- Improve accessibility and cross-browser compatibility.
- Document static website deployment workflows.
- Validate a clean installation from the repository template.
- Prepare the initial v0.1.0 release.

See [CHANGELOG.md](CHANGELOG.md) for the development history.
