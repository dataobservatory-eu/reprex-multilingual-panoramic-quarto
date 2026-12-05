# source.R — bootstrap missing files for quarto_2x2_website

# Locate the project root using here
here::i_am("R/source.R")
root <- here::here()

# Run from the repository root in RStudio: source("R/source.R")
# Existing starter assets are never overwritten; .gitignore may be extended.

if (!file.exists(here::here("_quarto.yml"))) {
  stop("Cannot find _quarto.yml in the project root: ", root)
}

assets <- list(
  "index.qmd" = "---\npage-layout: full\nlisting:\n  contents:\n    - sections/home.qmd\n    - sections/technology.qmd\n    - sections/partners.qmd\n    - sections/about.qmd\n  type: grid\n  grid-columns: 2\n  sort: false\n  fields: [image, title]\n  image-height: 200px\n---\n",
  "css/brand.css" = "/* Site-specific variables. Change this file when rebranding. */\n:root {\n  --brand-primary: #243746;\n  --brand-accent: #F2C230;\n  --brand-link: #806000;\n  --brand-border: #c5cdd3;\n  --brand-shadow: rgba(36, 55, 70, 0.18);\n}\n",
  "css/styles.css" = "/* Shared template layout, adapted from OPEN-HERIT (GPL-3.0). */\n/* Branding variables are defined separately in css/brand.css. */\n\n/* Navigation */\n.navbar { min-height: 72px; background: var(--brand-primary) !important; }\n.navbar-brand { font-weight: 800; }\n.navbar .navbar-brand, .navbar .nav-link { color: #fff !important; }\n.navbar-nav { gap: 1.4rem; }\n.navbar .nav-link.active, .navbar .nav-link:hover,\n.navbar .navbar-brand:hover { color: var(--brand-accent) !important; }\n\n/* Content */\na:not(.nav-link):not(.navbar-brand):not(.btn) { color: var(--brand-link); }\na:focus-visible, .quarto-grid-item a:focus-visible {\n  outline: 3px solid var(--brand-accent);\n  outline-offset: 3px;\n}\n:not(pre) > code {\n  color: var(--brand-accent);\n  background: var(--brand-primary);\n  padding: 2px 5px;\n  border-radius: 3px;\n}\n\n/* Responsive two-by-two homepage grid */\n#listing-listing { max-width: 1000px; margin: 0 auto; }\n.quarto-grid-item {\n  border-color: var(--brand-border);\n  transition: transform 0.25s ease, box-shadow 0.25s ease;\n}\n.quarto-grid-item .card-img-top {\n  border-radius: 8px;\n  object-fit: cover;\n  border: 1px solid var(--brand-border);\n  box-sizing: border-box;\n  transition: filter 0.3s ease;\n}\n.quarto-grid-item .card-title { font-weight: 600; }\n.quarto-grid-item:hover {\n  transform: translateY(-5px);\n  box-shadow: 0 8px 20px var(--brand-shadow);\n  border-color: var(--brand-accent);\n}\n.quarto-grid-item:hover .card-img-top { filter: brightness(1.05); }\n\n/* Reading and footer */\nmain.content { min-width: 0; }\n.nav-footer { border-top: 1px solid var(--brand-border); }\n\n@media (prefers-reduced-motion: reduce) {\n  .quarto-grid-item, .quarto-grid-item .card-img-top {\n    transition: none;\n  }\n  .quarto-grid-item:hover { transform: none; }\n}\n",
  "sections/home.qmd" = "---\ntitle: Home\ntitle-block: false\ndescription: An introduction to the project\nimage: home.svg\npage-layout: full\n---\n\n:::: {.columns}\n::: {.column width=\"40%\"}\n![](../images/brand/logo.svg){width=\"100%\" fig-alt=\"Replaceable project logo placeholder\"}\n:::\n::: {.column width=\"60%\"}\n## Welcome to PROJECT NAME\n\nIntroduce your organisation, research project, or observatory module in two or three concise paragraphs. Explain the problem you address, whom you serve, and why your approach matters.\n\nThis is starter content. Replace it before publishing.\n:::\n::::\n",
  "sections/about.qmd" = "---\ntitle: About\ntitle-block: false\ndescription: Purpose, team, and governance\nimage: about.svg\npage-layout: full\n---\n\n## About PROJECT NAME\n\nDescribe the initiative's purpose, origins, responsible organisation, and governance. Distinguish current capabilities from future ambitions.\n\n### Mission\n\nReplace this text with a clear statement of the project's mission.\n\n### Who is responsible?\n\nIdentify the legal entity responsible for the website and link to [the impressum](../legal/impressum.qmd).\n",
  "sections/technology.qmd" = "---\ntitle: Technology\nimage: technology.svg\ndescription: Methods, tools, documentation, and resources\npage-layout: full\n---\n\n## Technology and resources\n\nExplain the principal technical or methodological components here. Prefer links to maintained specifications and repositories over claims about unimplemented functionality.\n\nVisit the [resources page](../resources/index.qmd) for supporting documentation.\n",
  "sections/partners.qmd" = "---\ntitle: Partners\nimage: partners.svg\ndescription: Organisations and collaboration\npage-layout: full\n---\n\n## Partners\n\nExplain the collaboration model, and describe each partner's role accurately. Only list organisations that have agreed to be identified.\n\n### Example partner\n\n[Example partner profile](partners/example.qmd) is a placeholder for the structure of individual partner pages. Remove it before publishing.\n",
  "sections/partners/example.qmd" = "---\ntitle: Example Partner\ndescription: Placeholder partner profile — not a real endorsement\n---\n\nThis is an illustrative structure for an individual partner description. Replace this file with a verified partner profile, or delete it before launch.\n",
  "legal/impressum.qmd" = "---\ntitle: Impressum\n---\n\n**Template only — not a completed legal notice. Do not publish without review.**\n\n| Field | Details |\n|---|---|\n| Responsible legal entity | [LEGAL ENTITY NAME] |\n| Registered address | [STREET, CITY, COUNTRY] |\n| Registration number | [REGISTRATION NUMBER] |\n| Contact email | [EMAIL] |\n| Authorised representative | [NAME / ROLE] |\n\nAdd any mandatory disclosures required in the relevant jurisdiction.\n",
  "legal/privacy.qmd" = "---\ntitle: Privacy\n---\n\n**Template only — not a privacy policy. Do not publish without review.**\n\nIdentify the data controller, purposes, legal bases, retention periods, hosting, analytics, embedded services, contact details, and applicable individual rights based on the actual website configuration. Do not assume a static Quarto site collects no personal data.\n",
  "legal/licensing.qmd" = "---\ntitle: Licensing and attribution\n---\n\nThis starter is derived in part from the [OPEN-HERIT website source](https://github.com/dataobservatory-eu/open-herit/), distributed under GPL-3.0. See the repository's `LICENSE` file.\n\nAdd the licences, copyright owners, attributions, and reuse conditions for original text, illustrations, photographs, logos, and datasets. Do not presume project logos or third-party assets are available for reuse.\n",
  "posts/index.qmd" = "---\ntitle: Updates\n---\n\nUse this folder for news, blog posts, or project updates. This page is not in the default navigation; add it to `_quarto.yml` when you are ready to publish posts.\n",
  "resources/index.qmd" = "---\ntitle: Resources\n---\n\nUse this folder for tutorials, project documentation, specifications, publications, presentations, and data resources.\n",
  "includes/funding.qmd" = "<!-- Replace with validated funding acknowledgement if applicable. -->\n",
  "includes/acknowledgement.qmd" = "<!-- Replace with an approved acknowledgement, if applicable. -->\n",
  "bib/README.md" = "# Bibliographies\n\nPlace thematic BibLaTeX/BibTeX files here, preserving citation keys and licensing.\n",
  "csl/README.md" = "# Citation styles\n\nPlace CSL styles here when needed, with attribution.\n",
  "R/check_site.R" = "# Lightweight local checks; run with source(\"R/check_site.R\").\nrequired <- c(\n  \"_quarto.yml\", \"index.qmd\", \"css/brand.css\", \"css/styles.css\",\n  \"sections/home.qmd\", \"sections/about.qmd\",\n  \"sections/technology.qmd\", \"sections/partners.qmd\",\n  \"legal/impressum.qmd\", \"legal/privacy.qmd\",\n  \"legal/licensing.qmd\", \"images/brand/favicon.png\"\n)\nmissing <- required[!file.exists(file.path(here::here(), required))]\nif (length(missing)) {\n  stop(\"Missing files: \", paste(missing, collapse = \", \"))\n}\nmessage(\"Starter files present. Review legal and branding placeholders.\")\n",
  "images/brand/logo.svg" = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"640\" height=\"360\" viewBox=\"0 0 640 360\" role=\"img\" aria-label=\"Generic placeholder project logo\">\n  <rect width=\"640\" height=\"360\" rx=\"18\" fill=\"#243746\"/>\n  <rect x=\"220\" y=\"72\" width=\"200\" height=\"200\" rx=\"24\" fill=\"none\" stroke=\"#F2C230\" stroke-width=\"12\"/>\n  <path d=\"M260 185L320 122L380 185V230H260Z\" fill=\"none\" stroke=\"#F2C230\" stroke-width=\"12\" stroke-linejoin=\"round\"/>\n  <text x=\"320\" y=\"323\" fill=\"#FFFFFF\" font-size=\"24\" text-anchor=\"middle\" font-family=\"Arial,sans-serif\">REPLACE WITH YOUR LOGO</text>\n</svg>\n",
  "sections/home.svg" = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"1200\" height=\"650\" viewBox=\"0 0 1200 650\" role=\"img\" aria-label=\"Placeholder illustration: Home\">\n  <rect width=\"1200\" height=\"650\" fill=\"#243746\"/>\n  <rect x=\"360\" y=\"105\" width=\"480\" height=\"365\" rx=\"32\" fill=\"none\" stroke=\"#F2C230\" stroke-width=\"16\"/>\n  <text x=\"600\" y=\"350\" text-anchor=\"middle\" fill=\"#F2C230\" font-family=\"Arial,sans-serif\" font-size=\"150\" font-weight=\"bold\">⌂</text>\n  <text x=\"600\" y=\"550\" text-anchor=\"middle\" fill=\"white\" font-family=\"Arial,sans-serif\" font-size=\"62\">Home</text>\n</svg>\n",
  "sections/about.svg" = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"1200\" height=\"650\" viewBox=\"0 0 1200 650\" role=\"img\" aria-label=\"Placeholder illustration: About\">\n  <rect width=\"1200\" height=\"650\" fill=\"#243746\"/>\n  <rect x=\"360\" y=\"105\" width=\"480\" height=\"365\" rx=\"32\" fill=\"none\" stroke=\"#F2C230\" stroke-width=\"16\"/>\n  <text x=\"600\" y=\"350\" text-anchor=\"middle\" fill=\"#F2C230\" font-family=\"Arial,sans-serif\" font-size=\"150\" font-weight=\"bold\">i</text>\n  <text x=\"600\" y=\"550\" text-anchor=\"middle\" fill=\"white\" font-family=\"Arial,sans-serif\" font-size=\"62\">About</text>\n</svg>\n",
  "sections/technology.svg" = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"1200\" height=\"650\" viewBox=\"0 0 1200 650\" role=\"img\" aria-label=\"Placeholder illustration: Technology\">\n  <rect width=\"1200\" height=\"650\" fill=\"#243746\"/>\n  <rect x=\"360\" y=\"105\" width=\"480\" height=\"365\" rx=\"32\" fill=\"none\" stroke=\"#F2C230\" stroke-width=\"16\"/>\n  <text x=\"600\" y=\"350\" text-anchor=\"middle\" fill=\"#F2C230\" font-family=\"Arial,sans-serif\" font-size=\"150\" font-weight=\"bold\">{}</text>\n  <text x=\"600\" y=\"550\" text-anchor=\"middle\" fill=\"white\" font-family=\"Arial,sans-serif\" font-size=\"62\">Technology</text>\n</svg>\n",
  "sections/partners.svg" = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"1200\" height=\"650\" viewBox=\"0 0 1200 650\" role=\"img\" aria-label=\"Placeholder illustration: Partners\">\n  <rect width=\"1200\" height=\"650\" fill=\"#243746\"/>\n  <rect x=\"360\" y=\"105\" width=\"480\" height=\"365\" rx=\"32\" fill=\"none\" stroke=\"#F2C230\" stroke-width=\"16\"/>\n  <text x=\"600\" y=\"350\" text-anchor=\"middle\" fill=\"#F2C230\" font-family=\"Arial,sans-serif\" font-size=\"150\" font-weight=\"bold\">○ ○</text>\n  <text x=\"600\" y=\"550\" text-anchor=\"middle\" fill=\"white\" font-family=\"Arial,sans-serif\" font-size=\"62\">Partners</text>\n</svg>\n",
  "README.md" = "# Quarto 2×2 Website Starter\n\nA reusable, small Quarto website starter adapted from the visual design and page structure of [OPEN-HERIT](https://github.com/dataobservatory-eu/open-herit). Its homepage is a responsive two-by-two navigation grid leading to Home, Technology, Partners and About pages. The project is intended for research initiatives, observatory modules, partnerships and organisational websites.\n\n**Status:** initial working template, not yet a tested Quarto extension or GitHub Template Repository. Content, logos and legal wording are placeholders.\n\n## Quick start (existing repository)\n\n1. Open `quarto_2x2_website.Rproj` in RStudio, or navigate to the repository root in an R session.\n2. Run `source(\"R/source.R\")` once. The script creates missing directories and starter assets without overwriting existing files.\n3. Run `source(\"R/check_site.R\")` for a basic file-presence check.\n4. Run `quarto preview` in a terminal (or use RStudio's Quarto preview).\n5. Edit the site title, URL, GitHub links, navigation and footer in `_quarto.yml`.\n6. Edit the colours in `css/brand.css` and replace the logo, favicon and four card illustrations.\n7. Replace placeholder content in `sections/` and prepare appropriate legal notices under `legal/` before publishing.\n\nThe bootstrap script expects `_quarto.yml` in the project root identified by `here::here()`. Re-running it is safe: existing assets are skipped. The bootstrap checks only file existence, not Quarto syntax or rendered appearance.\n\n## Site layout\n\n| Path | Purpose |\n|---|---|\n| `_quarto.yml` | Global site name, navigation, URL, footer and HTML format |\n| `index.qmd` | Four-card homepage listing; change card sequence here |\n| `css/brand.css` | Project-specific colour variables |\n| `css/styles.css` | Shared responsive layout, navbar and accessibility rules |\n| `sections/*.qmd` | Four landing destinations, derived conceptually from OPEN-HERIT |\n| `sections/*.svg` | Replaceable 2×2 navigation thumbnails |\n| `sections/partners/` | Individual partner pages |\n| `images/brand/` | Generic replaceable logo and favicon |\n| `legal/` | Impressum, privacy and licensing placeholders |\n| `posts/` | Optional posts; not yet in navbar |\n| `resources/` | Optional tutorials and resource pages |\n| `includes/` | Optional funding and acknowledgement text |\n| `bib/` and `csl/` | Bibliography and citation style sources |\n| `R/check_site.R` | Minimal file-presence check |\n| `R/source.R` | Non-destructive starter-assets generator |\n| `PROJECT_INSTRUCTIONS.md` | Proposed ChatGPT project instructions |\n\nThe site can be rendered using `quarto render`, which writes output to `_site/`.\n\n## Making a different website\n\nChange the organisational name and metadata in `_quarto.yml`, colours in `css/brand.css`, the placeholder SVGs and favicon in `images/brand/` and `sections/`, the content pages in `sections/`, and legal pages in `legal/`. The underlying two-by-two grid and common CSS need not change. If the homepage has a different number or order of cards, edit the `listing.contents` in `index.qmd` as well as navigation in `_quarto.yml`.\n\n**Not centralised yet:** the project name also appears in sample page copy, and the placeholder SVG colours are static. A later template iteration can automate those replacements and provide proper project-creation arguments; the current version intentionally avoids extra dependencies.\n\n## Boundaries\n\n- This is a Quarto website template, not a CMS, an R package or a production-ready legal framework.\n- `_quarto.yml` pre-existed in the repository and is deliberately not overwritten by `source.R`.\n- Neither `_site/` nor Quarto cache files should be committed.\n- Empty directories cannot be tracked by Git; the generator places small README/placeholder assets in relevant locations.\n- Site owners must verify external links, rights to assets, accessibility and privacy disclosures.\n\n## Origin, attribution and licence\n\nThis template adapts the structure and some CSS patterns of the [OPEN-HERIT website](https://github.com/dataobservatory-eu/open-herit) maintained by the dataobservatory-eu organisation. Its source is distributed under the **GNU GPL version 3**. The starter therefore includes a copy of GPL-3.0 in `LICENSE`; preserve applicable copyright and licence notices when redistributing a derivative. OPEN-HERIT project content, partner logos and grant branding are deliberately not included.\n\n## Development roadmap\n\nThe next iteration should verify an actual Quarto render, inspect desktop/mobile output, validate navigation and relative assets, check contrast and keyboard focus, consolidate naming/branding configuration, document deployment and decide whether to expose the repository as a GitHub template or Quarto starter template.\n",
  "PROJECT_INSTRUCTIONS.md" = "# Quarto 2×2 Website — ChatGPT project instructions\n\n## Scope\nDevelop and maintain a reusable Quarto website starter based on the design and information architecture of OPEN-HERIT. Working repository: https://github.com/Eviota/quarto_2x2_website . Reference implementation: https://github.com/dataobservatory-eu/open-herit .\n\nThe template should produce a lightweight website with four image-based navigation cards (Home, Technology, Partners, About), responsive layout, configurable branding, legal notices, optional blog/resources, and reusable presentation/documentation assets.\n\n## Sources and workflow\nGitHub is the authoritative source. Retrieve current `_quarto.yml`, `index.qmd`, CSS, section pages, asset inventory and README before proposing substantive changes. Read OPEN-HERIT's equivalent files when extracting design patterns. Distinguish implemented features from plans and placeholders. Do not assume rendered results without running Quarto or reviewing build artefacts.\n\nWork primarily with unrendered `.qmd`, YAML, CSS, SVG, Markdown and R source files. Keep the system native to Quarto. Prefer small, reviewable, backwards-compatible changes. No JavaScript, framework or build dependency unless justified. Follow the repository's existing structure and concise, maintainable R style. Where guidance is ambiguous, consult `CODING-GUIDELINES.md` if available and ask only when a consequential choice cannot safely be made.\n\n## Template goals\nMake project title, description, site URL, legal entity, footer, GitHub links, branding colours, logo, favicon, partner pages, funding acknowledgements and section content straightforward to replace. Preserve a reusable, responsive 2×2 homepage. Avoid copy-pasting OPEN-HERIT-specific text or assets. Keep shared layout CSS separate from branding CSS. Check accessibility, contrast, reduced motion, link integrity and site metadata.\n\n## Documents and rights\nDraft clear UK English README, setup instructions, changelog entries and example page content. Treat impressum and privacy text as placeholders until verified for each website. Respect GPL-3.0 obligations for material adapted from OPEN-HERIT; verify licences for third-party fonts, images, logos, bibliography and presentation assets. Never invent organisational or funding commitments.\n\n## Collaboration permissions\nRead GitHub source and propose complete, copyable files, minimal patches, or local R scripts. The human author retains control over integration, tests, commits, branches, publication and deployment. Never edit repository files or create commits, branches, PRs or releases. Create/update GitHub issues only on explicit request. Explain expected changes and validation commands. Do not claim tests were run unless they actually were.\n\n## Immediate tasks\n1. Verify the bootstrap `source.R` and starter file inventory against the current repository.\n2. Run or guide a Quarto render and correct any errors.\n3. Compare output to OPEN-HERIT at desktop and mobile widths.\n4. Improve accessibility and make branding and legal information easy to customise.\n5. Document how to instantiate independent websites and decide whether to register the repo as a GitHub template.\n"
)

