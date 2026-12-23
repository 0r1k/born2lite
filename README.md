# born2lite

A lightweight Hugo theme built with Tailwind CSS. It is made for
[or1k.net](https://or1k.net/) and keeps what that site uses, nothing more.

Requires Hugo extended 0.170.0 or newer. Developed on 0.173.0.

## Sandbox

`exampleSite/` is a small test site with posts covering:
- every Markdown element;
- all the shortcodes that work offline;
- code blocks;
- a long read with a deep table of contents;
- a digest-style post;
- enough filler posts for pagination and tag pages.

```sh
cd exampleSite && hugo server     # http://localhost:1313/
# or, from the theme root:
npm run sandbox
```

`exampleSite/themes/born2lite` is a symlink to the theme root, so edits to the
theme show up in the running server. The sandbox config mirrors or1k.net
settings (nord scheme, profile homepage, search, code copy).

## Spoiler

The one shortcode born2lite adds to the upstream set. It hides text, images or
code behind a button, like a spoiler on a forum:

```md
{{< spoiler >}}Hidden text, **Markdown** works.{{< /spoiler >}}

{{< spoiler "Show screenshot" >}}
![Alt text](shot.png)
{{< /spoiler >}}

{{< spoiler title="Answer" open=true >}}Starts open.{{< /spoiler >}}
```

It is a plain `<details>` element, so it needs no JS. Images inside are always
lazy, so they download only when the reader opens the spoiler.

## Use in a site

```toml
# hugo.toml of the site
theme = "born2lite"
```

Put the theme in `themes/born2lite`. Site files in `layouts/` and `assets/`
override the theme's files with the same path. Hooks a site can fill:

- `partials/ad-slot.html`: context is `"header"` or `"footer"`. It is called on
  article, term and tag pages and is empty in the theme.
- `partials/extend-head.html`, `partials/extend-footer.html`
- `assets/css/custom.css`
- `[params.giscus]`: comments are loaded on click. See
  `layouts/partials/comments.html` for the keys.

### CSS for a site

`assets/css/compiled/main.css` holds the Tailwind classes used by the theme
and the sandbox. If a site's own templates use other classes, compile a CSS
file for that site. The output goes to the site's
`assets/css/compiled/main.css` and replaces the theme's:

```sh
npm install                                # once
scripts/build-site-css.sh /path/to/site    # rerun when classes change
```

## Develop

```sh
npm install     # Tailwind CLI, plugins and the vendored JS libraries
npm run build   # rebuilds assets/css/compiled/main.css (theme + sandbox)
npm run dev     # the same, in watch mode
```

The compiled CSS is committed, so a site using the theme doesn't need Node.

## Roadmap

1. Fork the upstream theme at v3.14.0 and remove its project files, branding
   and logos. **Done.**
2. Move the or1k.net templates that are not specific to the site into the
   theme. **Done.** These are head, header menus, footer, single, list,
   term, tags, RSS, search index, sitemap, image rendering with WebP srcset,
   sharing links, pagination and news cards. The site-specific bits became
   hooks.
3. Remove unused features. **Done.** Removed:
   - Firebase views and likes, including the gstatic SDK
   - 35 of 36 translations, RTL, and the language redirect
   - Zen mode and the a11y panel
   - Homepage layouts other than profile
4. Load giscus comments only when the reader clicks "Show comments". **Done.**
5. Rebuild CSS from the classes in use (`scripts/build-site-css.sh`). **Done.**
   It went from 159 KB to 138 KB.
6. Build or1k.net locally on Hugo 0.173 and compare screenshots against
   production. **Done:** no regressions; the only differences are the removed
   view and like counters. Next: deploy the theme together with the Hugo
   upgrade on the server, including the digest container image.

Shortcodes stay. A shortcode's JS libraries (mermaid, katex, chart, typeit)
only load on pages that use it.

## License

MIT, see [LICENSE](LICENSE). born2lite is derived from Blowfish and Congo,
both MIT-licensed. Their copyright notices are kept in LICENSE.
