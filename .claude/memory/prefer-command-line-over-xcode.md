---
name: prefer-command-line-over-xcode
description: Owner wants builds, signing, archives and uploads done from the terminal by Claude, not by hand in the Xcode GUI
metadata:
  type: feedback
---

Do iOS work from the command line (`xcodegen`, `xcodebuild`, `xcrun devicectl`, `xcrun simctl`) and only send the owner into Xcode or a web console when there is a concrete reason it cannot be done from the terminal.

**Why:** On 2026-12-14 the owner said, when asking for the first app scaffold: "if you can do it from here, that is preferable to me, but if there's a reason to use xcode directly, let me know." They then chose XcodeGen over creating the project in Xcode, and had the device build, archive and TestFlight upload all run from the terminal.

**How to apply:** State the reason whenever a step does need the GUI or a browser. So far those were: signing in to Xcode with the Apple ID, enabling Developer Mode on the phone, registering the App ID, creating the App Store Connect record, and adding TestFlight testers. Steps that change the owner's Apple account (device registration, first upload) were confirmed first; see the Signing and TestFlight sections of CLAUDE.md. Scope is my reading: it was said about this project, not as a rule for all projects.
