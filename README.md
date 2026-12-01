# Ten days in Japan — November 2026

A self-contained photo and video gallery, 10–20 Nov 2026: Tokyo, Hakone, Kyoto, Nara, Osaka.

Published with GitHub Pages. `robots.txt` and a `noindex` meta tag keep it out of search results.

## Running it locally

    python3 -m http.server 8000

then open <http://localhost:8000>.

Opening `index.html` straight from the filesystem also works in most browsers.

## Layout

- `index.html` — the whole gallery: markup, styles, renderer, and a `DATA` object holding every caption
- `media/` — full-size frames (JPEG) and clips (H.264/AAC, 1080×1920)
- `media/thumbs/`, `media/posters/` — rail and grid thumbnails, and video poster frames

Media is referenced by relative path and mounted only within two slides of the current
one, so a visit downloads what it shows rather than the full 81 MB.