for (path in names(assets)) {
  target <- here::here(path)
  
  dir.create(
    dirname(target),
    recursive = TRUE,
    showWarnings = FALSE
  )
  
  if (file.exists(target)) {
    message("Skipping existing: ", path)
    next
  }
  
  writeLines(
    enc2utf8(assets[[path]]),
    target,
    useBytes = TRUE
  )
  
  message("Created: ", path)
}


# Produce a small default favicon
icon <- here::here("images", "brand", "favicon.png")

if (!file.exists(icon)) {
  dir.create(dirname(icon), recursive = TRUE, showWarnings = FALSE)
  grDevices::png(
    icon,
    width = 128,
    height = 128,
    bg = "#243746"
  )
  
  graphics::par(mar = c(0, 0, 0, 0))
  graphics::plot.new()
  graphics::text(
    0.5, 0.5, "W",
    col = "#F2C230",
    cex = 5,
    font = 2
  )
  grDevices::dev.off()
  
  message("Created: ", icon)
}

# Update .gitignore without duplicating entries
ignore <- here::here(".gitignore")

patterns <- c(
  "/_site/",
  "/.quarto/",
  "**/*.quarto_ipynb"
)

old <- if (file.exists(ignore)) {
  readLines(ignore, warn = FALSE)
} else {
  character()
}

new <- setdiff(patterns, old)

if (length(new)) {
  con <- file(ignore, open = "a", encoding = "UTF-8")
  
  writeLines(
    c("", "# Quarto generated files", new),
    con
  )
  
  close(con)
  message("Updated: ", ignore)
}

message(
  "Bootstrap complete. Next: source(here::here('R', 'check_site.R'))"
)
