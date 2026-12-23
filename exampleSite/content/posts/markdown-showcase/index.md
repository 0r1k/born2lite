---
title: "Markdown showcase"
description: "Every Markdown element the theme has to style: headings, lists, tables, quotes, admonitions, images, footnotes."
date: 2026-12-20
lastmod: 2026-12-22
tags: ["markdown", "typography", "images"]
categories: ["sandbox"]
---

This post walks through plain Markdown, so you can check how the theme styles
each element. It has a **bold** word, an *italic* one, ***both***, ~~struck
through~~, `inline code`, a [link inside the site](/posts/shortcodes/) and an
[external link](https://gohugo.io/) that opens in a new tab. Emoji work too :rocket:.

## Headings

### Third level

#### Fourth level

##### Fifth level

###### Sixth level

## Lists

- An unordered item
- Another one, with a nested list:
  - nested item
  - another nested item
    - third level
- Back to the first level

1. First step
2. Second step
   1. sub-step
   2. another sub-step
3. Third step

- [x] A finished task
- [ ] A task still to do

Term
: A definition list entry, if the Markdown renderer has them on.

## Table

| Tool        | Language | Stars | Notes                             |
|-------------|:--------:|------:|-----------------------------------|
| Hugo        | Go       | 80k   | Static site generator             |
| Tailwind    | TS       | 85k   | Utility-first CSS                 |
| born2lite   | Go tmpl  | 1     | This theme, a very long cell to see wrapping in a narrow column |

## Quotes and admonitions

> A plain blockquote. It can run over several lines and still look like one
> quote.
>
> -- Someone wise

> [!NOTE]
> A note admonition (GitHub-style alert syntax).

> [!TIP]
> A tip admonition.

> [!WARNING]
> A warning admonition.

> [!CAUTION]+ Collapsible, with a custom title
> Click the title to fold it.

## Images

A local image with a caption (the render hook builds a WebP srcset):

![A wide generated image](wide.jpg "Caption: a wide image, resized to several widths")

A small image that should not be stretched:

![A small image](small.png)

An image from another site (hotlinked, not processed):

![Hugo logo](https://gohugo.io/images/hugo-logo-wide.svg)

## Code

Inline `kubectl get pods -A`, and a block:

```bash
#!/usr/bin/env bash
set -euo pipefail
for host in web1 web2 db1; do
  ssh "$host" uptime
done
```

## Footnotes and the rest

Here is a footnote reference[^1] and another one[^long].

A horizontal rule follows.

---

Keyboard: <kbd>Ctrl</kbd> + <kbd>K</kbd> opens the search. H<sub>2</sub>O and
E = mc<sup>2</sup> use plain HTML.

[^1]: The first footnote.
[^long]: A longer footnote, to see how it wraps under the article when it
    takes more than one line.
