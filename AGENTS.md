# AGENTS.md

Guidance for AI coding agents working in this repository.

## Project

- Public website for **Wdes SAS** (https://wdes.fr).
- Static site built with **Hugo** (currently `0.170.1`, pinned in `Makefile`;
  the *extended* edition no longer exists since Hugo 0.170).
- Single-binary build, no Node/npm. SCSS is compiled by Hugo (`css.Sass`).
- Deployed to **GitHub Pages** on the `gh-pages` branch via the workflow at
  `.github/workflows/publish.yml` whenever `main` is updated.

## Layout

```
.
├── Makefile                # docker-based wrappers around Hugo
├── .github/workflows/      # publish workflow (gh-pages)
└── wdes.fr/                # the Hugo site (root for Hugo commands)
    ├── config.toml
    ├── archetypes/
    ├── assets/             # style.scss + main.js + vendor/ (Bootstrap SCSS, AOS, MDI, font-mfizz), compiled & fingerprinted by Hugo
    ├── content/            # _index.md (home), legal.{fr,en}.md, app-privacy-policy.{fr,en}.md, services/*.md
    ├── i18n/               # fr.toml, en.toml — all UI strings live here
    ├── layouts/_default/   # index.html (home), legal.html, app-privacy-policy.html, service.html
    ├── layouts/partials/   # icon.html (inline SVG set), logo-mark.html (recolourable W mark)
    ├── static/             # served as-is (favicon, robots.txt, /static/assets/{img,logo,vendor}, /static/vendor)
    └── public/             # build output (gitignored)
```

## Multilingual model

- `defaultContentLanguage = "fr"`, `defaultContentLanguageInSubdir = true`.
- Both languages live under `/fr/` and `/en/`.
- Root `/` is served as a meta-refresh redirect to `/fr/` (Hugo-generated alias).
- Languages are configured with `locale` (`en`/`fr`) and `label` (`English`/
  `Français`); the old `languageCode`/`languageName` keys are deprecated.
- Translations: `*.fr.md` / `*.en.md` content files; `_index.md` (no
  language code) is shared by both languages.
- All user-visible strings come from `i18n/{en,fr}.toml` via `{{ i18n "key" }}`.
  When you add a string, add it to **both** files.

## URL conventions (important)

- The site uses **pretty URLs** (`/fr/`, `/fr/legal/`, …). Do **not** re-enable
  `uglyURLs = true` in `config.toml` — see "Known traps" below.
- Internal links must be language-aware. Use `relLangURL` instead of hardcoded
  paths:
  ```html
  <a href="{{ "/" | relLangURL }}">…</a>
  <a href="{{ "/legal/" | relLangURL }}">…</a>
  ```
  Avoid `{{ .Site.BaseURL }}{{ .Site.Language.Lang }}/legal.html` — it hardcodes
  both language and the `.html` suffix.

## Known traps

- **`uglyURLs = true` + `defaultContentLanguageInSubdir = true` causes an
  infinite redirect loop on the FR home page.** Hugo generates two aliases for
  the default-language home, and the second one is written to the same path as
  the rendered page (`/fr/index.html`), overwriting the real content with a
  meta-refresh that points back to itself. Keep pretty URLs.
- `disableKinds` must not contain `taxonomyTerm` (use `taxonomy`); the legacy
  spelling is deprecated since Hugo 0.150 and was removed from the config.
- `content/**` files must be `.md`, not `.html`. Since Hugo 0.169, `text/html`
  content is rejected by `security.allowContent` and the build fails with
  `access denied: "text/html" is not whitelisted`.
- Since Hugo 0.170 the *extended* edition and libsass are gone; `css.Sass` now
  only supports **Dart Sass**. The build image (`ghcr.io/gohugoio/hugo`, pinned
  in the `Makefile`) bundles it. Third-party images such as
  `floryn90/hugo:*` do not and fail with `TOCSS-DART ... You need to install
  Dart Sass`. Dart Sass output differs cosmetically from libsass (`rgba()` →
  `hsla()`, fractional color channels, more decimal places); reviewed and
  visually equivalent.
- Source maps: `css.Sass` needs `"sourceMapIncludeSources" true` to embed the
  SCSS in the `.map`. The obvious-looking `"sourceMapContent"` option is
  libsass-only and is silently ignored by the Dart Sass transpiler, which
  leaves DevTools with an unresolvable `hugostdin:/…` source and no CSS to
  show.
- Never pipe `css.Sass` output through `minify`: Sass already emits
  compressed CSS, and Hugo's minifier strips the trailing
  `/*# sourceMappingURL=… */` comment, which detaches the published
  stylesheet from its map. Drop `| minify` from CSS pipelines only (the JS
  one still needs it).

## Build & run

**Always use `make` — never call `docker run` directly.** The Hugo version is
pinned in the `Makefile` and all volume mounts / port bindings are configured
there. Running Docker by hand risks using the wrong image, wrong working
directory, or wrong flags.

```sh
make serve          # hugo serve on http://localhost:8111  (binds 0.0.0.0)
make build          # writes wdes.fr/public/
make version        # print Hugo version
make fix-perms      # chmod public/ after a containerized build (777/666)
```

**`make serve` and `make build` share the same Docker container name (`wdes.fr`).**
You cannot run both at the same time. When `make serve` is running, do NOT stop
it to run `make build` — the dev server watches files and rebuilds automatically
on every change. Only use `make build` when no dev server is running (e.g. in CI
or for a final check).

The CI workflow runs `make build`, then copies `wdes.fr/public/*` onto the
`gh-pages` branch with a `CNAME` (`wdes.fr`) and `.nojekyll`. Pushes to
`gh-pages` are signed (GPG key from secrets).

## When editing templates

- `layouts/_default/index.html` is the home page. It loads a single stylesheet
  (`assets/css/style.scss`, compiled via `css.Sass` with source maps, no
  `minify`) and a single script (`assets/js/main.js`, via
  `js.Build | minify`), both fingerprinted with SRI hashes.
- `style.scss` starts by importing the **Bootstrap 5 grid** from
  `assets/vendor/bootstrap/scss/**` (functions, variables, mixins, containers,
  grid, utilities — no Bootstrap components/reboot, so they don't clash with
  the custom design). Its `$grid-breakpoints` are set to the design's
  breakpoints: sm 576, md 641, lg 961, xl 1025, xxl 1228. Templates use
  Bootstrap `.row` / `.col-*` classes for every responsive layout. Per-section
  gutters and column ratios live in the "Bootstrap grid tuning" block near the
  end of `style.scss` (`.row-hero`, `.row-bento`, `.col-hero-copy`, …).
- The rest of `style.scss` is the custom design system (CSS custom properties
  under `:root`, cards, buttons, hero…). Icons are inline SVGs from
  `layouts/partials/icon.html` (call `{{ partial "icon.html" "name" }}`), and
  the Wdes "W" mark comes from `layouts/partials/logo-mark.html` (uses
  `currentColor`, so it inherits the surrounding text colour).
- The legal pages reuse the same `style.scss` and brand header; their content
  is wrapped in `.legal-card` sections.
- The `<!--sse-->…<!--/sse-->` fences mark blocks that are **stripped from
  search-engine indexing** by some crawlers. Keep contact info and personal
  data inside them.
- Matomo analytics tag is hardcoded in the home template (`analytics.wdes.eu`,
  `siteId=2`).

## Content authoring

- Add a page: `content/<slug>.<lang>.md` with front matter:
  ```yaml
  ---
  layout: <layout-name>
  ---
  ```
  Then add `layouts/_default/<layout-name>.html`.
- Home page front matter is in `content/_index.md` (`layout: index`).
- Service landing pages live in `content/services/<name>.{fr,en}.md` with
  `layout: service`, a per-language `slug` (FR and EN URLs differ) and a
  shared `translationKey`. Their section index files
  (`content/services/_index.{fr,en}.md`) set `build.render: never` and
  `build.list: never` so `/services/` itself is not rendered. The `faq` front
  matter array feeds both the visible FAQ and the `FAQPage` JSON-LD (keep the
  two in sync).
- New translation strings → both `i18n/en.toml` and `i18n/fr.toml`.

## Things not to do

- Don't commit `wdes.fr/public/` (gitignored). The `gh-pages` branch is
  managed by CI; never push to it manually.
- **Never run `docker run` directly** — always use `make build`, `make serve`,
  etc. The Makefile pins the correct Hugo image, volume mounts, and flags.
  Running Docker by hand risks version mismatches and wrong build output.
- Don't use `--no-verify` or skip the GPG signing on `gh-pages` (CI does it
  with secrets; local devs should not push there).
- Don't reintroduce `uglyURLs = true` (see "Known traps").
