# Technical Documentation

This document explains how Cozy Market Street is put together: the engine setup, scenes, scripts, and the systems that tie them together.

## 1. Overview

| | |
|---|---|
| **Engine** | Godot 4.6 (Forward Plus renderer) |
| **Language** | GDScript |
| **Display** | `canvas_items` stretch mode, `expand` aspect; UI and scene layouts are authored around 1152 × 648 |
| **Texture filtering** | Nearest (`default_texture_filter=0`) to keep pixel art crisp |
| **Windows renderer** | Direct3D 12 |
| **Main scene** | `scenes/TitleScreen.tscn` |
| **Save location** | `user://save.json` |

## 2. Architecture

```mermaid
flowchart TB
    subgraph Autoloads["Autoloads (global singletons)"]
        SM[SaveManager]
        AM[AudioManager]
        CM[CursorManager]
    end

    TS[TitleScreen] -->|change scene| MAIN[Main]

    subgraph MainScene["Main scene"]
        MAIN --> STANDS["6 × Stand panels"]
        MAIN --> SPAWN[NPC Spawner]
        SPAWN --> NPC["NPC instances"]
        MAIN --> UI["UILayer: Settings, Milestone, Completion"]
        MAIN --> POP[PopupLayer: floating text]
    end

    MAIN -->|save / load| SM
    STANDS -->|play sfx| AM
    UI -->|toggle music / sfx| AM
    BTN[cursor_button.gd buttons] --> CM
    BTN --> AM
```

**Key idea:** `main.gd` owns the game state (money and income) and runs the one-second economy loop. Each `stand.gd` owns its own state (level and unlocked flag) and talks back to the main scene when the player buys something. Cross-cutting services (saving, audio, cursor) are **autoloads**, so any script can call them directly.

![main.tscn scene tree in Godot](images/s12-godot-scene-tree.png)

## 3. Autoloads

Configured in `project.godot` under `[autoload]`.

| Autoload | Script | Responsibility |
|---|---|---|
| `SaveManager` | `scripts/SaveManager.gd` | Writes and reads the JSON save file with error handling. |
| `AudioManager` | `scripts/AudioManager.gd` | Holds sound resources, loops background music, plays one-shot SFX, and mutes the Music/SFX buses. |
| `CursorManager` | `scripts/CursorManager.gd` | Loads the three cursor textures and swaps the active custom cursor. |

## 4. Scenes

| Scene | Purpose |
|---|---|
| `TitleScreen.tscn` | Play, Settings, Credits, Quit. Includes the credits popup. |
| `main.tscn` | The game: top bar (money, income, settings), a `ScrollContainer` holding a `GridContainer` of six stand panels, the NPC spawner, popup layers, milestone popup, and completion screen. |
| `npc.tscn` | A `CharacterBody2D` shopper with an `AnimatedSprite2D` and an off-screen notifier. |
| `np_cspawner.tscn` | Node that spawns NPCs on a timer. |
| `settings_popup.tscn` | Music/SFX toggles, reset, main menu. Reused on the title screen and in-game. |
| `ConfirmPopup.tscn` | "Are you sure?" dialog for resetting progress. |
| `popup_text.tscn` | Floating `+$` / `-$` label. |

### Main scene tree (simplified)

```text
Main (Control)                       main.gd
├── ParkBackground (TextureRect)
├── TopBar (HBoxContainer)
│   ├── MoneyLabel
│   ├── IncomeLabel
│   └── SettingsButton
├── ScrollContainer
│   └── GridContainer
│       ├── LemonadeStand (Panel)    stand.gd
│       ├── JuiceStand
│       ├── SmoothieBar
│       ├── CoffeeShop
│       ├── DessertCafe
│       └── SnackDo
├── NPCspawner                       np_cspawner.gd
├── Trees (Sprite2D)
├── PopupLayer (CanvasLayer)         floating text
└── UILayer (CanvasLayer)
    ├── MilestoneDimmer / MilestonePopup   milestone_popup.gd
    ├── SettingsPopup                      settings_popup.gd
    └── CompletionScreen                   completion_screen.gd
```

