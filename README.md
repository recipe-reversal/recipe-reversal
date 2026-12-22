# Recipe Reversal

An iPhone app for the grocery aisle: scan an item at Trader Joe's and see which recipes on [traderjoes.com/home/recipes](https://www.traderjoes.com/home/recipes) use it. Tap a recipe and it opens on their site.

The recipe site answers "what do I need for this recipe?" This app answers the reverse: "I'm holding this, what can I make with it?"

This is an independent project. It is not affiliated with or endorsed by Trader Joe's.

## Where it stands

The plumbing is done and the interesting part hasn't started.

- **Working:** a SwiftUI app with a single placeholder screen. It builds, has a test, runs on a real iPhone, and a first build (0.1.0) is in TestFlight.
- **Not built yet:** barcode scanning, the recipe data, and the lookup between them.

## Where help is most useful

The open questions are about data more than code, so you don't need iOS experience to make a dent.

- **Where the recipe data comes from.** The site blocks simple automated requests, so nobody has yet looked at how its recipe pages are built or what its terms allow. This is the next thing to settle: [issue #5](https://github.com/recipe-reversal/recipe-reversal/issues/5).
- **How a barcode becomes a product.** A scanned code has to resolve to a specific Trader Joe's product before any recipe can be matched.
- **The scan screen itself.** Camera scanning, the results list, and what to show when nothing matches.

If one of these sounds interesting, comment on the issue or open a new one with what you find.

## Try the app without building it

You need an iPhone on iOS 17 or later.

1. Install [TestFlight](https://apps.apple.com/app/testflight/id899247664) from the App Store.
2. Send the project owner the email address of your Apple ID and ask to be added as a tester.
3. Accept the emailed invite, then install Recipe Reversal from inside TestFlight.

Right now the app shows one screen that says nothing has been scanned. That is expected.

## Set up to work on it

You need a Mac. You do not need a paid Apple developer account to build and run the app in the simulator.

### What to install

- **Xcode**, from the Mac App Store. The project is developed with Xcode 27.3; Xcode 16 or newer should work. Open it once after installing so it finishes setting up, and let it install an iOS simulator when it offers.
- **[Homebrew](https://brew.sh)**, to install the next tool.
- **XcodeGen**, which creates the Xcode project file from a short text file:

  ```sh
  brew install xcodegen
  ```

### Get the code and run it

```sh
git clone https://github.com/recipe-reversal/recipe-reversal.git
cd recipe-reversal
git switch dev        # current work lives on dev until it is merged to main
xcodegen              # creates RecipeReversal.xcodeproj
open RecipeReversal.xcodeproj
```

In Xcode, pick an iPhone simulator in the toolbar at the top and press **⌘R**. The app opens in the simulator.

To run the tests, press **⌘U** in Xcode, or from the terminal:

```sh
xcodebuild test -project RecipeReversal.xcodeproj -scheme RecipeReversal \
  -destination 'platform=iOS Simulator,name=iPhone 16'
```

Replace `iPhone 16` with a simulator you have; `xcrun simctl list devices available` lists them.

### The one rule that will trip you up

`RecipeReversal.xcodeproj` is generated and is not in git. Two consequences:

- After you add, move, rename or delete a source file, run `xcodegen` again.
- Change build settings in `project.yml`, not in Xcode's project editor. Anything changed in the editor is lost the next time `xcodegen` runs.

### Running on your own iPhone

The simulator has no camera, so scanning work will need a real phone. The project is signed with the owner's Apple developer team, so ask the project owner to add you to that team first. Once you've accepted the invitation:

1. In Xcode, open Settings > Accounts and sign in with your Apple ID.
2. On the phone, turn on Settings > Privacy & Security > Developer Mode and restart when asked.
3. Plug the phone in, select it in Xcode's toolbar, and press **⌘R**.

## What's in the repo

| Path | What it is |
|---|---|
| `project.yml` | The project definition XcodeGen reads: targets, bundle identifier, build settings |
| `RecipeReversal/` | The app's source and its icon |
| `RecipeReversalTests/` | Tests, written with Swift Testing |
| `Tools/make-icon.swift` | Script that draws the placeholder app icon |
| `ExportOptions.plist` | Settings for uploading a build to TestFlight |
| `CLAUDE.md` | Detailed working notes: commands, decisions made, known gotchas |

`CLAUDE.md` is written for the AI coding assistant used on this project, but it is also the most complete record of how things are set up and why.

## How to contribute

1. Look at the [open issues](https://github.com/recipe-reversal/recipe-reversal/issues), or open one describing what you want to do.
2. Create a branch from `dev`, make your change, and check that the tests pass.
3. Open a pull request into `dev` and mention the issue number in it.

Questions, half-formed ideas and "I looked into this and here's what I found" notes are all welcome as issues.
