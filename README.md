<div align="center">

<img src="Cozy-Market-Street-Icon.png" alt="Cozy Market Street logo" width="240">

# Cozy Market Street

**A relaxing idle tycoon where you grow a little market district, one stall at a time.**

![Godot](https://img.shields.io/badge/Godot-4.6-478CBF?style=for-the-badge&logo=godotengine&logoColor=white)
![GDScript](https://img.shields.io/badge/GDScript-2D-355570?style=for-the-badge)
![Platform](https://img.shields.io/badge/Platform-Windows-0078D6?style=for-the-badge&logo=windows&logoColor=white)
![Genre](https://img.shields.io/badge/Genre-Idle%20%2F%20Tycoon-8FBF5A?style=for-the-badge)
![Type](https://img.shields.io/badge/Academic-Team%20Project-F28C28?style=for-the-badge)


[![Download](https://img.shields.io/badge/⬇_Download-Windows_build-0078D6?style=for-the-badge)](https://github.com/clairejerseyferrer/CozyMarketStreet/releases/latest)

[Overview](#-overview) · [Features](#-features) · [How to Play](#-how-to-play) · [Getting Started](#-getting-started) · [Documentation](#-documentation) · [Team](#-team)

</div>

---


<p align="center"><img src="docs/images/s01-hero.gif" alt="Cozy Market Street gameplay" width="800"></p>

## 🍋 Overview

**Cozy Market Street** is a 2D idle tycoon built with **Godot 4** and **GDScript**. You begin with a single lemonade stand earning a trickle of money every second. Spend it to upgrade the stand, unlock new shops, and slowly turn a quiet park path into a thriving market street. The goal is a relaxing, easy-to-understand experience for casual players. There are no time limits, enemies, or failure states. The only "challenge" is deciding where each dollar does the most good.

The game was originally approved as **"Lemonade Stand Idle"** and grew into a six-shop market.

## 📸 Screenshots


<table>
  <tr>
    <td align="center"><img src="docs/images/s02-title-screen.png" width="400"><br><sub>Title screen</sub></td>
    <td align="center"><img src="docs/images/s03-early-game.png" width="400"><br><sub>Early game</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/images/s04-late-game.png" width="400"><br><sub>Late game</sub></td>
    <td align="center"><img src="docs/images/s07-completion.png" width="400"><br><sub>Completion screen</sub></td>
  </tr>
</table>

## ✨ Features

- 🍹 **Six shops to unlock and grow:** Lemonade Stand, Juice Stand, Smoothie Bar, Coffee Shop, Dessert Cafe, and SnackDo.
- 📈 **Passive income:** every stand earns money each second based on its level, with floating `+$` and `-$` popups.
- ⬆️ **50 levels per stand** with an upgrade cost that scales by 15% each level.
- 🏆 **Milestone popups and a completion screen** when you unlock a shop, max one out, or finish the whole street.
- 🚶 **A living street:** NPC shoppers wander in from both sides, walk, pause, and browse.
- 💾 **Auto-save:** progress is saved every second and after every purchase, and restored when you return.
- 🔊 **Polished feel:** custom pixel cursor with hover/click states, UI sound effects, looping background music, and separate Music/SFX toggles.
- 🪟 **Layered popups:** modal windows dim the background and block interaction with the UI underneath. Most can also be dismissed by clicking outside.
- ⚙️ **Settings menu:** mute music or sound effects, reset progress (with a confirmation popup), or head back to the main menu.

## 🎮 How to Play

1. Press **Play** on the title screen.
2. Watch your **Lemonade Stand** earn money every second.
3. Click **Upgrade** whenever you can afford it. Each level raises the stand's income.
4. Click **Unlock For $…** to open the next shop. Each new shop earns far more per level than the last.
5. Keep upgrading and unlocking until every stand reaches **MAX LEVEL (50)** to complete the game.

The core decision: *do you pour money into the stand you have, or save up to unlock the next one?*

### The Market at a Glance

| Stand | Unlock Cost | Income / Level | First Upgrade | Income at Lv. 50 |
|---|---:|---:|---:|---:|
| 🍋 Lemonade Stand | Free | $1/s | $10 | $50/s |
| 🧃 Juice Stand | $100 | $5/s | $50 | $250/s |
| 🥤 Smoothie Bar | $500 | $25/s | $200 | $1,250/s |
| ☕ Coffee Shop | $2,000 | $100/s | $800 | $5,000/s |
| 🍰 Dessert Cafe | $10,000 | $500/s | $3,000 | $25,000/s |
| 🍿 SnackDo | $50,000 | $2,500/s | $12,000 | $125,000/s |

Income per second = `level × base income`. Upgrade cost = `base cost × 1.15^(level − 1)`. See the [Game Design Document](docs/GAME_DESIGN.md) for the full economy breakdown.

## 🚀 Getting Started

### ▶️ Just want to try it?

- **On Windows:** grab the latest `.zip` from the [Releases page](https://github.com/clairejerseyferrer/CozyMarketStreet/releases/latest), extract it, and run `Cozy Market Street.exe`. The Windows release includes the exported game files. Keep the executable and its accompanying `.pck` file together if the PCK is not embedded.

> Windows may show a "Windows protected your PC" notice because the build isn't code-signed. Click **More info → Run anyway**.

### 🛠️ Run from source

**Requirements:** [Godot Engine 4.6](https://godotengine.org/download) (standard build, no .NET needed) and Git.

```bash
git clone https://github.com/clairejerseyferrer/CozyMarketStreet.git
cd CozyMarketStreet
```

1. Open Godot and click **Import**.
2. Select the `project.godot` file in the project folder.
3. Press **F5** (or the ▶ button) to run. The main scene is the title screen.

More detail is in [Setup & Build](docs/SETUP_AND_BUILD.md).

## 🧱 Built With

| | |
|---|---|
| **Engine** | Godot 4.6 (Forward Plus renderer) |
| **Language** | GDScript |
| **Target** | Windows (PC)
| **Save system** | JSON file in Godot's `user://` directory |
| **Art / audio tools** | Canva, Photopea, third-party asset packs |
| **Version control** | Git & GitHub |

## 💾 Save Data

Progress is stored locally in `user://save.json` and holds your money plus each stand's level and unlocked state. Use **Settings → Reset Progress** (with confirmation) or the completion screen's **Restart** to wipe it. Nothing is stored in the repository folder.

## 📁 Project Structure

```text
CozyMarketStreet/
├── art/            # Backgrounds, stall sprites, NPC & staff spritesheets, cursors
├── audio/          # Music and sound effects
├── fonts/          # Chicle and Super Bubble fonts
├── scenes/         # Title screen, main game, NPC, spawner, popups
├── scripts/        # GDScript game logic (autoloads, stands, NPCs, UI)
├── docs/           # Project documentation
├── project.godot   # Godot project configuration
└── export_presets.cfg
```

## 📚 Documentation

| Document | What's inside |
|---|---|
| [Game Design Document](docs/GAME_DESIGN.md) | Game concept, gameplay loop, economy, progression, and features |
| [Technical Documentation](docs/TECHNICAL_DOCUMENTATION.md) | Game architecture, scenes, scripts, and implemented systems |
| [Setup & Build Guide](docs/SETUP_AND_BUILD.md) | Requirements, project setup, running, and Windows export information |
| [Testing Guide](docs/TESTING.md) | Manual testing checklist and bug-reporting information |
| [Release Information](docs/RELEASING.md) | Information about the Windows game release |
| [Team Contributions](docs/TEAM_CONTRIBUTIONS.md) | Team roles and individual contributions |
| [Assets & Credits](docs/ASSETS_AND_CREDITS.md) | Third-party assets and their credited creators |

## 👥 Team

| Member | Role |
|---|---|
| **Claire Jersey Ferrer** | Lead Developer / Game Director |
| **Mary Celynia Garcia** | Project Coordinator & Documentation |
| **Devieth Jushua Anto** | Assistant Developer / NPC Systems |
| **Cristan Generillo** | Concept Creator / Testing Support |
| **Emmanuel Sumalo** | Audio Support / Testing Assistance |

Roles follow the in-game credits. Full breakdown in [Team Contributions](docs/TEAM_CONTRIBUTIONS.md).

## 🌱 Possible Future Work

- 📱 Android support (listed as a future target in the original proposal)
- 💤 Offline earnings when the game is closed
- 🏬 More stands, upgrades, and decorations for the street

## 🙏 Credits

Cozy Market Street uses art, audio, fonts, and cursors made by wonderful creators, including **kznhayami**, **theBESTER**, **zøne**, **Gravity Sound**, **Creator Assets**, **Sudtipos**, **fsuarez913**, and **Kenney**. See [Assets & Credits](docs/ASSETS_AND_CREDITS.md) for the full list.

## 📄 Usage & Copyright

This repository is publicly available for portfolio, educational, and reference purposes. Public access does not grant general permission to reuse the project's original materials. Third-party assets remain subject to their respective licenses and usage terms.

See [Usage & Copyright](USAGE_AND_COPYRIGHT.md) for details.

---

<div align="center">
<sub>Made with 🍋 as an academic team project.</sub>
</div>
