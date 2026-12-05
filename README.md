# Super Mario Engine — EL-2003 COAL Semester Project

A single-level, side-scrolling platform game written **entirely in 16-bit x86 assembly language** (NASM, `.COM` format) and run inside **DOSBox**.
Everything — graphics, keyboard, timer, physics, collisions, enemies, score and menus — is written by hand, without any library.

| | |
|---|---|
| **Course** | EL-2003 Computer Organization and Assembly Language |
| **Section** | BCS-3F (3rd semester) |
| **Lab instructor** | Sir Shehzad Tanveer |
| **Repository** | https://github.com/MuhammadFaizanAI/MarioUsingAssembly |
| **Language / tools** | NASM (16-bit, `-f bin`), DOSBox 0.74, VGA mode 13h (320 × 200, 256 colours) |

**Contents:** [Team](#team) · [Features](#features) · [Controls](#controls) · [Game rules](#game-rules) · [Repository layout](#repository-layout) · [Build and run](#build-and-run) · [How it works](#how-it-works-short) · [Code flow (flowcharts)](#code-flow-flowcharts) · [Deviations](#deviations-from-the-manual) · [Limitations](#known-limitations)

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

```
MarioUsingAssembly/
├── mario.asm          main file: [org 0x0100], jmp start, and one %include per source file
├── build.bat          builds MARIO.COM
├── MARIO.COM          the built game
├── README.md
├── screenshots/       figures used in the README and the report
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
```
nasm mario.asm -f bin -o MARIO.COM
```
(or just `build.bat`).  `mario.asm` pulls every file of `src/` in with `%include`, so NASM still produces one single-segment `.COM` program.

> **DOS NASM note:** DOS only understands 8.3 file names, which is why the files are called `01_data.asm`, `02_art.asm` ... If NASM cannot open the include files, copy the `src` files next to `mario.asm` and remove `src/` from the `%include` lines.

### Run in DOSBox
```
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

All diagrams below are drawn with [Mermaid](https://mermaid.js.org/), which GitHub renders directly in the README.
They follow the real procedure names in `mario.asm` and the files in `src/`.

### 1. Whole program overview

```mermaid
flowchart TD
    A(["DOS runs MARIO.COM"]) --> B["start: InitFont and InitGraphicsData"]
    B --> C["Frame buffer segment = CS + 1000h"]
    C --> D["SetVideoMode13 and SetPalette"]
    D --> E["HookInterrupts: keyboard INT 09h, timer INT 08h at 30 Hz"]
    E --> F["NewGame: score 0, coins 0, lives 3, ResetLevel"]
    F --> G["state = TITLE"]
    G --> H(["mainloop"])
    H --> I{"state = EXIT?"}
    I -- "no" --> H
    I -- "yes" --> J["UnhookInterrupts: restore vectors and 18.2 Hz timer"]
    J --> K["Back to text mode, INT 21h AH=4Ch"]
    K --> L(["Back at the DOS prompt"])
```

### 2. Main loop and state dispatch

```mermaid
flowchart TD
    A(["mainloop"]) --> B["Read ticks"]
    B --> C{"Tick changed?"}
    C -- "no" --> C
    C -- "yes" --> D["bx = state x 2"]
    D --> E["call word at state_table + bx"]
    E --> F{"state = PLAYING?"}
    F -- "no" --> G["secs = 0: clock only runs while playing"]
    F -- "yes" --> A
    G --> A
```

### 3. Game state machine

```mermaid
stateDiagram-v2
    [*] --> TITLE
    TITLE --> PLAYING: Enter on START GAME (NewGame)
    TITLE --> EXIT: Enter on EXIT or Esc
    PLAYING --> PAUSED: P
    PAUSED --> PLAYING: P
    PLAYING --> TITLE: Esc
    PAUSED --> TITLE: Esc
    PLAYING --> DYING: enemy, pit or time 0
    PLAYING --> WIN: flag pole touched
    DYING --> LIFE_LOST: lives left
    DYING --> GAME_OVER: no lives left
    LIFE_LOST --> PLAYING: after 2 seconds (ResetLevel)
    WIN --> LEVEL_COMPLETE: slide and walk finished
    LEVEL_COMPLETE --> TITLE: Enter
    GAME_OVER --> TITLE: Enter
    EXIT --> [*]
```

### 4. One frame of the PLAYING state (st_playing)

```mermaid
flowchart TD
    A(["st_playing"]) --> B{"P pressed?"}
    B -- "yes" --> B1["SetState PAUSED"]
    B -- "no" --> C{"Esc pressed?"}
    C -- "yes" --> C1["SetState TITLE"]
    C -- "no" --> D["DebugKeys, anim + 1"]
    D --> E["UpdateHero: input, jump, gravity, move, collide"]
    E --> F["UpdateEnemies and EnemyInteract"]
    F --> G["ResolveHeroEntities: stomp, kick, hurt, mushroom"]
    G --> H["CollectTiles: coins and flag"]
    H --> I["CountClock: seconds, invulnerability, coin pop"]
    I --> J["CheckPit"]
    J --> K{"die_flag set?"}
    K -- "yes" --> K1["StartDeath"]
    K -- "no" --> L{"flag_hit set?"}
    L -- "yes" --> L1["StartWin"]
    L -- "no" --> M["UpdateCamera"]
    M --> N["RenderGame: draw all and Present"]
```

### 5. Mario update (UpdateHero)

```mermaid
flowchart TD
    A(["UpdateHero"]) --> B["Save previous feet y, stomped = 0"]
    B --> C["HeroInputX: Shift sets walk or run limit"]
    C --> D{"Right and Left keys"}
    D -- "only Right" --> D1["face right: accelerate, brake if moving left"]
    D -- "only Left" --> D2["face left: accelerate, brake if moving right"]
    D -- "none or both" --> D3["apply friction toward 0"]
    D1 --> E["Clamp speed to the limit"]
    D2 --> E
    D3 --> E
    E --> F["HeroJumpGravity"]
    F --> G{"Space newly pressed and on ground?"}
    G -- "yes" --> G1["vy = jump speed, on_ground = 0"]
    G -- "no" --> H
    G1 --> H{"Space released while rising fast?"}
    H -- "yes" --> H1["vy = cut-off speed"]
    H -- "no" --> I["vy = vy + gravity, limited to max fall"]
    H1 --> I
    I --> J["HeroMoveX"]
    J --> K["HeroMoveY"]
    K --> L["HeroGroundCheck"]
    L --> M(["Return"])
```

### 6. Movement and collision (HeroMoveX, HeroMoveY, HeroGroundCheck)

```mermaid
flowchart TD
    A(["HeroMoveX"]) --> B["x = x + vx using ADD and ADC"]
    B --> C{"x > 944?"}
    C -- "yes" --> C1["x = 944, vx = 0"]
    C -- "no" --> D["HeroBox then BoxHitsSolid"]
    C1 --> D
    D --> E{"Hits a solid tile?"}
    E -- "no" --> Y
    E -- "yes, moving right" --> E1["Snap right edge to the wall, vx = 0"]
    E -- "yes, moving left" --> E2["Snap left edge to the wall, vx = 0"]
    E1 --> Y
    E2 --> Y
    Y(["HeroMoveY"]) --> Y1["y = y + vy using ADD and ADC"]
    Y1 --> Y2["HeroBox then BoxHitsSolid"]
    Y2 --> Y3{"Hits a solid tile?"}
    Y3 -- "no" --> Z
    Y3 -- "yes, falling" --> Y4["Snap feet to the top of the tile, vy = 0"]
    Y3 -- "yes, rising" --> Y5["HitBlock on the tile above the head centre"]
    Y5 --> Y6["Snap head below the tile, vy = 0"]
    Y4 --> Z
    Y6 --> Z
    Z(["HeroGroundCheck"]) --> Z1["Move the box 1 pixel down and test"]
    Z1 --> Z2["on_ground = result"]
    Z2 --> Z3{"On ground?"}
    Z3 -- "yes" --> Z4["Stomp chain = 0"]
    Z3 -- "no" --> Z5(["Done"])
    Z4 --> Z5
```

### 7. Head hit on a block (HitBlock)

```mermaid
flowchart TD
    A(["HitBlock: column and row"]) --> B["code = map_work at row x 60 + column"]
    B --> C{"Tile code"}
    C -- "2 brick" --> D{"Mario is Super?"}
    D -- "yes" --> D1["Tile = sky, score + 50"]
    D -- "no" --> D2["Only a bump, nothing changes"]
    C -- "3 question: coin" --> E["Tile = empty block, score + 200, COINS + 1"]
    E --> E1["Start the coin pop animation"]
    C -- "4 question: mushroom" --> F["Tile = empty block"]
    F --> F1["SpawnMushroom in a free enemy record"]
    C -- "other" --> G["Nothing"]
```

### 8. Enemy update (UpdateOneEnemy)

```mermaid
flowchart TD
    A(["UpdateOneEnemy: pointer to record"]) --> B{"Active?"}
    B -- "no" --> B1{"Screen x < 336?"}
    B1 -- "no" --> Z(["Wait, do nothing"])
    B1 -- "yes" --> B2["active = 1"]
    B -- "yes" --> C
    B2 --> C{"Left of camera by 32 or fell below y = 208?"}
    C -- "yes" --> C1["state = 0: remove"]
    C -- "no" --> D["Count down the timer (flat or kick grace)"]
    D --> D1{"Flat Goomba and timer 0?"}
    D1 -- "yes" --> C1
    D1 -- "no" --> E{"State"}
    E -- "flat Goomba" --> Z2(["No movement"])
    E -- "still shell" --> G
    E -- "walking, sliding or mushroom" --> F["x = x + vx"]
    F --> F1["EntityTurnCheck: wall ahead, or Koopa edge"]
    F1 --> F2{"Must turn?"}
    F2 -- "yes" --> F3["vx = -vx and undo the step"]
    F2 -- "no" --> G
    F3 --> G["EntityGravity: no floor under the centre"]
    G --> G1["y = y + 2 while falling"]
```

### 9. Mario against an enemy (HeroVsEntity and EntityReact)

```mermaid
flowchart TD
    A(["HeroVsEntity"]) --> B{"Flat Goomba, or shell in grace time?"}
    B -- "yes" --> Z(["Ignore"])
    B -- "no" --> C["RectOverlap: hero box and enemy 16 x 16"]
    C --> D{"Overlap?"}
    D -- "no" --> Z
    D -- "yes" --> E{"Mushroom?"}
    E -- "yes" --> E1["Score + 1000, Mario becomes Super"]
    E -- "no" --> F{"vy greater than 0 and previous feet above upper half?"}
    F -- "yes" --> G["StompEntity"]
    G --> G1["Goomba: flat for 30 frames, Koopa or sliding shell: still shell"]
    G1 --> G2["Chain score 100, 200, 400 ... then 1-UP, bounce up, stomped = 1"]
    F -- "no" --> H{"Already stomped this frame?"}
    H -- "yes" --> Z
    H -- "no" --> I{"Still shell?"}
    I -- "yes" --> I1["KickShell: slides away, score + 400, 8 frames grace"]
    I -- "no" --> J["Hurt"]
    J --> K{"Invulnerable?"}
    K -- "yes" --> Z
    K -- "no" --> L{"Mario is Super?"}
    L -- "yes" --> L1["Becomes Small, blinks 60 frames"]
    L -- "no" --> L2["die_flag = 1"]
```

### 10. Enemy against enemy (EnemyPair)

```mermaid
flowchart TD
    A(["EnemyPair: record a and b"]) --> B{"Both active and neither flat or mushroom?"}
    B -- "no" --> Z(["Ignore"])
    B -- "yes" --> C["RectOverlap"]
    C --> D{"Overlap?"}
    D -- "no" --> Z
    D -- "yes" --> E{"One is a sliding shell?"}
    E -- "both sliding" --> Z
    E -- "one sliding" --> F["Remove the other enemy, score + 500"]
    E -- "none" --> G["ReverseEnemy on both: walkers turn around"]
```

### 11. Drawing one frame (RenderGame)

```mermaid
flowchart LR
    A["ClearFrame: sky, black HUD strip and bottom"] --> B["DrawMap: 21 tile columns, pixel scroll"]
    B --> C["DrawEntities: enemies, shells, mushroom, coin pop"]
    C --> D["DrawHero: pose, mirror, blink"]
    D --> E["DrawHUD: text, numbers, hearts"]
    E --> F["Present: rep movsw to A000h"]
```

### 12. Sprite drawing (DrawSprite)

```mermaid
flowchart TD
    A(["DrawSprite: x, y, address, flags, height"]) --> B["row = 0"]
    B --> C{"row < height?"}
    C -- "no" --> Z(["Done"])
    C -- "yes" --> D{"Screen y inside 0 to 199?"}
    D -- "no" --> N["Next row"]
    D -- "yes" --> E["di = y x 320, column = 0"]
    E --> F{"column < 16?"}
    F -- "no" --> N
    F -- "yes" --> G{"Screen x inside 0 to 319?"}
    G -- "no" --> M["Next column"]
    G -- "yes" --> H["Source column = column, or 15 - column if mirrored"]
    H --> I{"Pixel = 0 transparent?"}
    I -- "yes" --> M
    I -- "no" --> J["Write the pixel to the frame buffer"]
    J --> M
    M --> F
    N --> C
```

### 13. Scrolling and camera (UpdateCamera and DrawMap)

```mermaid
flowchart TD
    subgraph CAM["UpdateCamera (once per frame)"]
        A(["Start"]) --> B["screen x = Mario x - camera"]
        B --> C{"screen x > 160?"}
        C -- "yes" --> D["new camera = Mario x - 160, limited to 640"]
        D --> E{"Greater than old camera?"}
        E -- "yes" --> E1["camera = new camera: never scrolls back"]
        E -- "no" --> F
        C -- "no" --> F
        E1 --> F{"Mario x < camera?"}
        F -- "yes" --> G["Mario x = camera, vx = 0: invisible left wall"]
        F -- "no" --> H(["Done"])
        G --> H
    end
    subgraph MAP["DrawMap (while drawing)"]
        I["First column = camera / 16"] --> J["First column drawn at x = -(camera mod 16)"]
        J --> K["Draw 21 columns, rows 1 to 11"]
    end
    CAM -- "camera value is used by" --> MAP
```

### 14. Keyboard interrupt (kbisr, INT 09h)

```mermaid
flowchart TD
    A(["Key event: INT 09h"]) --> B["al = port 60h scan code"]
    B --> C{"E0 or E1 prefix?"}
    C -- "yes" --> Z
    C -- "no" --> D["bx = code without the release bit"]
    D --> E{"Bit 7 set (release)?"}
    E -- "yes" --> E1["keys at bx = 0"]
    E -- "no" --> F{"keys at bx already 1?"}
    F -- "no" --> F1["hit at bx = 1: newly pressed"]
    F -- "yes" --> G
    F1 --> G["keys at bx = 1"]
    E1 --> Z
    G --> Z["Send EOI: 20h to port 20h"]
    Z --> Y(["iret"])
```

### 15. Timer interrupt (timerisr, INT 08h)

```mermaid
flowchart TD
    A(["Timer tick, about 30 per second"]) --> B["ticks + 1"]
    B --> C["subsec + 1"]
    C --> D{"subsec = 30?"}
    D -- "yes" --> D1["subsec = 0, secs + 1"]
    D -- "no" --> E
    D1 --> E["jmp far to the old INT 08h handler"]
    E --> F(["Old handler sends EOI and does iret"])
```

### 16. Hooking and unhooking the interrupts

```mermaid
flowchart LR
    subgraph Start["HookInterrupts at start"]
        A1["Save old INT 09h and INT 08h vectors"] --> A2["cli"]
        A2 --> A3["Write kbisr and timerisr into the vector table"]
        A3 --> A4["Program PIT: divisor 39772 = 30 Hz"]
        A4 --> A5["sti"]
    end
    subgraph End["UnhookInterrupts at exit"]
        B1["cli"] --> B2["Restore both old vectors"]
        B2 --> B3["PIT divisor 0 = 18.2 Hz"]
        B3 --> B4["sti"]
    end
    Start --> Play(["Game runs"]) --> End
```

### 17. Death sequence

```mermaid
flowchart TD
    A(["StartDeath"]) --> B["SetState DYING, phase_timer = 45"]
    B --> C{"Death by pit?"}
    C -- "yes" --> C1["vy = 0: just falls"]
    C -- "no" --> C2["vy = death hop"]
    C1 --> D
    C2 --> D["st_dying each frame: y + vy, vy + 2 x gravity, RenderGame"]
    D --> E{"phase_timer = 0?"}
    E -- "no" --> D
    E -- "yes" --> F["lives - 1"]
    F --> G{"lives = 0?"}
    G -- "yes" --> G1["GAME OVER screen, Enter returns to TITLE"]
    G -- "no" --> H["LIFE LOST screen for 60 frames"]
    H --> I["ResetLevel"]
    I --> J(["PLAYING again"])
```

### 18. Winning sequence

```mermaid
flowchart TD
    A(["StartWin"]) --> B["Points from flag_pts by the row of Mario's feet"]
    B --> C["Mario x = 896 (pole), state = WIN"]
    C --> D["st_win: slide down, y + 2 per frame"]
    D --> E{"Feet at 144?"}
    E -- "no" --> D
    E -- "yes" --> F["Walk right, x + 1 for 30 frames"]
    F --> G["Mario hidden, state = LEVEL COMPLETE"]
    G --> H["Add time left x 50 to the score once"]
    H --> I["Enter returns to TITLE"]
```

### 19. Printing a number (DrawNumber)

```mermaid
flowchart TD
    A(["DrawNumber: x, y, low, high, digits, colour"]) --> B["cx = digits"]
    B --> C["Divide the high word by 10"]
    C --> D["Divide remainder and low word by 10"]
    D --> E["Push the remainder (one digit) on the stack"]
    E --> F{"More digits?"}
    F -- "yes" --> C
    F -- "no" --> G["Pop a digit, add 48, DrawChar"]
    G --> H["x + 8"]
    H --> I{"More digits?"}
    I -- "yes" --> G
    I -- "no" --> J(["Done"])
```

### 20. Procedure call convention (stack parameters)

```mermaid
flowchart LR
    A["Caller: push each parameter"] --> B["call Procedure"]
    B --> C["push bp, mov bp,sp"]
    C --> D["Save used registers with push"]
    D --> E["Read parameters at bp+4, bp+6 ..."]
    E --> F["Do the work, result in AX"]
    F --> G["Restore registers with pop, pop bp"]
    G --> H["ret n: remove the parameters"]
```

### 21. File structure and who calls whom

`mario.asm` has `[org 0x0100]`, `jmp start` and one `%include` per file. Arrows show which file calls procedures of another file.

```mermaid
flowchart TD
    F3["03_main: start, main loop, video, FillRect"]
    F11["11_draw: state handlers, menus, screens, RenderGame"]
    F5["05_input: keyboard ISR, timer ISR, SetState, TestHit"]
    F6["06_hero: movement and physics"]
    F7["07_coll: hitbox, collision, camera"]
    F8["08_block: HitBlock, mushroom, AddScore"]
    F9["09_enemy: Goomba, Koopa, shell"]
    F10["10_text: font, numbers, HUD"]
    F4["04_frame: frame buffer, sprites, tile map"]
    F12["12_flow: death, win, restart"]
    F1["01_data and 02_art: variables, sprites, map"]
    F3 --> F11
    F3 --> F5
    F11 --> F5
    F11 --> F6
    F11 --> F9
    F11 --> F7
    F11 --> F10
    F11 --> F4
    F11 --> F12
    F6 --> F7
    F6 --> F8
    F7 --> F8
    F9 --> F7
    F9 --> F8
    F10 --> F3
    F10 --> F4
    F12 --> F11
    F12 --> F4
    F4 --> F1
    F6 --> F1
```

### 22. Memory layout

```mermaid
flowchart TB
    subgraph SEG["Program segment (.COM, 64 KB)"]
        S1["0100h: jmp start"]
        S2["Data: constants, variables, key tables"]
        S3["Sprite and tile art, level map, enemy table"]
        S4["Code: all procedures"]
        S5["Stack at the top (FFFEh) grows down"]
    end
    subgraph BUF["Frame buffer segment CS + 1000h"]
        B1["64000 bytes, 320 x 200"]
    end
    subgraph VRAM["Video memory A000h"]
        V1["Mode 13h screen, 64000 bytes"]
    end
    SEG -- "draws into" --> BUF
    BUF -- "Present: rep movsw" --> VRAM
```

## Deviations from the manual
- Interrupt vectors are read and written directly in the interrupt vector table (as in the course book) instead of `INT 21h` AH=35h/25h.
- Named constants are stored as `dw` variables (EQU was not taught in the course).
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
