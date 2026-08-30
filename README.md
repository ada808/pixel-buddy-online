# Pixel Buddy Online

**[Open it \u2192 ada808.github.io/pixel-buddy-online](https://ada808.github.io/pixel-buddy-online/)**

The browser version of Pixel Buddy. One self-contained file — `index.html` —
with no build step, no dependencies and no server required.

## Running it

- **On this Mac**: double-click `index.html`, or drag it into any browser.
- **On the iPad**: open the published link, then Share → Add to Home Screen.
- **Serving it** (only needed if you want it on another device on your network):
  `python3 -m http.server 8000` in this folder, then visit `http://<mac-ip>:8000`.

## Where the work is kept

Projects live in the browser's `localStorage`, under the key
`pixelbuddy.online.v1`. That means they are per-browser and per-device: work
made on the iPad does not appear on the Mac, and clearing site data clears it.
It is not the same store as the native iPad app's `.pixelbuddy` files.

## Editing

Everything is in `index.html`, in labelled `<script>` blocks:
model → effects → state/canvas → input → chrome → shelf → sheets → export.
Change the file, reload the page. To update the published link, republish this
file as the same artifact.
