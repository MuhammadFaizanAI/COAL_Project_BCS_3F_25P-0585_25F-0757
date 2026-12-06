;  MARIO.ASM  -  Super Mario Engine  (EL2003 COAL Semester Project)
;  NASM, 16-bit real mode, .COM file, run in DOSBox
;  Build : nasm mario.asm -f bin -o MARIO.COM        (run it in this folder)
;  Only db / dw / dd data directives, no local (dot) labels, no EQU,
;  no instructions beyond the course book (chapters 1 to 10).
;
;  This is the MAIN file. The program is split into the files below and each
;  one is pulled in here with %include, in this order (order matters).
;
;      File                                 Modules        Owner
;      01_data.asm        1 (data)       both
;      02_art.asm        3, 4, 11 data  Student 1
;      03_main.asm        1, 2           Student 1
;      04_frame.asm        5, 4, 3        Student 1
;      05_input.asm        7, 8           Student 2
;      06_hero.asm        9              Student 2
;      07_coll.asm        10, 6          Student 2
;      08_block.asm        12, 13 score   Student 2
;      09_enemy.asm        11             Student 2
;      10_text.asm        13             Student 1
;      11_draw.asm        14             Student 1
;      12_flow.asm        15             Student 2

[org 0x0100]                    ; .COM program: code starts at offset 100h
        jmp  start              ; skip over the data to the program start (in 03_main.asm)

%include "src/01_data.asm"
%include "src/02_art.asm"
%include "src/03_main.asm"
%include "src/04_frame.asm"
%include "src/05_input.asm"
%include "src/06_hero.asm"
%include "src/07_coll.asm"
%include "src/08_block.asm"
%include "src/09_enemy.asm"
%include "src/10_text.asm"
%include "src/11_draw.asm"
%include "src/12_flow.asm"
