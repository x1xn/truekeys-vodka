# TrueKeys 0.4.0-vodka.1

This independent Windows build is based on FiveNine/truekeys 0.4.0,
commit `7fed5c49958c45b0df638ad44bdabe53064a2ed7`. It preserves the upstream
meditation, carried-weapon selection, focus recapture and activation-click changes.

## Changes for VODKA

- Register foreground raw mouse input on the TrueKeys window when installing its
  window subclass. Registration uses flags zero, preserving legacy clicks and
  wheel messages without requesting background input. This permits disabling
  VODKA's own mouse handler while retaining TrueKeys camera movement.
- Handle foreground client-area `WM_SETCURSOR`: hide the cursor during gameplay
  and restore the arrow when TrueKeys requests a menu cursor. Do not change the
  thread's `ShowCursor` counter. Inactive windows retain host handling.
- Include Windows tests for actual raw input registration and cursor hide/restore.

The changes touch `crates/host/src/os.rs`, `crates/controls/src/lib.rs` and the
input documentation in `crates/controls/src/camera.rs`. Default bindings are unchanged.
No controller emulation or game files are included. License: GPL-3.0-only.

## Install or update

1. Close the game. Keep your personal `truekeys.ini` somewhere outside the game
   folder before updating. This is especially important before uninstalling:
   upstream 0.4.0 Uninstall deletes settings, their backups and logs.
2. Extract the entire Windows package. Keep `truekeys-installer.exe` and its
   matching `truekeys.dll` together. Run the installer, select the full game
   folder, then choose Install or Update. The installer preserves personal INI
   changes when updating and verifies the custom DLL's hash.
3. In the bindings file actually selected by VODKA, set `Enabled = 0` without a
   second `Enabled = 1` entry. Leave the game path pointing at this same folder.
   Edit TrueKeys bindings in the game's `truekeys.ini`; VODKA's Controls editor
   controls its own handler and may re-enable that handler.
4. Preserve `amd_fidelityfx_loader_xbox_original.dll`. It is the game's original
   loader. Do not put this package's DLL in VODKA's `mods` folder.

Using the stock TrueKeys installer later replaces these local runtime changes.

## Build on Windows

Use Rust 1.98.1, the Windows x64 MSVC target, Python 3 and Pillow. Run
`./Build-Vodka.ps1 -Python <path-to-python.exe>` from PowerShell. Build the runtime
before the installer: the installer embeds the exact runtime length and SHA-256.

## Verification limits

See the delivered validation report for commands and results. Compilation and
unit tests do not establish gameplay compatibility with VODKA 0.6.0. Test camera
movement, menus, cursor visibility, Alt+Tab, activation clicks, weapon selection
and meditation in the game before calling this build gameplay-verified.
