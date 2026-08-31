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

## Licence

MIT — see [LICENSE](LICENSE). Use it, change it, ship it; just keep the
copyright notice.

## Palette credits

The code is mine. Most of the palettes are not, and they are worth naming.

**Pixel art palettes** are well-known community palettes, each by its own
creator: Sweetie 16 and Oil 6 (GrafxKid), PICO-8 (Lexaloffle), Endesga 32
(Endesga), DawnBringer 16 (DawnBringer), Vinik 24 (Vinik), Nyx 8
(Javier Guerrero), Steam Lords (Slynyrd), Ice Cream GB (Kerrie Lake) and
Kirokaze GB (Kirokaze). Game Boy, CGA, Commodore 64 and ZX Spectrum are
hardware palettes.

**Colour Hunt** (512 palettes, 32 categories) is from
[colorhunt.co](https://colorhunt.co).
**Color Hex** (500 palettes, 50 categories) is from
[color-hex.com](https://www.color-hex.com).

**Cycling palettes** are generated in code — hue wheels and mirrored ramps —
so they join up end to end and a cycle over the whole range never snaps.

A list of colour values is generally not copyrightable, so this section is
courtesy rather than obligation. It still seems right to say where they
came from.
