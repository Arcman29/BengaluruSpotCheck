# Share image (og-image.jpg)

`og-card.html` draws the 1200x630 link-preview card from `data/roads-main.json` and a `posts.json` export of
`agency_posts`. `og-shot.py` screenshots it with Playwright. Fonts come from the npm packages
`@fontsource-variable/archivo`, `@fontsource/public-sans`, `@fontsource/ibm-plex-mono`.
To regenerate: put card, roads-main.json, posts.json and node_modules in one folder, run `python3 og-shot.py`,
convert to JPEG (quality ~88) and replace `og-image.jpg` in the repo root.
X caches previews: after replacing the image, change its file name (e.g. og-image-2.jpg) and update both meta tags.
