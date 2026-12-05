# Generate reusable Quarto presentation assets.
# Run from the repository root.

here::i_am("R/source_presentations.R")

assets <- list(
  "presentations/_metadata.yml" = '
format:
  revealjs:
    width: 1600
    height: 900
    slide-number: true
    transition: none
    css:
      - ../css/brand.css
      - ../css/presentation.css
',

  "presentations/index.qmd" = '
---
pagetitle: Technology and resources
format:
  revealjs:
    title-slide: false
    slide-number: false
---

## Technology and resources {.resource-slide}

### 1. Concepts and ideas

Introduce the conceptual and methodological foundations.

::: {.resource-links}
[Presentation](concepts.html){.primary}
:::

### 2. Methods and tools

Introduce the technologies, software and workflows.

::: {.resource-links}
[Presentation](methods.html){.primary}
:::

### 3. Applications and examples

Introduce practical applications, case studies and exercises.

::: {.resource-links}
[Presentation](applications.html){.primary}
:::
',

  "presentations/concepts.qmd" = '
---
title: Concepts and ideas
subtitle: PROJECT NAME
author: AUTHOR NAME
---

## Introduction

Introduce the problem and its context.

## Key concepts

- First concept
- Second concept
- Third concept

## Conceptual framework

Replace this slide with a diagram or illustration.

## Further reading

Add relevant publications and references.

[Back to resources](index.html)
',

  "presentations/methods.qmd" = '
---
title: Methods and tools
subtitle: PROJECT NAME
author: AUTHOR NAME
---

## Introduction

Introduce the principal methods and technologies.

## Methods

- First method
- Second method
- Third method

## Technical architecture

Replace this slide with an architecture diagram.

## Tools and documentation

Add links to software and technical documentation.

[Back to resources](index.html)
',

  "presentations/applications.qmd" = '
---
title: Applications and examples
subtitle: PROJECT NAME
author: AUTHOR NAME
---

## Introduction

Introduce the application domain.

## Case study

Describe a representative use case.

## Demonstration

Replace this slide with an illustration or demonstration.

## Practical exercise

Introduce an exercise or discussion question.

## Further resources

Add relevant documentation and examples.

[Back to resources](index.html)
',

  "css/presentation.css" = '
/* Shared Reveal.js presentation styling. */
/* Branding variables are inherited from brand.css. */

:root {
  --r-heading-color: var(--brand-primary);
  --r-link-color: var(--brand-link);
  --r-link-color-hover: var(--brand-primary);
}

.reveal .resource-slide {
  text-align: left;
}

.reveal .resource-slide h3 {
  color: var(--brand-primary);
  font-size: 0.9em;
  margin-top: 0.7em;
  margin-bottom: 0.2em;
}

.reveal .resource-slide p {
  font-size: 0.7em;
  margin: 0.3em 0;
}

.reveal .resource-links {
  margin-bottom: 0.6em;
}

.reveal .resource-links a {
  display: inline-block;
  padding: 0.3em 0.8em;
  margin-right: 0.4em;
  border: 2px solid var(--brand-primary);
  border-radius: 6px;
  color: var(--brand-primary);
  text-decoration: none;
  font-size: 0.9em;
}

.reveal .resource-links a.primary {
  background: var(--brand-primary);
  color: var(--brand-accent);
}

.reveal .resource-links a:hover {
  background: var(--brand-accent);
  color: var(--brand-primary);
}

.reveal a:focus-visible {
  outline: 3px solid var(--brand-link);
  outline-offset: 4px;
}

.reveal .slides section img {
  object-fit: contain;
  max-height: 65vh;
}
'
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
    enc2utf8(trimws(assets[[path]])),
    target,
    useBytes = TRUE
  )

  message("Created: ", path)
}

message("Presentation assets created.")
