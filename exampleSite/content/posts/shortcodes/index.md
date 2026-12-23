---
title: "Shortcodes"
description: "Every shortcode the theme ships that works offline, on one page."
date: 2026-12-18
tags: ["shortcodes", "images"]
categories: ["sandbox"]
---

Shortcodes that fetch data from the network at build time (GitHub, GitLab,
Codeberg, Forgejo, Gitea, Hugging Face, Ansible Galaxy cards, gist) are left
out, so the sandbox builds offline. Mermaid, KaTeX, Chart.js and TypeIt load
their libraries only on pages that use them, like this one.

## Alert

{{< alert >}}
**Warning!** This action is destructive!
{{< /alert >}}

{{< alert icon="circle-info" cardColor="#e0f2fe" iconColor="#0369a1" textColor="#0c4a6e" >}}
An alert with its own icon and colors.
{{< /alert >}}

## Lead

{{< lead >}}
A lead paragraph: bigger text to open an article.
{{< /lead >}}

## Badge, keyword, icon

{{< badge >}}New article!{{< /badge >}}
{{< keyword >}}Super skill{{< /keyword >}} {{< keyword >}}Another one{{< /keyword >}}
{{< icon "github" >}} {{< icon "gitlab" >}} {{< icon "telegram" >}} {{< icon "rss" >}}

## Buttons

{{< button href="#buttons" target="_self" >}}Call to action{{< /button >}}

{{< cta url="/posts/" label="Browse posts" >}}
{{< cta url="/tags/" label="Browse tags" style="outline" >}}

## Figure

{{< figure src="gallery/01.jpg" alt="Generated gallery image" caption="A figure with a **Markdown** caption" >}}

## Gallery

{{< gallery >}}
  <img src="gallery/01.jpg" class="grid-w33" />
  <img src="gallery/02.jpg" class="grid-w33" />
  <img src="gallery/03.jpg" class="grid-w33" />
  <img src="gallery/04.jpg" class="grid-w50" />
  <img src="gallery/05.jpg" class="grid-w50" />
{{< /gallery >}}

## Carousel

{{< carousel images="gallery/*" >}}

## Accordion

{{< accordion mode="open" separated=true >}}
  {{< accordionItem title="Markdown inside" icon="code" open=true >}}
  This item renders Markdown:
  - **Bold text**
  - `inline code`
  {{< /accordionItem >}}
  {{< accordionItem title="Second item" >}}
  Closed by default.
  {{< /accordionItem >}}
{{< /accordion >}}

## Spoiler

Text, images or code behind a click, like the spoiler button on a forum:

{{< spoiler >}}
The butler did it. **Markdown** works here, and so do `inline code` and
[links](/posts/).
{{< /spoiler >}}

{{< spoiler "Show screenshot" >}}
![A hidden image](gallery/04.jpg "Images inside load only when the spoiler is opened")
{{< /spoiler >}}

{{< spoiler title="Full config" >}}
```toml
[params.article]
  showComments = true
```
{{< /spoiler >}}

## Tabs

{{< tabs >}}
  {{< tab label="Fedora" >}}
  ```bash
  sudo dnf install hugo
  ```
  {{< /tab >}}
  {{< tab label="Debian" >}}
  ```bash
  sudo apt install hugo
  ```
  {{< /tab >}}
  {{< tab label="macOS" >}}
  ```bash
  brew install hugo
  ```
  {{< /tab >}}
{{< /tabs >}}

## Steps

{{< steps >}}
{{< step number="1" title="Install Hugo" >}}Extended edition, 0.170 or newer.{{< /step >}}
{{< step number="2" title="Add the theme" >}}Put it in `themes/born2lite`.{{< /step >}}
{{< step number="3" title="Write" >}}Plain **Markdown** plus these shortcodes.{{< /step >}}
{{< /steps >}}

## Stats

{{< stats >}}
{{< stat value="40+" label="Shortcodes" >}}Kept from the upstream theme.{{< /stat >}}
{{< stat value="0" label="Firebase" >}}No view or like counters.{{< /stat >}}
{{< stat value="1" label="Language" >}}English only.{{< /stat >}}
{{< /stats >}}

## Feature grid

{{< feature-grid columns="3" >}}
{{< feature icon="star" title="Light" >}}Only what the site uses.{{< /feature >}}
{{< feature icon="moon" title="Dark mode" >}}Switch it in the header.{{< /feature >}}
{{< feature icon="search" title="Search" >}}Press `/` or Ctrl K.{{< /feature >}}
{{< /feature-grid >}}

## Timeline

{{< timeline >}}
{{< timelineItem icon="code" header="Forked" badge="2026-12-23" subheader="from upstream v3.14" >}}
Upstream project files and branding removed.
{{< /timelineItem >}}
{{< timelineItem icon="star" header="Trimmed" badge="next" >}}
Unused features cut, CSS rebuilt for the classes in use.
{{< /timelineItem >}}
{{< /timeline >}}

## Mermaid

{{< mermaid >}}
graph LR;
  A[Markdown] --> B[Hugo];
  B --> C[born2lite];
  C --> D[HTML]
{{< /mermaid >}}

## KaTeX

{{< katex >}}
Inline: \(f(a,b,c) = (a^2+b^2+c^2)^3\), and a block:

$$\sum_{n=1}^{\infty} \frac{1}{n^2} = \frac{\pi^2}{6}$$

## Chart

{{< chart >}}
type: 'bar',
data: {
  labels: ['HTML', 'CSS', 'JS', 'Images'],
  datasets: [{
    label: 'KB per page',
    data: [22, 21, 12, 80],
  }]
}
{{< /chart >}}

## TypeIt

{{< typeit >}}
born2lite: lighter by design
{{< /typeit >}}

## Swatches

{{< swatches "#5e81ac" "#bf616a" "#a3be8c" >}}

## YouTube Lite

The player loads only after a click. The id below is a placeholder (YouTube
shows a grey thumbnail for it); put any real video id there to try playback.

{{< youtubeLite id="00000000000" label="Example video" >}}

## List of recent posts

{{< list limit=3 >}}
