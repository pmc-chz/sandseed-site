# sandseed.app

Static website for Sandseed. No build step: plain HTML and CSS, served by GitHub Pages.

- `/` landing page, `/play/` the game, `/privacy/` privacy policy, `/support/` support page
- `play/index.html` is a copy of the game repo's `index.html` (pmc-chz/sandseed) with the site's favicon and canonical link added. After changing the game, refresh it with `tools/update-game.sh ../sandseed` (path to a game checkout) and commit. Outside CrazyGames and the iPhone app the game loads no ad SDK, so `/play/` has no ads.
- `CNAME` sets the custom domain for GitHub Pages
- Look: the game's candy palette (aqua sky, pink `#ff5fa2`, yellow `#ffd23f`, aqua `#3fd0c9`, lilac `#a97cf0`, ink `#3b2a5a`), all in `style.css`
- Images in `img/`: `desktop-*.webp` are 1920x1080 captures of the game's three-panel layout, `phone-*.webp` are iPhone 15 Pro captures, both taken from the game repo's `index.html` with Playwright. `og-1200x630.png` is the desktop title screen. The candy icons (`icon-*.png`, `favicon-64.png`, `apple-touch-icon.png`, `favicon.ico`) redraw the game's sprout-and-sun icon in the candy colours.
