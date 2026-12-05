# Changelog

All notable changes to Reprex Multilingual Panoramic Quarto
are documented in this file.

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
