# Setup & Build Guide

## Requirements

| Tool | Version |
|---|---|
| [Godot Engine](https://godotengine.org/download) | 4.6 (standard build) |
| Git | Any recent version |
| OS | Windows (the configured export target) |

> The project's `project.godot` is saved with Godot 4.6 features. Opening it in an older 4.x editor may show warnings or fail to load.

## Running the Game in the Editor

1. Clone the repository:
   ```bash
   git clone https://github.com/clairejerseyferrer/CozyMarketStreet.git
   ```
2. Open Godot and click **Import**.
3. Browse to the project folder and select `project.godot`.
4. Click **Import & Edit**.
5. Press **F5** to run. The game starts at the title screen.

The first time the project opens, Godot generates a `.godot/` cache folder. It is git-ignored and safe to delete.

## Exporting for Windows

An export preset named **Windows Desktop** is already configured (x86_64, PCK not embedded).

1. In Godot, go to **Editor → Manage Export Templates** and install the templates matching your editor version.
2. Go to **Project → Export**.
3. Select **Windows Desktop** and click **Export Project**.
4. The output goes to `export/Cozy Market Street.exe`.

By default the PCK is **not embedded**, so ship the `.exe` **together with** its `.pck` file in one folder. For a simpler single-file download, turn on **Embed PCK** under **Binary Format** before exporting.

## Save File Location & Resetting

The save is stored at `user://save.json`, which on Windows is:

```text
%APPDATA%\Godot\app_userdata\Cozy Market Street\save.json
```

To start over, either use **Settings → Reset Progress** inside the game or delete that file.

## Troubleshooting

| Problem | Fix |
|---|---|
| Project won't open or shows version warnings | Use Godot **4.6**. |
| Export button is greyed out or errors about templates | Install export templates (**Editor → Manage Export Templates**). |
| Game starts with no progress | Expected if no save exists. Progress is stored per computer user profile. |
| Black screen or crash on an older GPU | The project uses Forward Plus with Direct3D 12 on Windows. In **Project Settings → Rendering**, try the Compatibility renderer or a different Windows driver. |
| No sound | Check the Music/SFX toggles in **Settings**, and your system volume. |
