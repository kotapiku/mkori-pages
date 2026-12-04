# Editing the website

The homepage is built by Jekyll for GitHub Pages. Its content lives in
`README.md`, including the biography, publications, and academic activities.
Keep the front matter at the top: it makes this file the homepage at `/`.

- **Content:** edit `README.md`. Add new publications to the appropriate year,
  with the title, authors, venue, and resource links. Each `markdown="1"`
  wrapper allows ordinary Markdown inside the page's layout sections.
- **Appearance:** edit `assets/css/style.css`.
- **Navigation and page shell:** edit `_layouts/default.html`.
- **Page title and search description:** edit `_config.yml`.
- **Images and slides:** put files in `images/` and `slides/`, respectively.
  Name slide PDFs `YYYY-venue.pdf`, with the venue in lowercase (for example,
  `2026-fossacs.pdf`).
  Use Jekyll's `relative_url` filter for new local links on the homepage.

## Preview locally

With Ruby and Bundler installed:

```sh
bundle install
bundle exec jekyll serve
```

Open <http://127.0.0.1:4000>. Run `JEKYLL_ENV=production bundle exec jekyll build`
for a production build in `_site/`. Check the page at a narrow phone width as
well as a desktop width after changing its layout.

Choose a preset or enter a hex code such as `#369` or `#336699` for either
the background or the accent in the
[local color preview](http://127.0.0.1:4000/preview-background.html).

Headings and navigation use the self-hosted IBM Plex Sans variable font; body
text uses system fonts. Fonts are served locally, with no external font
requests. The Latin WOFF2 file in `assets/fonts/` comes from
`@fontsource-variable/ibm-plex-sans` version 5.3.0. Its SIL Open Font License is
included as `assets/fonts/ibm-plex-sans-OFL.txt`.
Font source: <https://github.com/IBM/plex>.

Nunito is also bundled as an alternative from `@fontsource-variable/nunito`
version 5.3.0, with its license in `assets/fonts/OFL.txt`. To try it again, set
`--heading` to `"Nunito", var(--sans)` in `assets/css/style.css` and update the
font preload in `_layouts/default.html`.

## Analytics

The GA4 measurement ID is configured as `google_analytics` in `_config.yml`.
The Google tag in `_layouts/default.html` is included only when
`JEKYLL_ENV=production`, including on GitHub Pages. Normal local previews do not
send analytics events. Remove the `google_analytics` entry to disable the tag.

After deployment, visit the public site and check the Realtime report for the
matching property in Google Analytics to confirm that events are received.
