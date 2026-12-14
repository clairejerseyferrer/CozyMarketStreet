# Game Design Document

> **Cozy Market Street** (originally approved as *"Lemonade Stand Idle"*)
> Proposed by Cristan N. Generillo. Submitted by Claire Jersey I. Ferrer (Leader), Mary Celynia Garcia, Devieth Jushua M. Anto, Cristan N. Generillo, and Emmanuel P. Sumalo.

## 1. Concept

Cozy Market Street is a simple idle tycoon game in which players manage and expand a small market business. Money is earned passively over time. The player decides how to spend it: upgrade an existing stand, or unlock a new one.

The goal is a relaxing, easy-to-understand experience for casual players. There are no time limits, enemies, or failure states. The only "challenge" is deciding where each dollar does the most good.

## 2. Game Concept Summary

| | |
|---|---|
| **Perspective** | 2D, interface-driven idle tycoon with a market environment |
| **Genre** | Simulation / Idle / Tycoon |
| **Art style** | Minimalist / flat, with a cozy pixel-art market |
| **Target platform** | PC (Windows); possible future support for Android |
| **Target audience** | Casual players who enjoy simple simulation and idle games |
| **Engine / language** | Godot 4 / GDScript |

## 3. Core Loop

```mermaid
flowchart LR
    A[Stands earn money every second] --> B{Enough money?}
    B -->|Upgrade a stand| C[Stand level goes up<br/>income per second increases]
    B -->|Unlock a new stand| D[New shop opens<br/>higher base income]
    C --> A
    D --> A
    C --> E{All stands at level 50?}
    D --> E
    E -->|Yes| F[Completion screen]
    E -->|No| A
```

1. **Earn:** once per second, every unlocked stand pays out `level × base income`.
2. **Spend:** the player upgrades a stand or unlocks a new one.
3. **Grow:** income per second rises, which funds the next purchase.
4. **Finish:** the game is completed when every stand reaches the maximum level.

## 4. Progression & Economy

### Formulas

| Value | Formula |
|---|---|
| Income per second (per stand) | `level × base_income` |
| Upgrade cost (to go from level *n* to *n+1*) | `int(base_upgrade_cost × 1.15^(n − 1))` |
| Maximum level | 50 for every stand |
| Starting state | Lemonade Stand unlocked at level 1 with $0 |

### Stand Data

| # | Stand | Unlock Cost | Base Income | Base Upgrade Cost | Max Income (Lv. 50) | Total Upgrade Cost to Max* |
|---|---|---:|---:|---:|---:|---:|
| 1 | Lemonade Stand | Free | $1/s | $10 | $50/s | ≈ $62.7K |
| 2 | Juice Stand | $100 | $5/s | $50 | $250/s | ≈ $313.7K |
| 3 | Smoothie Bar | $500 | $25/s | $200 | $1,250/s | ≈ $1.3M |
| 4 | Coffee Shop | $2,000 | $100/s | $800 | $5,000/s | ≈ $5.0M |
| 5 | Dessert Cafe | $10,000 | $500/s | $3,000 | $25,000/s | ≈ $18.8M |
| 6 | SnackDo | $50,000 | $2,500/s | $12,000 | $125,000/s | ≈ $75.3M |

\* Sum of all upgrades from level 1 to level 50, excluding the unlock cost. Computed from the formulas above.

**Whole-game totals:** about **$100.8M** in total spending to finish everything, with a combined maximum income of about **$156.6K/s** once all six stands are maxed.

### Design Notes

- Each new stand has a **base income roughly 4–5× higher** than the previous one (1 → 5 → 25 → 100 → 500 → 2,500), so unlocking is always a meaningful jump compared with simply upgrading.
- Upgrade costs grow **15% per level**, so each stand's early levels are cheap and its late levels are a long grind. That is what makes "unlock something new" an attractive alternative to "keep upgrading".
- Money is displayed in short form (`K`, `M`, `B`) to keep the UI readable as numbers grow.

## 5. Features & Systems

![Locked and unlocked stands](images/s13-stand-states.png)


| System | Description |
|---|---|
| **Stands** | Six shops, each with its own level, upgrade cost, unlock cost, and staff sprite. Locked stands show an **Unlock** button; unlocked ones show level, upgrade cost, and an **Upgrade** button. |
| **Income popups** | Floating green `+$` text on every payout and red `-$` text on every purchase. |
| **Milestone popups** | Shown when a stand is unlocked and when a stand reaches max level. Click the close button or anywhere outside to dismiss. |
| **Completion screen** | Appears once all stands are at max level. The player can **restart** (clears the save) or return to the **title screen**. |
| **NPC shoppers** | Characters spawn from either side of the screen, walk across the market street, and occasionally stop to idle. They are purely visual elements and do not purchase items, interact with stands, or contribute to income. |
| **Auto-save** | Progress is written every second and after every upgrade or unlock. |
| **Settings** | Music toggle, SFX toggle, reset progress (with confirmation), and return to main menu. |
| **Layered popups** | Settings, confirmation, credits, milestone, and completion UI dim the background and block clicks on whatever is behind them. Most can be dismissed by clicking outside. |
| **Audio / cursor feedback** | Hover and click sounds, coin sounds for upgrade/unlock, an earn sound on payout, and a custom cursor with normal, hover, and click states. |

### Screenshots of key moments

![New stand unlocked popup](images/s05-unlock-popup.png)

![Max level popup](images/s06-max-level-popup.png)

![Completion screen](images/s07-completion.png)

![Settings popup](images/s08-settings.png)

![Credits popup](images/s10-credits.png)

![NPC shoppers on the street](images/s11-npcs.png)

## 6. User Interface Flow

```mermaid
flowchart TD
    T[Title Screen] -->|Play| M[Main Game]
    T -->|Settings| S1[Settings Popup]
    T -->|Credits| C[Credits Popup]
    T -->|Quit| Q[Exit]
    M -->|Settings button| S2[Settings Popup]
    S2 -->|Main Menu| T
    S2 -->|Reset Progress| R[Confirm Popup]
    R -->|Yes| T
    M -->|All stands maxed| D[Completion Screen]
    D -->|Restart| M
    D -->|Title| T
```

## 7. Art, Audio & Tools

- **Art & graphics:** The game uses third-party artwork and visual assets. See [Assets & Credits](ASSETS_AND_CREDITS.md) for the credited creators.
- **Audio:** The game uses third-party background music and sound effects.
- **Version control:** Git & GitHub.
- **Development tools:** Godot Engine, Canva, and Photopea.

## 8. Scope

**In scope (delivered):** the idle earn/upgrade/unlock loop, six stands, save/load, settings, title/credits/completion screens, NPC ambience, audio, and custom cursor.

**Out of scope for this version:** offline earnings, prestige/reset mechanics, mobile builds, and additional stand tiers. These are listed as possible future work.

### Scope Notes

- The proposal lists Android as a **possible future** platform. The current project is configured and tested for **Windows desktop** only.
- NPCs are ambient presentation. They are not connected to income or progression.