## 5. Scripts

| Script | Attached to | What it does |
|---|---|---|
| `main.gd` | Main | Holds `money` and `income_per_second`; runs the income loop; formats money; handles save/load of the whole game; detects completion. |
| `stand.gd` | Each stand panel | Level, unlocked flag, income, upgrade cost, button logic, milestone popups, save/load for itself. |
| `npc.gd` | NPC | Picks a random appearance, walks in a set direction, randomly pauses, deletes itself when off-screen. |
| `np_cspawner.gd` | NPCspawner | Spawns NPCs at an interval, capped at a maximum, from the left or right edge. |
| `SaveManager.gd` | Autoload | JSON save/load. |
| `AudioManager.gd` | Autoload | Music and SFX. |
| `CursorManager.gd` | Autoload | Cursor textures. |
| `cursor_button.gd` | Buttons | Hover/click cursor swap and hover/click sounds. |
| `title_screen.gd` | TitleScreen | Menu buttons and credits popup. |
| `settings_popup.gd` | SettingsPopup | Toggles, reset, main menu; click-outside to close. |
| `confirm_popup.gd` | ConfirmPopup | Deletes the save file on confirm and returns to the title. |
| `milestone_popup.gd` | MilestonePopup | Shows title/message with a dimmer; closes on click outside. |
| `completion_screen.gd` | CompletionScreen | Restart (deletes the save, reloads) or go to title. |
| `popup_text.gd` | Floating text | Tween that floats up and fades out, then frees itself. |

## 6. Systems in Detail

### 6.1 Economy loop (`main.gd`)

`start_income_loop()` runs forever after `_ready()`. Each second it:

1. Waits 1.0 second with a scene-tree timer.
2. Loops through every stand, calling `get_income()`; adds it to `money` and spawns a green `+$` popup beside each earning stand.
3. Plays the earn sound if anything was earned.
4. Refreshes the top bar and every stand's UI (so buttons enable/disable as money changes).
5. Saves the game.
6. Checks `check_game_completion()` and shows the completion screen once.

### 6.2 Stands (`stand.gd`)

Each stand exposes these `@export` values, so they are edited in the Godot inspector per stand:

| Export | Meaning | Default |
|---|---|---|
| `stand_name` | Display name used in popups | `"Stand"` |
| `base_income` | Income per level per second | `1` |
| `unlock_cost` | Price to open the stand | `0` |
| `unlocked` | Whether it starts open | `true` |
| `max_level` | Level cap | `50` |
| `base_upgrade_cost` | Cost of the first upgrade | `10` |

`growth_rate` is fixed at `1.15`. Core functions:

```gdscript
func get_upgrade_cost():
    return int(base_upgrade_cost * pow(growth_rate, level - 1))

func get_income():
    if not unlocked:
        return 0
    return level * base_income
```

Buying an upgrade or unlock subtracts money from `main`, spawns a red popup, plays a sound, recalculates total income, saves, and refreshes both stand and main UI. Reaching max level or unlocking a stand opens the milestone popup.

### 6.3 Saving & loading

- `main.gd` builds a dictionary: total `money` plus a per-stand dictionary keyed by node name, using each stand's `get_save_data()` (`level`, `unlocked`).
- `SaveManager` stringifies it to JSON and writes `user://save.json`. It checks for open/write errors and logs them with `push_error`.
- On load, a missing file, unreadable file, invalid JSON, or non-dictionary data all safely return an empty dictionary, so the game simply starts fresh.
- **Reset / Restart** deletes `save.json` and returns to the title (or reloads the scene).

Example save file:

```json
{
  "money": 1520,
  "stands": {
    "LemonadeStand": { "level": 12, "unlocked": true },
    "JuiceStand":    { "level": 3,  "unlocked": true },
    "SmoothieBar":   { "level": 1,  "unlocked": false }
  }
}
```

