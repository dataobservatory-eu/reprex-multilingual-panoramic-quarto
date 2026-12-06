
# Reprex Multilingual Panoramic Quarto

[![REPREX](https://img.shields.io/badge/technology-reprex-4EC0E4.svg)](https://reprex.nl/)
[![dataobservatory](https://img.shields.io/badge/ecosystem-dataobservatory.eu-3EA135.svg)](https://github.com/dataobservatory-eu/)
[![License: PolyForm Noncommercial 1.0.0](https://img.shields.io/badge/license-PolyForm%20Noncommercial%201.0.0-DB001C.svg)](https://polyformproject.org/licenses/noncommercial/1.0.0/)

A reusable multilingual Quarto website starter for research
initiatives, cultural institutions, observatories, partnerships
and organisational websites.

The template combines a responsive panoramic landing page,
configurable multilingual navigation, native Quarto branding,
automatically branded SVG illustrations, reusable presentations
and documentation resources with a unified website publication
workflow.

**Status:** First noncommercial license, v0.1.2.

Content, illustrations, logos and legal wording are placeholders.

## Institutional implementation and managed services

The Reprex Multilingual Panoramic Quarto infrastructure is available under the [PolyForm Noncommercial License 1.0.0](https://polyformproject.org/licenses/noncommercial/1.0.0).

Eligible institutions may independently adapt, deploy and maintain their websites.

[Reprex B.V.](https://reprex.nl/) offers professional implementation and managed services for research organisations, cultural institutions, observatories and institutional partnerships.

Our services include:

- Website design and institutional branding.
- Multilingual implementation and localisation.
- Scientific citation management and shared bibliographic resources.
- Integration with open science repositories, research data infrastructures and digital humanities repositories.
- Integration of knowledge bases, digital collections and discovery portals.
- Reproducible research documentation, scientific publications and presentations.
- Persistent identifiers, research metadata and publication workflows.
- Website deployment and managed hosting.
- Software maintenance, updates and technical support.
- Custom software development and data infrastructure integration.

Our approach combines open science, semantic interoperability and reproducible publishing with institutional autonomy, portability and long-term sustainability without unnecessary vendor lock-in.

For commissioned implementations, managed services or commercial licensing, please [contact Reprex](https://reprex.nl/contact/).

## Features

- Responsive panoramic landing page.
- Extensible image-based navigation cards.
- Configurable languages and default language.
- Localised navigation menus and legal links.
- Language selector integrated into the navigation bar.
- Internal and external navigation destinations.
- Configurable link targets.
- Native Quarto institutional branding.
- Automatically generated branding CSS.
- Shared library of 33 reusable SVG icons.
- Automatic generation of branded navigation illustrations.
- Language-independent iconography.
- Language-specific content and presentations.
- Embedded presentation and application layouts.
- Combined website search index and sitemap.
- Single publication directory.
- Native Quarto documents and CSS.
- R-assisted configuration and rendering.
- Dedicated wide layout for embedded web applications.
- Support for custom SVG favicons and logo-only navigation bars.

No additional JavaScript framework is required.

## Design principles

The template separates institutional visual identity,
iconography, editorial content and website layout.

| Component | Responsibility |
|---|---|
| `_brand.yml` | Institutional visual identity |
| `languages.yml` | Language configuration and translated labels |
| `navigation.yml` | Navigation destinations and structure |
| `images/icons/source/` | Language-independent iconography |
| Language-specific QMD documents | Editorial content and translations |
| `css/brand.css` | Generated branding variables |
| `css/styles.css` | Shared website styling |
| `css/panoramic.css` | Panoramic landing page layout |
| `css/embedded.css` | Embedded application layout |
| `css/presentation.css` | Reveal.js presentation styling |
| `css/application.css` | Wide embedded web application layout |

Ordinary website customisation should not require changes
to the shared layout stylesheets or rendering infrastructure.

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

Multiple navigation card groups can be introduced,
separated by headings and explanatory text.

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
icon: cpu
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
metadata, while the visible title block is suppressed
by `css/embedded.css`.

The embedded presentation frame maintains a responsive
16:9 aspect ratio.

Individual presentations use a default canvas of
1600 × 900 pixels.

The presentation index provides navigation between
the individual presentations without leaving the
website section.

Presentations can also be opened independently
of the surrounding website.

The embedded layout can be adapted for dashboards,
discovery portals and other web applications.
Application-specific dimensions may be required.

Ordinary content pages retain native Quarto title
alignment and spacing.

### Wide application layout

The template provides a dedicated layout for embedding interactive web applications, discovery portals, digital catalogues, dashboards and faceted search interfaces.

Unlike the embedded presentation layout, which maintains a responsive 16:9 canvas, the application layout uses the available page width and a viewport-relative frame height.

Use the following document metadata for a page located in a language-specific `sections/` directory:

```yaml
---
title: Discovery portal
description: Explore and search our collections.
icon: search
image: discovery-portal.svg
page-layout: full
toc: false
format:
  html:
    css: ../../css/application.css
---
```

Embed the external application using an iframe:

```html
<iframe
  class="application-frame"
  src="https://example.org/application/"
  title="Discovery portal"
  loading="lazy">
</iframe>
```

The application layout uses:

- 90% of the available page width.
- The full width of the main content area.
- A frame height of 85% of the viewport height.
- Borderless iframe presentation.

The ordinary document title and introductory content remain visible.

Provide an independent link to the application wherever possible:

```markdown
[Open the application in a separate tab](https://example.org/application/){target="_blank" rel="noopener noreferrer"}
```

External applications must permit iframe embedding and should be served over HTTPS. Application-specific responsiveness, accessibility and privacy requirements must be reviewed independently.

The stylesheet is applied only to pages that explicitly select the application layout. Ordinary content pages and embedded presentations remain unaffected.

## Requirements

- [Quarto](https://quarto.org/)
- [R](https://www.r-project.org/)
- An editor supporting Quarto documents, such as RStudio
  or Visual Studio Code.

The multilingual configuration, asset generation and
rendering workflow requires the following R packages:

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

To generate the branding assets, update the language-specific
Quarto configurations and render the complete website, run:

```r
source(here::here("R", "build_website.R"))
```

The build script preserves an existing `languages.yml`
configuration.

The completed website is published locally in `_site/`.

Open `_site/index.html` to access the default language version.

## Repository structure

```text
.
├── R/
├── bib/
├── csl/
├── css/
│   ├── brand.css
│   ├── styles.css
│   ├── panoramic.css
│   ├── embedded.css
│   └── presentation.css
├── images/
│   ├── brand/
│   ├── hero/
│   └── icons/
│       ├── source/
│       ├── branded/
│       ├── manifest.yml
│       ├── README.md
│       └── LICENSE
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
├── _brand.yml
├── _quarto.yml
├── _quarto-en.yml
├── _quarto-hu.yml
├── languages.yml
├── navigation.yml
├── index.qmd
├── CITATION.cff
├── codemeta.json
├── CHANGELOG.md
├── LICENSE
└── README.md
```

Language directories contain independently editable content.

Branding, layout rules, bibliographies, citation styles
and build infrastructure are shared across languages.

## Configuration

The website separates global configuration, institutional
branding, language configuration and navigation structure.

| File | Purpose |
|---|---|
| `_quarto.yml` | Shared Quarto configuration and website metadata |
| `_brand.yml` | Institutional colours, typography and visual identity |
| `languages.yml` | Active languages, default language and translated labels |
| `navigation.yml` | Navigation destinations and display preferences |
| `_quarto-<language>.yml` | Generated language-specific Quarto profile |
| `css/brand.css` | Generated branding variables |
| `css/styles.css` | Shared website styling and accessibility rules |
| `css/panoramic.css` | Panoramic homepage layout |
| `css/embedded.css` | Embedded application layout |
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
2. Assign a reusable icon or provide a custom illustration.
3. Add the destination to `navigation.yml`.
4. Add its translated labels to `languages.yml`.
5. Add the homepage card to each language's `index.qmd`,
   if required.
6. Regenerate the branding assets and Quarto profiles.
7. Render the website.

The panoramic layout does not require CSS modifications
when additional cards are introduced.

**Current limitation:** Navbar generation is configuration-driven.
Homepage navigation cards are still maintained manually.
The `card` and `image` properties in `navigation.yml` are
reserved for possible future card generation.

## Branding and visual identity

Institutional visual identity is defined in the native
Quarto `_brand.yml` configuration file.

The configuration supports institutional colours,
typography, logo paths and descriptive brand metadata.

The default visual identity uses:

| Palette entry | Default |
|---|---|
| Institutional colour | `#243746` |
| Accent colour | `#F2C230` |
| Link colour | `#806000` |
| Border colour | `#C5CDD3` |
| Background colour | `#FFFFFF` |
| Foreground colour | `#212529` |

The default typeface is Source Sans Pro.

The institutional palette can be customised without
editing the shared layout stylesheets.

### Generating branding CSS

The `update_brand()` function reads `_brand.yml` and
generates `css/brand.css`.

```r
source(here::here("R", "update_brand.R"))
update_brand()
```

The generated stylesheet includes institutional colours
and contrast-aware foreground colours for selected
interface elements.

Do not edit `css/brand.css` manually.

The branding generator supports six-digit hexadecimal
colours and direct references to named palette entries.

The contrast calculations assist accessible styling but
do not replace comprehensive accessibility testing.

### Institutional logos and favicons

Shared branding assets are located in `images/brand/`.

The native Quarto `_brand.yml` configuration identifies the logo assets used in website and presentation layouts.

#### Generated default assets

The `update_logo()` function generates a default institutional logo and favicon using the configured institutional colour palette.

| Asset | Purpose |
|---|---|
| `logo-source.svg` | Source artwork for automatic branding |
| `logo-default.svg` | Automatically branded default logo |
| `favicon-default.png` | Automatically generated default favicon |

The default assets are regenerated during the complete website build.

#### Custom institutional assets

Custom institutional logos and favicons should use independent filenames, for example:

- `images/brand/logo.svg`
- `images/brand/favicon.svg`

These assets are not overwritten or recoloured by the default logo generator.

SVG logos are recommended for resolution-independent rendering.

#### Navbar branding

The navigation bar can display a textual project title, an institutional logo, or both.

To replace the visible navigation title with a custom institutional logo, configure the existing `website` section of `_quarto.yml`:

```yaml
website:
  title: PROJECT NAME
  favicon: images/brand/favicon.svg
  navbar:
    logo: images/brand/logo.svg
    logo-alt: Project name
    title: false
```

Preserve any existing navigation and footer configuration.

The website title remains available for document metadata, while the visible navigation title is replaced by the logo.

The shared stylesheet defines a 48 × 48 pixel navbar logo area and preserves the original image proportions.

For navigation bars using a dark institutional background, an inverse logo with light foreground elements may provide better contrast. The favicon and navbar logo can use different artwork.

Custom logos and favicons are shared across all language versions.

### Brand metadata

The brand configuration can contain institutional names,
descriptions, keywords and website links.

Website publication metadata is maintained separately
in `_quarto.yml`.

Automatic synchronisation of these metadata sources is
not yet implemented.

### Panoramic banner

The panoramic banner is automatically generated using the
institutional colour palette.

The banner proportions can be configured in `_brand.yml`:

```yaml
defaults:
  bootstrap:
    defaults:
      banner-aspect-ratio: "3 / 1"
```

Custom banner assets can be placed in:

- `images/hero/banner.png`
- `images/hero/banner.svg`

Custom assets take precedence over the automatically
generated `images/hero/placeholder.svg`.

Images retain their original proportions and are cropped
to fill the configured banner area. For best results,
match the image aspect ratio to the configured ratio.

The banner, introductory content and navigation grids
share Quarto's page margins.

After replacing, renaming or deleting banner assets,
perform a complete website render. Incremental page
rendering does not remove obsolete published assets.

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

The `branded/` directory contains automatically generated
variants adapted to the institutional colour palette.

The [icon catalogue](images/icons/README.md) provides
visual previews, filenames and suggested applications.

The `manifest.yml` file records the available icons,
their intended uses and provenance.

#### Generating branded icons

The `update_icons()` function reads the source SVG
library and institutional branding configuration.

```r
source(here::here("R", "update_icons.R"))
update_icons()
```

The generator:

- Reads the SVG source files.
- Resolves institutional primary and secondary colours.
- Replaces supported `currentColor` attributes.
- Adds an institutional background.
- Applies configurable padding and rounded corners.
- Writes branded SVG files.

The default output dimensions are 160 × 160 pixels.

The source assets remain unchanged.

Generated icons are written to `images/icons/branded/`.

The generator scans the source directory, allowing
additional compatible SVG icons to be introduced.

#### Assigning icons to pages

A section page can select an icon using its YAML metadata.

For example:

```yaml
---
title: Data
description: Project data and datasets
icon: database
image: data.svg
---
```

The `icon` property identifies a source icon without
its filename extension.

The `image` property identifies the destination
illustration relative to the section page.

Run:

```r
source(here::here("R", "update_page_icons.R"))
update_page_icons()
```

The function reads the metadata of section pages in
all active language directories.

It copies the selected branded icon to the corresponding
page illustration destination.

For example:

```text
images/icons/branded/database.svg
en/sections/data.svg
hu/sections/data.svg
```

The presence of an `icon` property explicitly authorises
regeneration and replacement of the corresponding SVG.

Pages without an `icon` property are skipped.

The destination must be a local SVG filename.

#### Example icon assignments

| Section | Icon identifier |
|---|---|
| Welcome | `house` |
| Technology | `cpu` |
| Partners | `handshake` |
| About | `info` |
| Data | `database` |
| Library | `library` |
| Office | `building` |
| Knowledge base | `network` |
| Query service | `terminal` |
| Discovery portal | `search` |
| Music | `music-note` |
| Audiovisual | `film` |
| Publications | `book-open` |
| Visual art | `image` |
| Documentation | `file-text` |
| Rights and data | `scale` |

#### Multilingual navigation illustrations

Icons are language-independent.

Translated navigation labels are maintained separately
from the SVG illustrations.

For example, the English homepage can contain:

```markdown
::: {.panoramic-card}
[![](sections/data.svg){fig-alt=""}](sections/data.qmd)

[Data](sections/data.qmd)
:::
```

The Hungarian homepage can contain:

```markdown
::: {.panoramic-card}
[![](sections/data.svg){fig-alt=""}](sections/data.qmd)

[Adatok](sections/data.qmd)
:::
```

Both pages use the same icon and institutional colours.

The localised labels remain editable as ordinary
Markdown text.

Language-specific SVG source assets are unnecessary
for ordinary navigation cards.

#### Custom illustrations

Custom illustrations can be maintained independently
of the reusable icon library.

| Illustration type | Automatic branding |
|---|---|
| Standard source SVG icon | Yes |
| Compatible custom SVG in the source library | Yes |
| Independent SVG without an icon assignment | No |
| PNG, JPEG or WebP illustration | No |
| Institutional logo or favicon | No |

To preserve a custom illustration, omit the `icon`
property from the page metadata.

For example:

```yaml
image: collection.jpg
```

To introduce a reusable custom icon, add a compatible
SVG to `images/icons/source/` and assign its identifier
in the relevant page metadata.

Custom source icons should use `currentColor` for
recolourable elements and should not contain a fixed
institutional background.

Update the icon catalogue, provenance manifest and
licence notices when introducing additional assets.

#### Testing alternative branding

The asset-generation functions support temporary
output directories.

```r
update_icons(
  output_dir = here::here("tmpicons")
)

update_page_icons(
  icon_dir = here::here("tmpicons"),
  output_dir = here::here("tmpicons", "pages")
)
```

This allows alternative institutional colours and
page illustrations to be inspected without replacing
the production assets.

The temporary directory can be removed after testing.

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

The presentation index can be embedded within a website
section using the dedicated embedded layout.

The optional `resources/` directories can be used for
tutorials, specifications, publications and supporting
documentation.

The optional `posts/` directories can be used for news
and blog posts.

Bibliographies and citation styles are maintained in
the shared `bib/` and `csl/` directories.

## R infrastructure

The `R/` directory contains the configuration, maintenance,
asset-generation and rendering scripts.

| Script | Purpose |
|---|---|
| `configure_languages.R` | Create the language configuration |
| `create_languages.R` | Create or migrate language directories |
| `update_language_paths.R` | Adjust paths to shared assets |
| `update_brand.R` | Generate branding CSS |
| `update_icons.R` | Generate branded SVG icons |
| `update_page_icons.R` | Generate page-specific illustrations |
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

### Build workflow

The website build script coordinates:

1. Initial language configuration, if required.
2. Creation or migration of language directories.
3. Updating paths to shared assets.
4. Generation of branding CSS.
5. Generation of branded SVG icons.
6. Generation of page-specific illustrations.
7. Generation of language-specific Quarto profiles.
8. Rendering and assembly of the multilingual website.

For routine website builds, run:

```r
source(here::here("R", "build_website.R"))
```

### Rebranding an existing website

After changing `_brand.yml`, regenerate the branding
assets and render the website:

```r
source(here::here("R", "update_brand.R"))
source(here::here("R", "update_icons.R"))
source(here::here("R", "update_page_icons.R"))
source(here::here("R", "render_site.R"))

update_brand()
update_icons()
update_page_icons()
render_site()
```

The shared layout stylesheets do not need to be changed.

Replace independent illustrations, logos, favicons
and banners separately where required.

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

Neither `_site/`, `_build/`, `tmpicons/` nor Quarto cache
files should be committed to the repository.

## Making an independent website

Create an independent repository from this starter, then:

1. Configure the active languages and default language.
2. Change the project name, description and site URL.
3. Replace GitHub links and footer information.
4. Configure the navigation destinations.
5. Customise the institutional branding in `_brand.yml`.
6. Replace the institutional logo and favicon.
7. Replace the panoramic banner.
8. Replace and translate the example section pages.
9. Assign reusable icons or provide custom illustrations.
10. Customise the language-specific homepage cards.
11. Add verified partner profiles and funding acknowledgements.
12. Customise or remove the example presentations.
13. Prepare project-specific legal notices.
14. Run the website build script.
15. Review the complete multilingual website.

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
- Branding colours and generated illustrations.
- Institutional logos and favicons.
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
- Homepage navigation card generation is not automated.
- Automatic branding is limited to supported CSS variables
  and compatible SVG source icons.
- Logos, favicons and panoramic banners are maintained
  independently.
- The alternative layouts retained from the original
  starter are not the active multilingual homepages.
- No additional JavaScript framework is required.
- Site owners must verify external links, rights to assets,
  accessibility and privacy disclosures.
  
## Reference implementations

The template is being validated through independent institutional website implementations.

| Website | Application | Status |
|---|---|---|
| [HUNDb](https://hundb.hu/en/) | Hungarian Music Dataspace | First public deployment |

HUNDb demonstrates multilingual publication, custom institutional branding, embedded discovery applications, knowledge base integration and shared bibliographic resources.

Experience from institutional implementations informs the continued development of the reusable template.

## Related projects

This template builds on the author's earlier website
development work.

- [Quarto 2×2 Website Starter](https://github.com/Eviota/quarto_2x2_website)
- [OPEN-HERIT](https://github.com/dataobservatory-eu/open-herit)
- [Reprex](https://reprex.nl/)
- [Data Observatory](https://dataobservatory.eu/)

The original Quarto 2×2 Website Starter remains a separate,
lightweight monolingual website starter.

## Citation

Software citation metadata is provided in
[CITATION.cff](CITATION.cff).

Machine-readable software metadata is provided in
[codemeta.json](codemeta.json).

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

- Validate branding against existing institutional
  visual identities.
- Improve institutional logo and favicon generation.
- Synchronise brand metadata and website metadata.
- Improve language configuration and validation.
- Simplify adding and removing language versions.
- Evaluate optional homepage navigation card generation.
- Synchronise the bootstrap script with the multilingual
  repository structure.
- Extend website validation.
- Improve accessibility and cross-browser compatibility.
- Validate mobile and embedded application layouts.
- Document static website deployment workflows.
- Validate a clean installation from the repository template.

See [CHANGELOG.md](CHANGELOG.md) for the development history.
