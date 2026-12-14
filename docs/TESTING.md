# Testing Guide

This document provides a manual regression checklist for verifying the functionality of Cozy Market Street. It covers gameplay, user interface, saving, audio, and other implemented systems.

## Quick Test Setup

1. Open the project in Godot 4.6 and press **F5**.
2. For a **fresh-save** run, delete `save.json` first (see [Setup & Build](SETUP_AND_BUILD.md#save-file-location--resetting)).
3. For an **existing-save** run, play for a minute, close the game, and reopen it.

## Manual Regression Checklist

### Launch and navigation

- [x] Project opens in Godot without parse or missing-resource errors.
- [x] The title screen appears.
- [x] **Play** opens the gameplay scene.
- [x] **Quit** closes the application.
- [x] **Credits** opens and closes using its close button.
- [x] Clicking outside Credits dismisses it.
- [x] **Settings** can be opened from both the title screen and the gameplay screen.

### Gameplay and progression

- [x] The starting Lemonade Stand generates income over time.
- [x] Money and income-per-second labels update.
- [x] A valid upgrade deducts the correct amount and increases the stand's level.
- [x] An unaffordable upgrade is disabled.
- [x] Unlocking a stand deducts its unlock cost and makes it start earning.
- [x] Locked stands do not generate income.
- [x] A stand reaching level 50 shows its milestone popup and the button reads **MAX LEVEL**.
- [x] The completion screen appears once every stand reaches level 50.
- [x] NPCs spawn, walk, pause occasionally, and disappear when off-screen.

### Popups and input blocking

- [x] Settings dims the background and blocks interaction with the UI underneath.
- [x] The reset confirmation dims Settings while it is open.
- [x] Clicking outside the confirmation closes **only** the confirmation and leaves Settings open.
- [x] **Cancel** closes the confirmation and returns to Settings.
- [x] Credits dims the title screen and stays interactive above the dimmer.
- [x] The milestone popup dims the gameplay UI and closes via its button or an outside click.
- [x] The completion screen blocks clicks from reaching gameplay controls.
- [x] The completion screen's buttons remain clickable.

### Saving and reset

- [x] Progress is saved during gameplay.
- [x] Upgrades and unlocks are saved.
- [x] Restarting the application restores money, stand levels, and unlocked states.
- [x] Reset asks for confirmation.
- [x] Cancelling reset preserves the save.
- [x] Confirming reset deletes the save and returns to the title screen.
- [x] Completion screen **Restart** deletes the save and reloads the game.
- [x] Returning to the title screen does not delete progress.

### Audio and cursor

- [x] Background music plays and loops.
- [x] The Music toggle mutes and unmutes music.
- [x] The SFX toggle mutes and unmutes sound effects independently.
- [x] Button hover and click sounds play when SFX is on.
- [x] The cursor changes on hover and click, and returns to normal afterward.

## Reporting a Bug

When reporting a bug, include:

- Godot version and operating system
- Steps to reproduce
- Expected behavior
- Actual behavior
- Relevant messages from the Godot **Output** panel
- Whether it happens on a fresh save, an existing save, or both

## Final Validation Checklist

- [x] Test the project from a clean clone or freshly extracted source archive.
- [x] Confirm that all assets load without warnings.
- [x] Test a fresh save and an existing save.
- [x] Verify reset and restart behavior.
- [x] Test the exported Windows build on a machine without the Godot editor installed.
- [x] Review third-party asset acknowledgements in [Assets & Credits](ASSETS_AND_CREDITS.md).