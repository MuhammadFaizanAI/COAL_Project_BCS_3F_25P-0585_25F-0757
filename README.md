# Super Mario Engine — EL-2003 COAL Semester Project

A single-level, side-scrolling platform game written **entirely in 16-bit x86 assembly language** (NASM, `.COM` format) and run inside **DOSBox**.

Everything — graphics, keyboard, timer, physics, collisions, enemies, score and menus — is written by hand, without any library.

| | |
|---|---|
| **Course** | EL-2003 Computer Organization and Assembly Language |
| **Section** | BCS-3F (3rd semester) |
| **Lab instructor** | Sir Shehzad Tanveer |
| **Repository** |[https://github.com/MuhammadFaizanAI/COAL_Project_BCS_3F_25P-0585_25F-0757](https://github.com/MuhammadFaizanAI/COAL_Project_BCS_3F_25P-0585_25F-0757) |
| **Language / tools** | NASM (16-bit, `-f bin`), DOSBox 0.74, VGA mode 13h (320 × 200, 256 colours) |

**Contents:** [Team](#team) · [Features](#features) · [Screenshots](#screenshots) · [Controls](#controls) · [Game rules](#game-rules) · [Repository layout](#repository-layout) · [Build and run](#build-and-run) · [How it works](#how-it-works-short) · [Code flow](#code-flow-flowcharts) · [Deviations](#deviations-from-the-manual) · [Limitations](#known-limitations)

## Team

| Member | Roll no. | Modules designed |
|---|---|---|
| Muhammad Soban | 25F-0757 | 1, 2, 3, 4, 5, 6, 13, 14 – skeleton, video, map, sprites, frame buffer, camera, text/HUD, screens and menus |
| Muhammad Faizan | 25P-0585 | 7, 8, 9, 10, 11, 12, 15 – keyboard, timer, physics, collision, enemies, blocks/power-ups, win/lose/restart |

## Features

- Smooth pixel scrolling over a **60 × 12 tile level** (960 pixels wide) with a camera that follows Mario.
- **Small and Super Mario** (1 or 2 hearts), blinking invulnerability after being hurt.
- Momentum physics in **8.8 fixed point**: walk, run (Left Shift), variable-height jump, gravity, braking.
- Blocks: brick, "?" coin block, "?" mushroom block, empty block, pipes, stairs; free coins; flag pole.
- Enemies: **Goomba** and **Koopa** with their shell (still / kicked / sliding), stomp **chain scoring**, shells that kill other enemies.
- Pits, a 300-second clock, 3 lives, 100 coins = 1-UP.
- Title menu, pause, life-lost, game-over and level-complete screens (state machine with a jump table).
- **Double buffering**: everything is drawn into a 64,000-byte off-screen buffer and copied to video memory once per frame.
- Own **keyboard (INT 09h)** and **timer (INT 08h, about 30 Hz)** interrupt handlers; the original handlers are restored on exit.

## Screenshots

Real captures of the game running in DOSBox.

| | |
|---|---|
| ![Title screen with menu](screenshots/01_title_screen.png) | ![Start of the level with HUD](screenshots/02_gameplay_start.png) |
| *Title screen with menu* | *Start of the level with HUD* |
| ![Scrolling: pipes, Koopa shell and Goomba](screenshots/03_pipes_koopa_goomba.png) | ![Mushroom released from a block](screenshots/04_mushroom.png) |
| *Scrolling: pipes, Koopa shell and Goomba* | *Mushroom released from a block* |
| ![Death hop after touching an enemy](screenshots/05_death_by_enemy.png) | ![Falling into a pit](screenshots/06_death_by_pit.png) |
| *Death hop after touching an enemy* | *Falling into a pit* |
| ![Life-lost screen](screenshots/07_life_lost.png) | ![Flag pole touched high](screenshots/08_flag_pole_high.png) |
| *Life-lost screen* | *Flag pole touched high* |
| ![Flag pole touched low](screenshots/09_flag_pole_low.png) | ![Level Complete with time bonus](screenshots/10_level_complete.png) |
| *Flag pole touched low* | *Level Complete with time bonus* |
| ![Pause screen](screenshots/11_pause.png) | ![Game Over screen](screenshots/12_game_over.png) |
| *Pause screen* | *Game Over screen* |


## Controls

| Key | Action |
|---|---|
| Left / Right arrow | Move |
| Left Shift (hold) | Run |
| Space | Jump (tap = short hop, hold = high jump, no double jump) |
| Up / Down arrow, Enter | Move menu highlight, select |
| P | Pause / resume |
| Esc | Back to title screen (from the title: exit to DOS) |

### Debug keys (for the demonstration only)

| Key | Effect |
|---|---|
| F1 | Set the remaining time to 5 seconds (to test "time up") |
| F2 | Set coins to 99 (next coin gives a 1-UP) |
| F3 | Become Super Mario |

## Game rules

| Event | Result |
|---|---|
| Map coin / coin from "?" block | +200 points, COINS +1 (100 coins: +1 life, coins back to 0) |
| Mushroom | +1000 and Small → Super |
| Brick hit by Super Mario | brick breaks, +50 (Small Mario only bumps it) |
| Stomp chain (one jump) | 100, 200, 400, 500, 800, 1000, 2000, 4000, 5000, 8000, then 1-UP |
| Kick a still shell / shell kills an enemy | +400 / +500 each |
| Flag pole | 5000 (top), 2000, 800, 400, 100 (bottom) by height |
| Level complete | time left × 50 bonus |
| Enemy touch as Super | becomes Small, blinks about 2 s |
| Enemy touch as Small, pit, or time 0 | death animation, lives −1, life-lost screen, level restarts |

## Repository layout

```text
MarioGameUsingAssembly/
├── mario.asm          main file: [org 0x0100], jmp start, and one %include per source file
├── build.bat          builds MARIO.COM
├── MARIO.COM          the built game
├── README.md
├── screenshots/       figures used in the README and the report
│   ├── 01_title_screen.png
│   └── 02_gameplay_hud.png
└── src/               the program, split by topic (DOS 8.3 file names)
    ├── 01_data.asm    constants, variables, tables, strings, screen lists
    ├── 02_art.asm     sprite/tile art, level map, enemy table
    ├── 03_main.asm    start, main loop, init, video mode, palette, pixels, rectangles
    ├── 04_frame.asm   frame buffer, sprites, tile map
    ├── 05_input.asm   keyboard ISR, timer ISR, hooking interrupts
    ├── 06_hero.asm    movement, jump, gravity
    ├── 07_coll.asm    hitbox, collisions, camera
    ├── 08_block.asm   blocks, coins, mushroom, score
    ├── 09_enemy.asm   Goomba, Koopa, shell, stomp, kick
    ├── 10_text.asm    ROM font, text, numbers, HUD
    ├── 11_draw.asm    drawing hero/enemies, game states, menus, screens
    └── 12_flow.asm    death, win, restart, new game
```

| File | Modules | Owner |
|---|---|---|
| `01_data.asm` | 1 (data) | both |
| `02_art.asm` | 3, 4, 11 (data) | Soban |
| `03_main.asm` | 1, 2 | Soban |
| `04_frame.asm` | 5, 4, 3 | Soban |
| `05_input.asm` | 7, 8 | Faizan |
| `06_hero.asm` | 9 | Faizan |
| `07_coll.asm` | 10, 6 | Faizan |
| `08_block.asm` | 12, 13 (score logic) | Faizan |
| `09_enemy.asm` | 11 | Faizan |
| `10_text.asm` | 13 | Soban |
| `11_draw.asm` | 14 | Soban |
| `12_flow.asm` | 15 | Faizan |

## Build and run

### Requirements

- [NASM](https://www.nasm.us/) (the DOS version works inside DOSBox, or any NASM on the host)
- [DOSBox](https://www.dosbox.com/) 0.74 or newer

### Build

Run the command from the project folder (the folder that contains `mario.asm` and `src`):

```bash
nasm mario.asm -f bin -o MARIO.COM
```

(or just `build.bat`). `mario.asm` pulls every file of `src/` in with `%include`, so NASM still produces one single-segment `.COM` program.

> **DOS NASM note:** DOS only understands 8.3 file names, which is why the files are called `01_data.asm`, `02_art.asm` ... If NASM cannot open the include files, copy the `src` files next to `mario.asm` and remove `src/` from the `%include` lines.

### Run in DOSBox

```text
mount c C:\path\to\COAL_Project
c:
mario.com
```

For a smooth game set `cycles=max` in `dosbox.conf` (or press **Ctrl + F12** to speed DOSBox up).

## How it works (short)

- **Memory:** code, data and stack share one `.COM` segment (`ORG 100h`). The 64,000-byte frame buffer lives in the free segment `CS + 1000h`, 64 KB above the program. Two level maps are kept: `map_orig` (never changed) and `map_work` (changed by bricks and coins); `ResetMap` restores it with `rep movsb`.
- **Fixed point:** positions are 16.8 (two words, because x reaches 960); speeds are 8.8. Positions are moved with `ADD` + `ADC`.
- **Frame order (30 per second):** wait for the timer tick → read keys → update Mario → update enemies → resolve contacts → clock → check death / flag → camera → draw everything into the buffer → copy to the screen.
- **States:** TITLE, PLAYING, PAUSED, DYING, LIFE LOST, WIN, LEVEL COMPLETE, GAME OVER, EXIT, selected through a jump table indexed by `state`.
- **Parameters** are passed on the stack (`push` before `call`, `ret n` to clean up) and every procedure preserves the registers it changes.
- **Text** uses the BIOS 8x8 ROM font, found with `INT 10h AX=1130h`.

## Code Flow (Flowcharts)

The following two flowcharts summarize the overall program execution and the main gameplay frame. They are drawn with [Mermaid](https://mermaid.js.org/), which GitHub renders directly in the README.

### 1. Whole program overview

```mermaid
flowchart TD
    A(["DOS runs MARIO.COM"]) --> B["Initialize font and graphics data"]
    B --> C["Set frame buffer, video mode 13h and palette"]
    C --> D["Hook keyboard INT 09h and timer INT 08h"]
    D --> E["NewGame: initialize score, coins, lives and level"]
    E --> F["Set state to TITLE"]
    F --> G["Main loop: wait for next timer tick"]
    G --> H["Dispatch current state through the state table"]
    H --> I{"state = EXIT?"}
    I -- "no" --> G
    I -- "yes" --> J["Restore original interrupt handlers and timer"]
    J --> K["Return to DOS"]
```

### 2. One frame of gameplay

```mermaid
flowchart TD
    A(["st_playing"]) --> B{"Pause pressed?"}
    B -- "yes" --> B1["Change state to PAUSED"]
    B -- "no" --> C{"Escape pressed?"}
    C -- "yes" --> C1["Return to TITLE"]
    C -- "no" --> D["Read debug keys and update animation"]
    D --> E["Update Mario: input, jump, gravity and movement"]
    E --> F["Update enemies"]
    F --> G["Resolve Mario and enemy collisions"]
    G --> H["Collect coins, blocks and flag"]
    H --> I["Update clock and temporary effects"]
    I --> J["Check whether Mario fell into a pit"]
    J --> K{"Death flag set?"}
    K -- "yes" --> K1["Start death sequence"]
    K -- "no" --> L{"Flag reached?"}
    L -- "yes" --> L1["Start winning sequence"]
    L -- "no" --> M["Update camera"]
    M --> N["Render map, enemies, Mario and HUD"]
    N --> O["Copy frame buffer to video memory"]
```

## Deviations from the manual

- Interrupt vectors are read and written directly in the interrupt vector table (as in the course book) instead of `INT 21h` AH=35h/25h.
- Named constants are stored as `dw` variables (`EQU` was not taught in the course).
- Jump speed tuned to −6.0 pixels/frame (about 4.3 tiles) so that Mario can stand on the blocks.
- The 11th stomp of a chain gives +1 life (manual table).
- The source is split into files joined with `%include` (not taught in the course) for readability.

## Known limitations

- Sound is not implemented.
- Only one level; no high-score saving.
- Mario's death animation uses the jump pose only (no special sprite).
- The game needs DOSBox `cycles=max` (or a fast setting) to run at full speed.
- All collision tests use simple rectangles (no pixel-perfect checks).

## Testing

The 17-point live-demo checklist of the project manual was followed (title menu, movement and jump, scrolling, coins, mushroom, bricks, stomp chain, hurt, death, pit, clock, Koopa shell, 100 coins, flag pole, pause, game over, clean exit). The results with screenshots are in the report.

## License / academic note

This project was written for the EL-2003 COAL course. It is shared for learning and evaluation only.
