# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Status

Greenfield as of 2026-12-14: the repository holds no code and no Xcode project yet. Nothing below describes existing code.

The git remote is `origin` → https://github.com/recipe-reversal/recipe-reversal (github.com, default branch `main`). It was created empty; the local directory is named `trader-joes-recipe-reversal`, the repo `recipe-reversal`. Update this file when the project is scaffolded, and replace the "Open decisions" section with what was decided.

## What this is

An iOS app, written in Swift, for use inside a Trader Joe's store:

1. Scan an item (its barcode).
2. Show the recipes from https://www.traderjoes.com/home/recipes that use that item.
3. Tapping a recipe links out to its page on traderjoes.com. The app does not reproduce recipe content; it is an index into the site.

iOS only for now. Swift is the starting choice, not a permanent constraint, so keep the recipe-matching logic free of UIKit/SwiftUI imports so it can move later.

## The core problem

The app is a reverse lookup: the site maps recipe → ingredients, and the app needs barcode → product → recipes. Three pieces have to exist before any UI matters:

- **Barcode → product.** A scanned code has to resolve to a Trader Joe's product identity. How (the code itself, a product catalog, a third-party barcode database) is undecided.
- **Recipe → products.** A dataset of the site's recipes with the products each one uses, and each recipe's URL.
- **Where the index lives.** Bundled with the app, fetched from a backend, or built on the device.

## Known constraints

- traderjoes.com refuses plain automated requests: on 2026-12-14 both `/home/recipes` and `/robots.txt` returned HTTP 403 to a non-browser fetch. The site's page structure, recipe URL pattern and any API it calls have **not** been observed yet. Inspect it in a real browser (network tab) before designing the data pipeline, and do not assume a URL pattern or endpoint from memory.
- robots.txt and the site's terms of use could not be read for the same reason. Read them before building anything that collects recipe data automatically.
- The app is unaffiliated with Trader Joe's: no use of their logo or branding as the app's own, which also matters for App Store review.

## Open decisions

- How recipe data is collected and refreshed (see constraints above).
- How barcodes map to products.
- Whether there is a backend at all, or the index ships in the app bundle.
- UI framework (SwiftUI assumed, not confirmed), minimum iOS version, and scanning API (VisionKit `DataScannerViewController` versus AVFoundation).
- Project layout: a single Xcode app target, or an app target plus a local Swift package for the matching logic (the package could be tested with `swift test`, without a simulator).

## Toolchain

The development machine has Xcode 16.2 and Swift 6.0.3. Barcode scanning needs a camera, so the scan flow can only be exercised on a physical device; the simulator needs a way to inject a barcode value.

No build, test or lint commands exist yet. Add them here once the Xcode project or package is created, including how to run a single test.