**Save location on Windows:** `%APPDATA%\Godot\app_userdata\Cozy Market Street\save.json`

### 6.4 Audio (`AudioManager.gd`)

- Two audio buses are defined in `default_bus_layout.tres`: **Music** and **SFX**, both routed to Master.
- Background music (`Pastel Dreaming`) loops by replaying when it finishes.
- `play_sfx(sound)` creates a temporary `AudioStreamPlayer` on the SFX bus and frees it when done, so overlapping sounds are fine.
- The Music and SFX toggles mute their bus rather than stopping playback.

### 6.5 Cursor & button feedback

`cursor_button.gd` is attached to buttons. On hover it switches to the hover cursor and plays a hover sound; on press it switches to the click cursor and plays a click sound; on exit it restores the normal cursor.

### 6.6 NPC system

**Spawner (`np_cspawner.gd`)**

| Setting | Value |
|---|---|
| `spawn_interval` | 2.0 s |
| `max_npcs` | 8 |
| `spawn_distance` | 80 px outside the screen edge |
| `lane_positions` | y = 340 and y = 590 (with ±10 px jitter) |

Each spawn picks the left or right side at random and sets the NPC's walking direction to cross the screen.

**NPC (`npc.gd`)**

- Chooses a random type from 11 appearances (`blue`, `red`, `purple`, `pink`, `green`, `yellow`, `mj`, `juice`, `lemon`, `cafe`, `snackdo`).
- Walks at `move_speed` 60. Every 3–7 seconds there is a 30% chance it stops for 2–5 seconds and plays an idle animation.
- Animations are named `<type>_walk` and `<type>_idle`.
- Frees itself when it leaves the screen.

NPCs are purely visual. They do not buy anything or change income.

### 6.7 Modal popups & input blocking

Every popup sits on top of a **dimmer** (a semi-transparent `ColorRect`) that dims the background and stops mouse input from reaching the UI behind it.

| Popup | Scene / script | Behavior |
|---|---|---|
| Settings | `settings_popup.tscn`, `settings_popup.gd` | Dims the game. Clicking outside the panel closes it. |
| Confirm reset | `ConfirmPopup.tscn`, `confirm_popup.gd` | Layered **above** Settings with its own dimmer. Clicking outside closes only the confirmation and leaves Settings open. |
| Credits | `TitleScreen.tscn`, `title_screen.gd` | Dims the title screen. Close with the **x** button or by clicking outside. |
| Milestone | `main.tscn`, `milestone_popup.gd` | Dims the game. Close with the button or by clicking outside. |
| Completion | `main.tscn`, `completion_screen.gd` | Full-screen overlay that stops clicks from passing through. Only its own buttons are usable. |

![Reset confirmation over Settings](images/s09-confirm-reset.png)

## 7. Assets Layout

```text
art/
├── background/   title_bg, main_bg, completion_bg, trees
├── cursors/      cursor_normal, cursor_hover, cursor_click
├── NPC/          NPC_spritesheet1-3, stall-staffs
└── stands/       red / yellow / blue stalls (short and long)
audio/
├── music/        Pastel Dreaming.mp3
└── sfx/          collect_coin_3, collect_coin_7, click, hover, earn-money
fonts/            Chicle-Regular.ttf, Super Bubble.ttf, OFL.txt
```

## 8. Maintaining the Project

Godot stores resource metadata in `.import` and `.uid` files next to assets and scripts, and scenes refer to assets through `res://` paths and UIDs. Keep those files in version control, and rename or move files **inside the Godot editor** (not in the file explorer) so references update correctly.

## 9. Known Limitations

- **No offline earnings:** income is only generated while the game is open, because the economy runs on an in-game one-second loop.
- **Numbers use Godot's default integer/float types:** extremely large values beyond the intended economy range are not specially handled.
- **Single save slot:** there is one save file per user profile.
- **Windows only:** only a Windows export preset is configured.
