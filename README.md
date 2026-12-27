# Cole Clicker

A small incremental clicker game made with Godot and GDScript. Click to earn Coles, buy upgrades, and build up passive income.

![Godot 4.7](https://img.shields.io/badge/Godot-4.7-478CBF?logo=godotengine&logoColor=white)
[![MIT License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## How to play

1. Click the Cole button to earn Coles.
2. Spend Coles on upgrades as they become affordable.
3. Buy Ryan and Arman to earn Coles automatically every second.

Progress is saved locally and loaded when you open the game again.

## Upgrades

| Upgrade | Starting price | Effect |
| --- | ---: | --- |
| Gavin | 20 Coles | +1 Cole per click |
| Felix | 100 Coles | +10 Coles per click |
| Ryan | 1,000 Coles | +32 Coles per second |
| Arman | 10,000 Coles | +128 Coles per second |

Prices increase after each purchase.

## Run locally

You’ll need Godot 4.7 or a compatible newer version.

1. Clone the repository.

   ```bash
   git clone https://github.com/elon-mouse/Cole-Clicker.git
   cd Cole-Clicker
   ```

2. Open Godot and import the `project.godot` file.
3. Press **F5** to run the project.

## Project layout

```text
Cole-Clicker/
├── project.godot       # Godot project settings
├── scenes/
│   └── game.tscn        # Main game scene
├── scripts/
│   ├── cole.gd         # Clicking and passive income
│   ├── gavin.gd        # Click upgrades
│   ├── felix.gd        # Click upgrades
│   ├── ryan.gd         # Passive income upgrades
│   ├── arman.gd        # Passive income upgrades
│   └── save.gd         # Local save and load
└── LICENSE             # MIT license
```

The `*_label.gd` scripts keep upgrade and balance labels in sync with the game state.

## Screenshot
<img width="3316" height="1865" alt="6CB6173C-43EA-412B-A7C8-DFDB82B03C3E_1_201_a" src="https://github.com/user-attachments/assets/3d7ed2f7-7a43-41bc-8b35-3498998f4537" />


