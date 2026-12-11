# Bloons-Tower-Defense-6-Macro

Mostly intended for collection events, this is a beginner-friendly, easy-to-use AutoHotkey macro program that automates the gameplay of Bloons Tower Defense 6. In only **one** click, the bot can complete all expert maps on impoppable or easy difficulty. The script can target collection event bonus maps for maximum rewards. Outside just the events, it can also be used to farm monkey money, player xp, and tower xp as a byproduct. Customizable settings let you pick what expert maps it plays and on what difficulties, allowing anyone that meets the minimum requirements to utilize it.

## Requirements
### Required
* **AutoHotkey v1.1**: Download from [https://www.autohotkey.com](https://www.autohotkey.com)
* **Resolution**: 2560x1440
    * Some placements require pixel-perfect accuracy. If your monitor has a lower resolution, you can emulate it using the instructions provided in the report below.
* **Modifers**:
    *  Fast track mode must be enabled. The script is not programmed to work without it.
    *  Disable perks and mods since some modifiers throw off the script.
    *  Don't use double cash mode since it breaks the timing of the Sanctuary map and the script works without it.
<img width="25%" height="25%" alt="image" src="https://github.com/user-attachments/assets/0b9af356-9c7e-4d56-9d5f-45f0e7b6f607" />
    


* **Default Settings**: Ensure your in-game keybind settings are reset to default and auto-start is ON.
* **Benjamin**: Must be unlocked.
* **Maps**: At least one expert map must be unlocked. For maps on Impoppable difficulty, the Impoppable mode must be unlocked.

### Recommended
* **Monkey Knowledge**: Full monkey knowledge is recommended for Impoppable mode.
* **Visual Effects**: Turn off ambient map effects for better script consistency.
* **Cursor Size**: Use the default cursor size for consistent performance.
* **Window Scaling**: Use 100% Windows scaling, otherwise GUIs may be too big/small.

## Instructions
1. Download the latest release from the column on the right and extract the ZIP folder.
2. To modify settings, open the `config.ini` file in a text editor and follow the provided directions.
3. Launch the game and navigate to the main menu:

<img width="50%" height="50%" alt="image" src="https://github.com/user-attachments/assets/4cf1c817-b6d9-4c6c-ad42-9c78ca3493de" />

4. Run `Start_Script.ahk` from the main menu.
5. **Stopping the Script**:
    * Press the `=` key to stop the map and main scripts.
    * To stop the GUI, press the `-` key. This will reset the counters.
    * You may choose to stop only the game scripts while keeping the GUI active to maintain the insta-monkey counter.

## Capabilities
* **Expert Maps**: Automates every expert map on both Impoppable and Easy difficulties. Difficulty selection is managed via the `config.ini` file.
* **Smart Detection**: The macro includes logic to continue the loop even if you level up, the script fails a map, or a DLC advertisement pops up.
* **Bonus Maps**: Automatically selects and plays bonus maps or any other specific expert maps defined in the configuration.
* **Event Management**: Automatically opens event boxes when sufficient resources are collected and tracks each rarity insta-monkey in the GUI.
* **Live Status**: Displays the current action being performed in the top-right GUI.

## Notices
Certain maps utilize "cash drops" to improve script reliability. While the amount of monkey money you earn is greater than the cost of the drop, you may choose to disable them for maximum monkey money efficiency by selecting the "no cash drops" preset in the config file.

**Maps using cash drops on Impoppable:**
* Bloody Puddles
* Dark Dungeons
* Glacial Trail
* Workshop

**Maps with no cash drops:**
* Dark Castle
* Flooded Valley
* Infernal
* Muddy Puddles
* Tricky Tracks
* Ouch
* Quad
* Ravine
* Sanctuary
* All maps on Easy difficulty

## Emulating 2560x1440 Resolution
If your monitor resolution is lower than the script's hardcoded 2560x1440 requirement, you can create a custom high resolution via your GPU software.

| Step | NVIDIA (GeForce) | AMD (Radeon / Adrenalin) | Intel (Integrated / UHD) |
| :--- | :--- | :--- | :--- |
| **1. Open Panel** | Right-click desktop -> NVIDIA Control Panel | Right-click desktop -> AMD Software -> Settings | Install Intel Graphics Command Center from MS Store |
| **2. Custom Resolution** | Display -> Change resolution -> Customize -> Create Custom Resolution | Display -> Custom Resolutions -> Create New | Display -> Custom Resolutions -> Add |
| **3. Set Specs** | 2560x1440 @ 60Hz (Timing: Automatic/CVT-RB) | 2560x1440 @ 60Hz (Timing: Automatic/CVT-RB) | 2560x1440 @ 60Hz (Timing: Automatic) |
| **4. Test** | Click Test -> Confirm | Click Save/Test -> Confirm | Click Apply/Test -> Confirm |
| **5. Set Primary** | Select new resolution -> Apply | Select new resolution -> Apply | Select new resolution -> Apply |
| **6. Scaling** | System -> Display -> Scale = 100% | System -> Display -> Scale = 100% | System -> Display -> Scale = 100% |
| **7. Launch** | Run BTD6 (Windowed Fullscreen recommended) | Run BTD6 (Windowed Fullscreen recommended) | Run BTD6 (Windowed Fullscreen recommended) |

## Disclaimer
**USE AT YOUR OWN RISK.**
The software is provided "as is" without warranty of any kind, express or implied. While it is unlikely you will be flagged for cheating, it is not impossible. The author is not responsible for any consequences resulting from the use of this program. Use cautiously and only in single-player mode for best practice.

## Copyright
Copyright © 2026 evsny24.
All rights reserved.

This project is provided for personal and educational use only. You may not copy, modify, distribute, sublicense, or use this project or any part of it for commercial purposes without explicit written permission from the author.
