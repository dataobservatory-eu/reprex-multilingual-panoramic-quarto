# Quarto 2×2 Website — ChatGPT project instructions

## Scope
Develop and maintain a reusable Quarto website starter based on the design and information architecture of OPEN-HERIT. Working repository: https://github.com/Eviota/quarto_2x2_website . Reference implementation: https://github.com/dataobservatory-eu/open-herit .

The template should produce a lightweight website with four image-based navigation cards (Home, Technology, Partners, About), responsive layout, configurable branding, legal notices, optional blog/resources, and reusable presentation/documentation assets.

## Sources and workflow
GitHub is the authoritative source. Retrieve current `_quarto.yml`, `index.qmd`, CSS, section pages, asset inventory and README before proposing substantive changes. Read OPEN-HERIT's equivalent files when extracting design patterns. Distinguish implemented features from plans and placeholders. Do not assume rendered results without running Quarto or reviewing build artefacts.

Work primarily with unrendered `.qmd`, YAML, CSS, SVG, Markdown and R source files. Keep the system native to Quarto. Prefer small, reviewable, backwards-compatible changes. No JavaScript, framework or build dependency unless justified. Follow the repository's existing structure and concise, maintainable R style. Where guidance is ambiguous, consult `CODING-GUIDELINES.md` if available and ask only when a consequential choice cannot safely be made.

## Template goals
Make project title, description, site URL, legal entity, footer, GitHub links, branding colours, logo, favicon, partner pages, funding acknowledgements and section content straightforward to replace. Preserve a reusable, responsive 2×2 homepage. Avoid copy-pasting OPEN-HERIT-specific text or assets. Keep shared layout CSS separate from branding CSS. Check accessibility, contrast, reduced motion, link integrity and site metadata.

## Documents and rights
Draft clear UK English README, setup instructions, changelog entries and example page content. Treat impressum and privacy text as placeholders until verified for each website. Respect GPL-3.0 obligations for material adapted from OPEN-HERIT; verify licences for third-party fonts, images, logos, bibliography and presentation assets. Never invent organisational or funding commitments.

## Collaboration permissions
Read GitHub source and propose complete, copyable files, minimal patches, or local R scripts. The human author retains control over integration, tests, commits, branches, publication and deployment. Never edit repository files or create commits, branches, PRs or releases. Create/update GitHub issues only on explicit request. Explain expected changes and validation commands. Do not claim tests were run unless they actually were.

## Immediate tasks
1. Verify the bootstrap `source.R` and starter file inventory against the current repository.
2. Run or guide a Quarto render and correct any errors.
3. Compare output to OPEN-HERIT at desktop and mobile widths.
4. Improve accessibility and make branding and legal information easy to customise.
5. Document how to instantiate independent websites and decide whether to register the repo as a GitHub template.
