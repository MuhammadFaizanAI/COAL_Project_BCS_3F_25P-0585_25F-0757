;  MARIO.ASM  -  Super Mario Engine  (EL2003 COAL Semester Project)
;
;  This is the MAIN file. The program is split into the files below and each
;  one is pulled in here with %include, in this order (order matters).
;
;      File                                 
;      01_data.asm        1 (data)       
;      02_art.asm        3, 4, 11 data  
;      03_main.asm        1, 2            
;      04_frame.asm        5, 4, 3         
;      05_input.asm        7, 8            
;      06_hero.asm        9               
;      07_coll.asm        10, 6           
;      08_block.asm        12, 13 score    
;      09_enemy.asm        11              
;      10_text.asm        13              
;      11_draw.asm        14              
;      12_flow.asm        15              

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
