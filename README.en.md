# TrueKeys for VODKA

[Русский](README.md)

A keyboard and mouse patch for [VODKA](https://github.com/skuza-oss/vodka), based on [TrueKeys 0.4.0](https://github.com/FiveNine/truekeys). Enables raw mouse input with VODKA's built-in input disabled and hides the system cursor during gameplay.

## Installation

1. Close the game. Download **TrueKeys-0.4.0-vodka.1-WINDOWS.zip** from [Releases](https://github.com/x1xn/truekeys-vodka/releases) and extract the entire archive.
2. Open **truekeys-installer.exe**. Keep **truekeys.dll** beside the installer.
3. Click **Browse**, select the complete game folder containing the game EXE, then click **Install / Update**. If your game is in `vodka/game`, select that folder, not the folder containing `vodka.exe`.
4. Open **Settings → Keybinds** in the VODKA launcher. This page shows the path to the active **bindings.ini**:

![Where to find the bindings.ini path](docs/vodka/bindings-path.png)

Open the file at the path shown in your launcher using a text editor. **Add this at the very top, as the first line**:

```ini
Enabled = 0
```

If `Enabled = 1` already exists, change it to `Enabled = 0` and move it to the top. Keep only one `Enabled` line. Save the file. This disables VODKA's built-in input so it does not conflict with TrueKeys.

5. Select the same game folder in the launcher and launch as usual.

## Settings and uninstalling

Edit your bindings in **truekeys.ini** beside the game EXE. **Update** preserves your custom bindings; do not overwrite your INI with the bundled default. VODKA's own **Controls / Keybinds** editor manages its separate input system and may enable it again.

Do not delete **amd_fidelityfx_loader_xbox_original.dll**. Before clicking **Uninstall**, copy your `truekeys.ini` outside the game folder: TrueKeys 0.4.0 uninstall removes settings and logs. After uninstalling, set `Enabled = 1` if you want to use VODKA's built-in input.

Independent build **0.4.0-vodka.1**. Source and build instructions: [VODKA.md](VODKA.md). License: [GPL-3.0-only](LICENSE). No game files are included.

![What am I supposed to do with you now?](docs/vodka/ending.png)
