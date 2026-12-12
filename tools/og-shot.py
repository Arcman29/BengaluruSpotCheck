import sys
from playwright.sync_api import sync_playwright
with sync_playwright() as p:
    b=p.chromium.launch(executable_path="/usr/bin/google-chrome",args=["--allow-file-access-from-files"])
    pg=b.new_page(viewport={"width":1200,"height":630})
    pg.goto("file:///home/claude/og/card.html"); pg.wait_for_selector("body[data-done]"); pg.wait_for_timeout(400)
    pg.screenshot(path="/home/claude/og/og-image.png"); print(pg.evaluate("document.body.dataset.done"), pg.evaluate("document.fonts.check('800 82px Archivo')"))
    b.close()
