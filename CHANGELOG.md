## 0.1.2 — 2026-12-06

### Reference implementations

- First public deployment of the 
  [Hungarian Music Dataspace (HUNDb)](https://hundb.hu/en/), 
  demonstrating the multilingual website architecture, custom
  institutional branding, SVG logos and favicons, shared
  bibliographies and embedded discovery applications.

### Added

- Introduced `render_page()` for incremental rendering of
  individual language-specific documents.
- Added automatic language profile selection and incremental
  copying of changed rendered files and supporting assets.
- Preserved combined multilingual publication metadata
  during individual page rendering.
- _Open presentations independently_ middle aligned via 
  .embedded-link in `embedded.css`
- Automatically branded panoramic placeholder banner.
- Configurable banner aspect ratio in `_brand.yml`,
  defaulting to 3:1.
- Support for custom PNG and SVG banner assets without
  modifying shared layout CSS.
- Dedicated `css/application.css` stylesheet for wide embedded 
  web applications, discovery portals, catalogues and dashboards.
- Full-width application frames with viewport-relative height, 
  independently of the embedded presentation layout.

### Fixed

- Corrected the obsolete Hungarian Data homepage
  illustration reference [1](https://github.com/dataobservatory-eu/reprex-multilingual-panoramic-quarto/issues/1).
- Improved vertical spacing between consecutive panoramic
  navigation groups, independently of Quarto's generated
  HTML section hierarchy.
- Aligned panoramic banners, introductory content and
  navigation grids with Quarto's page margins.
- Improved vertical spacing between banners, introductory
  content and navigation groups.
- Removed fixed mobile banner heights in favour of
  responsive aspect ratios.
- Updated `check_site.R` for multilingual website validation,
  including active languages, language-specific Quarto profiles,
  configured branding assets, translated navigation labels,
  local navigation destinations and legal pages.
- Explicit 48-pixel navbar logo dimensions with preserved image proportions,
  improving the display of custom SVG logos.
  
## 0.1.1 — 2026-12-06

Configuration-driven institutional branding and reusable
visual assets.

This release separates institutional visual identity,
language-independent iconography, multilingual editorial
content and website layout.

### Added

#### Institutional branding

- Native Quarto branding configuration in `_brand.yml`.
- Configurable institutional colour palette.
- Shared typography and logo configuration.
- Native Quarto logo and favicon integration.
- Automatic generation of `css/brand.css` from `_brand.yml`.
- Contrast-aware foreground colours for selected interface
  elements.
- Support for light and dark institutional primary colours.

#### Reusable SVG icon library

- Shared library of 33 reusable SVG icons.
- Separate neutral source assets and branded variants.
- Icon catalogue, provenance manifest and third-party
  licence notices.
- Automatic generation of branded SVG illustrations.
- Support for additional custom SVG source icons.
- Configurable icon dimensions, padding and corner radius.
- Language-independent iconography with localised
  navigation labels.

#### Page-specific illustrations

- Optional `icon` property in Quarto document metadata.
- Automatic generation of page-specific illustrations
  using the existing `image` property.
- Support for language-specific destination filenames.
- Preservation of custom illustrations on pages without
  an icon assignment.
- Validation of icon identifiers and SVG destinations.
- Temporary output directories for testing asset generation.

#### Embedded presentations

- Dedicated stylesheet for embedded applications and
  presentations.
- Titleless Technology section with embedded Reveal.js
  presentation navigation.
- Responsive 16:9 presentation canvas.
- Independent access to presentations.
- Brand-aware presentation headings and resource links.

#### R infrastructure

- `update_brand.R` for generating branding CSS.
- `update_icons.R` for generating branded SVG assets.
- `update_page_icons.R` for placing page illustrations.
- Integration of branding and illustration generation
  into the website build workflow.

### Changed

- Institutional colours are maintained in `_brand.yml`
  rather than edited directly in `css/brand.css`.
- Navigation illustrations use language-independent
  source icons.
- Translated navigation labels remain separate from
  SVG illustrations.
- Branding, shared website styling, panoramic layouts,
  embedded layouts and presentation styling have
  distinct responsibilities.
- Existing language configuration is preserved during
  routine website builds.

### Fixed

- Incorrect horizontal alignment of ordinary page titles
  and descriptions.
- Conflicting presentation frame dimensions in shared
  and specialised stylesheets.
- Repeated language configuration errors during
  subsequent website builds.
- Inconsistent Hungarian Data illustration naming.
- Incorrect indentation in software citation metadata.

### Validation

The following functionality was tested locally during
development:

- Native Quarto branding.
- Alternative institutional colour assignments.
- Generation of all 33 branded SVG icons.
- Generation of English and Hungarian page illustrations.
- Language-specific illustration destinations.
- Preservation of pages without icon assignments.
- Multilingual website rendering.
- Panoramic navigation illustrations.
- Embedded presentation layout.
- Ordinary section-page title alignment.

### Known limitations

- Institutional logos, favicons and panoramic banners
  are not automatically regenerated.
- Automatic SVG recolouring requires compatible
  source assets using `currentColor`.
- Homepage navigation cards remain manually maintained.
- Content translation is not automated.
- Language switching links to the corresponding
  language homepage.
- Brand metadata is not automatically synchronised
  with all website metadata.
- Comprehensive accessibility, mobile and cross-browser
  validation remains outstanding.
- Bootstrap and file-validation scripts require further
  synchronisation with the multilingual architecture.


## 0.1.0 — 2026-12-05

Initial internal development release.

This template builds on the author's earlier Quarto 2×2
Website Starter and introduces an independent multilingual
website architecture.

### Added

#### Multilingual architecture

- Configurable active languages and default language.
- English, Hungarian and Dutch language dictionaries.
- Independent language-specific content directories.
- Localised navigation menus and legal footer links.
- Integrated language selector.
- Automatically generated language-specific Quarto profiles.
- R-assisted creation of additional language directories.
- Shared branding, stylesheets and visual assets.

#### Panoramic landing page

- Responsive panoramic landing page with a replaceable
  hero banner.
- Extensible image-based navigation cards.
- Automatic wrapping of additional navigation cards.
- Five example sections: Welcome, Technology, Partners,
  About and Data.
- Reusable SVG navigation illustrations.
- Shared visual identity across language versions.

#### Configurable navigation

- Central navigation configuration in `navigation.yml`.
- Language-specific navigation labels in `languages.yml`.
- Support for internal documents and external websites.
- Configurable navigation order and navbar visibility.
- Optional link targets, including opening external
  destinations in a new browser tab.
- Security and privacy attributes for new-tab links.
- Configuration properties reserved for automatic
  homepage card generation.

#### Rendering and publication

- Independent rendering of active language versions.
- Synchronous Quarto rendering from R.
- Unified multilingual website assembly.
- Reuse of identical shared assets.
- Detection of conflicting shared files.
- Combined website search index.
- Combined sitemap.
- Default language entry point.
- Single `_site/` publication directory.
- Intermediate build cleanup after successful publication.
- Build progress messages and basic publication validation.

#### Presentations and documentation

- Language-specific Reveal.js presentations.
- Shared presentation styling.
- Optional news and resource sections.
- Shared bibliography and citation style directories.
- Reusable funding and acknowledgement components.
- Language-specific legal notice placeholders.

#### Development infrastructure

- R scripts for language configuration and migration.
- R scripts for Quarto profile generation.
- Quarto-compatible YAML writing.
- Multilingual rendering and publication helpers.
- Software and citation metadata.
- Independent README and development history.

### Known limitations

- Homepage navigation cards are still maintained manually.
- Content translation is not automated.
- Language switching links to the corresponding language
  homepage rather than the equivalent current page.
- Bootstrap and file-validation scripts require further
  synchronisation with the multilingual architecture.
- Clean installation from the repository template
  requires further testing.
- Search functionality, accessibility and cross-browser
  compatibility require further validation.
- Legal notices require project-specific verification.

### Development status

This is an internal development release.

Copyright © 2026 Daniel Antal. All rights reserved.

The template has not yet been made available under an
open-source licence.

Third-party icons remain subject to their respective
licences.
