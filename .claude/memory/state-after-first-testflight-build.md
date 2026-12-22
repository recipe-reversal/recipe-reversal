---
name: state-after-first-testflight-build
description: Where the project stood on 2026-12-22 after the first TestFlight build; what is unmerged and what comes next
metadata:
  type: project
---

As of 2026-12-22, version 0.1.0 build 1 (placeholder screen only) is in TestFlight and runs on the owner's iPhone. No scanning or recipe data exists.

**Unmerged work:** everything after the first commit is on branch `dev`; draft PR #2 "Scaffold minimal SwiftUI iOS app" (dev → main) carries it. Issues #1 "Scaffold minimal SwiftUI iOS app", #3 "Set up signing and run on a physical iPhone" and #4 "Prepare the app for TestFlight upload" are finished but stay open until that PR merges, because their `Closes` lines are in commits on `dev`.

**Next step, not started, tracked as #5 "Decide how recipe data and barcode mapping are sourced":** decide how recipe data is collected and how barcodes map to products. traderjoes.com returned 403 to automated fetches, so the site has to be inspected in a real browser first, and its terms and robots.txt read. The Trello card "Investígate yuca in reference to Trader Joe's scanner app" on the owner's board is related prior thinking (the Yuka scanner app as a reference).

**Why:** the App Store path was walked early to prove the pipeline; the owner was told a placeholder app would not pass App Review and that the Trader Joe's trademark and data-permission questions are open risks for a public release.

**How to apply:** start the next session from the data question, not from more release plumbing. Bump `CURRENT_PROJECT_VERSION` before any further upload. Related: [[prefer-command-line-over-xcode]].
