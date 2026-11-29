Statsy
======

Installation:
1. Copy the Statsy folder into your World of Warcraft\Interface\AddOns folder.
2. Enable Statsy at the character-select AddOns screen.

Usage:
- Drag the window with the left mouse button.
- /statsy        Toggle the window.
- /statsy show   Show the window.
- /statsy hide   Hide the window.
- /statsy edit   Choose which stats are visible.
- /statsy unlock Allow the window to be moved.
- /statsy lock   Lock the window in place.
- /statsy alpha  Set opacity, for example `/statsy alpha 0.75`.
- /statsy reset  Reset its position to the center.

The position, opacity, and visible stats are saved per account. The window has a dark transparent background and updates when player damage or stats change. Hit rows show the percentage supplied by hit rating and stay stable during combat.

Code is split into `Core`, `Stats`, and `UI` modules, with event and command handling kept in their own files. Load order is defined in `Statsy.toc`.
