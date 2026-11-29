# Statsy

Statsy is a lightweight World of Warcraft character-statistics window for the Forever client. It displays important damage, critical-strike, hit, spell-power, and healing values in a compact movable frame.

## Features

- Melee and ranged damage
- Spell damage and spell healing
- Melee, ranged, and spell critical chance
- Melee, ranged, and spell hit rating percentage
- Movable window with lock/unlock controls
- Adjustable opacity
- Per-account saved position and visibility settings
- Simple visibility editor for showing only the stats you need
- Automatic updates when character statistics change

## Commands

| Command | Description |
| --- | --- |
| `/statsy` | Toggle the Statsy window |
| `/statsy show` | Show the window |
| `/statsy hide` | Hide the window |
| `/statsy edit` | Edit visible statistics |
| `/statsy unlock` | Allow the window to be moved |
| `/statsy lock` | Lock the window in place |
| `/statsy alpha 0.75` | Set the window opacity from `0.1` to `1.0` |
| `/statsy reset` | Reset the window position to the center |

## Installation

1. Download or clone the Statsy folder.
2. Copy it into your World of Warcraft `Interface/AddOns` directory.
3. Make sure the folder is named `Statsy` and contains `Statsy.toc`.
4. Enable Statsy on the character-selection AddOns screen.

## Usage

Unlock the frame with `/statsy unlock`, then drag it with the left mouse button. Use `/statsy edit` to choose which statistics are displayed. Select **Done** when finished, then use `/statsy lock` to prevent accidental movement.

Statsy saves configuration per account, including:

- Frame position
- Frame opacity
- Lock state
- Selected visible statistics

## Compatibility

Statsy is designed for the World of Warcraft Forever client and uses the client’s character-statistics APIs for damage, spell, critical, and hit values.

## License

No license has been specified yet. Add a license file before redistributing the project if required.
