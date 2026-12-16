# Mad-East

An offline, single-player generational civilization and kingdom simulator.

## Project status
**Foundation phase — prototype in progress.** This repository currently contains the initial Godot project scaffold, not a complete game.

## Locked design pillars
- Offline single-player only; no multiplayer and no required online AI/API.
- One continuous fictional world map.
- Fictional AI-controlled kingdoms evolve independently.
- Player can explore in third person and manage the wider realm in strategy mode.
- Generational succession: rulers age and die; heirs continue the dynasty.
- Civilization progresses from an ancient starting era toward modern and fictional future eras.
- After the 1950-era threshold, progression and management complexity rise substantially.
- Kingdom names, flags, capitals, currencies, cultures, religions, symbols, and all lore must be fictional. Never use real-world religion, culture, or currency names. The world's common language is English.

## Current prototype target
A small landscape 3D test scene with a controllable placeholder ruler. This is a technical foundation, not yet the full world simulation.

## Technology
- Godot 4.x
- GDScript
- Android as an early test target
- GitHub for source control

## Build notes
Open this folder in Godot 4.x and run `project.godot`. Android export requires the Android export templates and SDK/JDK configured in Godot.

## Performance target
Initial test target: OPPO A57 (2022), Helio G35, 4 GB physical RAM. Keep the first prototype lightweight; virtual RAM is not treated as equivalent to physical RAM.

## License
No license has been selected yet. Add one before distributing the project.
