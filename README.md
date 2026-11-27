# Super Mario Engine - EL2003 COAL Semester Project

16-bit x86 assembly (NASM, .COM) platform game for DOSBox. Everything is written with
`db / dw / dd` data, no EQU, no local (dot) labels, only instructions taught in
Dr. Belal Hashmi's chapters 1-10.

## Team and modules
| Member | Roll no. | Modules |
|---|---|---|
| Student 1 | 25F-XXXX | 1, 2, 3, 4, 5, 6, 13, 14 (skeleton, video, map, sprites, frame buffer, camera, HUD/score drawing, screens) |
| Student 2 | 25F-XXXX | 7, 8, 9, 10, 11, 12, 15 (keyboard, timer, physics, collision, enemies, blocks/power-ups, win/lose/restart/exit) |

## Build and run
    nasm mario.asm -f bin -o mario.com
    dosbox: mount c <folder>, c:, mario.com      (set cycles=max in dosbox.conf)

## Controls
Left/Right arrows move, Left Shift run, Space jump (hold = higher), P pause, Esc back to title / exit,
Up/Down/Enter in menus. Debug keys (demo only): F1 time = 5 s, F2 coins = 99, F3 become Super Mario.

## Memory choices
Code, data, stack share the .COM segment. The 64,000 byte frame buffer lives in the free segment
`CS + 1000h` (64 KB above the program). Two level maps are kept: `map_orig` (never changed) and
`map_work` (changed by blocks/coins); ResetMap restores it with `rep movsb`.

## Game states (jump table indexed by `state`)
0 TITLE, 1 PLAYING, 2 PAUSED, 3 DYING, 4 LIFE LOST, 5 WIN SEQUENCE, 6 LEVEL COMPLETE, 7 GAME OVER, 8 EXIT.

## Deviations from the manual (with reasons)
- Interrupt vectors are read/written directly in the IVT (as in the course book) instead of INT 21h AH=35h/25h.
- Named constants are stored as `dw` variables (EQU was not taught).
- Text uses the BIOS ROM 8x8 font located with INT 10h AX=1130h.
- Timer is reprogrammed to about 30 Hz and restored on exit.
- 11th consecutive stomp gives +1 life (manual table).
