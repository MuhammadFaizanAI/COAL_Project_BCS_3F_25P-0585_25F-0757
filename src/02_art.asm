;  FILE 02_art.asm  -  sprite / tile art, level map, enemy table (Modules 3, 4, 11 (data))
;  Part of mario.asm; build.bat joins all files in numbered order.
;  Owner: Student 1

; Each sprite is 16 characters per row. InitGraphicsData converts the letters
; to palette numbers once at start-up ('.' = transparent colour 0).
gfx_start:
spr_small_stand:
        db "................","....RRRRRR......","...RRRRRRRRRR...","...NNNSSNS......"
        db "..NSNSSSNSSS....","..NSNNSSSNSSS...","..NNSSSSNNNN....","....SSSSSSS....."
        db "...RRBRRRR......","..RRRBRRBRRR....",".RRRRBBBBRRRR...",".SSRBYBBYBRSS..."
        db ".SSSBBBBBBSSS...",".SSBBBBBBBBSS...","...BBB..BBB.....","..NNNN..NNNN...."
spr_small_run:
        db "................","....RRRRRR......","...RRRRRRRRRR...","...NNNSSNS......"
        db "..NSNSSSNSSS....","..NSNNSSSNSSS...","..NNSSSSNNNN....","....SSSSSSS....."
        db "...RRBRRRR......","..RRRBRRBRRR....",".RRRRBBBBRRRR...",".SSRBYBBYBRSS..."
        db ".SSBBBBBBBBSS...","..BBBBBBBBBB....",".NNNBBB..BBN....",".NNN.....NNN...."
spr_small_jump:
        db "................","....RRRRRR......","...RRRRRRRRRR...","...NNNSSNS...SS."
        db "..NSNSSSNSSS.SS.","..NSNNSSSNSSS.S.","..NNSSSSNNNN..S.","....SSSSSSS.RR.."
        db "...RRBRRRRRRRR..","..RRRBRRBRRRRR..",".RRRRBBBBBRRRR..",".SSRBYBBYBBBSS.."
        db ".SS.BBBBBBBB.SS.","...BBBBBBBBBB...","..NNBBB..BBBNN..",".NNNN......NNNN."
spr_super_stand:
        db "................","................","....RRRRRR......","....RRRRRR......"
        db "...RRRRRRRRRR...","...RRRRRRRRRR...","...NNNSSNS......","...NNNSSNS......"
        db "..NSNSSSNSSS....","..NSNSSSNSSS....","..NSNNSSSNSSS...","..NSNNSSSNSSS..."
        db "..NNSSSSNNNN....","..NNSSSSNNNN....","....SSSSSSS.....","....SSSSSSS....."
        db "...RRBRRRR......","...RRBRRRR......","..RRRBRRBRRR....","..RRRBRRBRRR...."
        db ".RRRRBBBBRRRR...",".RRRRBBBBRRRR...",".SSRBYBBYBRSS...",".SSRBYBBYBRSS..."
        db ".SSSBBBBBBSSS...",".SSSBBBBBBSSS...",".SSBBBBBBBBSS...",".SSBBBBBBBBSS..."
        db "...BBB..BBB.....","...BBB..BBB.....","..NNNN..NNNN....","..NNNN..NNNN...."
spr_super_run:
        db "................","................","....RRRRRR......","....RRRRRR......"
        db "...RRRRRRRRRR...","...RRRRRRRRRR...","...NNNSSNS......","...NNNSSNS......"
        db "..NSNSSSNSSS....","..NSNSSSNSSS....","..NSNNSSSNSSS...","..NSNNSSSNSSS..."
        db "..NNSSSSNNNN....","..NNSSSSNNNN....","....SSSSSSS.....","....SSSSSSS....."
        db "...RRBRRRR......","...RRBRRRR......","..RRRBRRBRRR....","..RRRBRRBRRR...."
        db ".RRRRBBBBRRRR...",".RRRRBBBBRRRR...",".SSRBYBBYBRSS...",".SSRBYBBYBRSS..."
        db ".SSBBBBBBBBSS...",".SSBBBBBBBBSS...","..BBBBBBBBBB....","..BBBBBBBBBB...."
        db ".NNNBBB..BBN....",".NNNBBB..BBN....",".NNN.....NNN....",".NNN.....NNN...."
spr_super_jump:
        db "................","................","....RRRRRR......","....RRRRRR......"
        db "...RRRRRRRRRR...","...RRRRRRRRRR...","...NNNSSNS...SS.","...NNNSSNS...SS."
        db "..NSNSSSNSSS.SS.","..NSNSSSNSSS.SS.","..NSNNSSSNSSS.S.","..NSNNSSSNSSS.S."
        db "..NNSSSSNNNN..S.","..NNSSSSNNNN..S.","....SSSSSSS.RR..","....SSSSSSS.RR.."
        db "...RRBRRRRRRRR..","...RRBRRRRRRRR..","..RRRBRRBRRRRR..","..RRRBRRBRRRRR.."
        db ".RRRRBBBBBRRRR..",".RRRRBBBBBRRRR..",".SSRBYBBYBBBSS..",".SSRBYBBYBBBSS.."
        db ".SS.BBBBBBBB.SS.",".SS.BBBBBBBB.SS.","...BBBBBBBBBB...","...BBBBBBBBBB..."
        db "..NNBBB..BBBNN..","..NNBBB..BBBNN..",".NNNN......NNNN.",".NNNN......NNNN."
spr_goomba:
        db "................","......NNNN......","....NNNNNNNN....","...NNNNNNNNNN..."
        db "..NNNNNNNNNNNN..",".NNLLNNNNNNLLNN.",".NWWWNNNNNNWWWN.",".NWKWNNNNNNWKWN."
        db ".NNNNNNNNNNNNNN.","..NNNTTTTTTNNN..","...NTTTTTTTTN...","....TTTTTTTT...."
        db "....NTTTTTTN....","..KKKKK..KKKKK..",".KKKKKKK.KKKKKK.",".KKKKK....KKKKK."
spr_goomba_flat:
        db "................","................","................","................"
        db "................","................","................","................"
        db "................","................","....NNNNNNNN....","..NNNNNNNNNNNN.."
        db ".NNLWWNNNNWWLNN.",".NNNNNNNNNNNNNN.","..NNTTTTTTTTNN..","..KKKKKKKKKKKK.."
spr_koopa:
        db "................","....GGGG........","...GGGGGG.......","..YGWKGGG......."
        db "..YGGGGG........","...GGGGG.DDDD...","....GGG.DHHHHD..","....GGGDDHHHHDD."
        db "...GGGGDDHHHHDD.","...GGGGDDHHHHDD.","...GGGGDDDDDDDD.","....GGG.DDDDDD.."
        db "....GGGGGGGGGG..","....YYY..YYY....","...YYYY..YYYY...","...YYYY..YYYY..."
spr_shell:
        db "................","................","................","................"
        db "................","................","....DDDDDDDD....","...DDHHHHHHDD..."
        db "..DDHHDDDDHHDD..","..DHHDDHHDDHHD..",".DDHHDDHHDDHHDD.",".DDDDDDDDDDDDDD."
        db ".TTTTTTTTTTTTTT.","..TTTTTTTTTTTT..","...TTTTTTTTTT...","....TTTTTTTT...."
spr_mush:
        db "................","......RRRR......","....RRWWRRRR....","...RRWWWWRRRR..."
        db "..RRRWWWWRRRRRR.","..RWWRRRRRRWWRR.",".RRWWRRRRRRWWRRR",".RRRRRRRRRRRRRRR"
        db ".RRRRRRRRRRRRRR.","....SSSSSSSS....","...SSKSSSSKSS...","...SSKSSSSKSS..."
        db "...SSSSSSSSSS...","....SSSSSSSS....",".....SSSSSS.....","................"
spr_coin:
        db "................","................",".....YYYYYY.....","....YYYYYYYY...."
        db "....YYWWYYYY....","....YYWWYYYY....","....YYWYYYYY....","....YYWYYYYY...."
        db "....YYWYYYYY....","....YYWYYYYY....","....YYYYYYYY....","....YYYYYYYY...."
        db ".....YYYYYY.....","................","................","................"
spr_heart_full:
        db "................","................","................","...RRRR..RRRR..."
        db "..RRRRRRRRRRRR..","..RRWRRRRRRRRR..","..RRRRRRRRRRRR..","..RRRRRRRRRRRR.."
        db "...RRRRRRRRRR...","....RRRRRRRR....",".....RRRRRR.....","......RRRR......"
        db ".......RR.......","................","................","................"
spr_heart_empty:
        db "................","................","................","...EEEE..EEEE..."
        db "..EEEEEEEEEEEE..","..EEEEEEEEEEEE..","..EEEEEEEEEEEE..","..EEEEEEEEEEEE.."
        db "...EEEEEEEEEE...","....EEEEEEEE....",".....EEEEEE.....","......EEEE......"
        db ".......EE.......","................","................","................"
art_ground:
        db "HHHHHHHHHHHHHHHH","DDDDDDDDDDDDDDDD","NNNNNNLNNNNNNNLN","NLNNNNNNNLNNNNNN"
        db "NNNNLNNNNNNNLNNN","NNNNNNNLNNNNNNNL","NNLNNNNNNNLNNNNN","NNNNNLNNNNNNNLNN"
        db "LNNNNNNNLNNNNNNN","NNNLNNNNNNNLNNNN","NNNNNNLNNNNNNNLN","NLNNNNNNNLNNNNNN"
        db "NNNNLNNNNNNNLNNN","NNNNNNNLNNNNNNNL","NNLNNNNNNNLNNNNN","NNNNNLNNNNNNNLNN"
art_brick:
        db "OOOOOOOLOOOOOOOL","OOOOOOOLOOOOOOOL","OOOOOOOLOOOOOOOL","LLLLLLLLLLLLLLLL"
        db "OOOLOOOOOOOLOOOO","OOOLOOOOOOOLOOOO","OOOLOOOOOOOLOOOO","LLLLLLLLLLLLLLLL"
        db "OOOOOOOLOOOOOOOL","OOOOOOOLOOOOOOOL","OOOOOOOLOOOOOOOL","LLLLLLLLLLLLLLLL"
        db "OOOLOOOOOOOLOOOO","OOOLOOOOOOOLOOOO","OOOLOOOOOOOLOOOO","LLLLLLLLLLLLLLLL"
art_qblock:
        db "LLLLLLLLLLLLLLLL","LYYYYYYYYYYYYYYL","LYYYYYYYYYYYYYYL","LYYYYYLLLLYYYYYL"
        db "LYYYYLLLLLLYYYYL","LYYYLLYYYYLLYYYL","LYYYLLYYYYLLYYYL","LYYYYYYYYYLLYYYL"
        db "LYYYYYYYLLLYYYYL","LYYYYYYLLLYYYYYL","LYYYYYYLLYYYYYYL","LYYYYYYYYYYYYYYL"
        db "LYYYYYYLLYYYYYYL","LYYYYYYYYYYYYYYL","LYYYYYYYYYYYYYYL","LLLLLLLLLLLLLLLL"
art_empty:
        db "LLLLLLLLLLLLLLLL","LEEEEEEEEEEEEEEL","LELEEEEEEEEEELEL","LEEEEEEEEEEEEEEL"
        db "LEEEEEEEEEEEEEEL","LEEEEEEEEEEEEEEL","LEEEEEEEEEEEEEEL","LEEEEEEEEEEEEEEL"
        db "LEEEEEEEEEEEEEEL","LEEEEEEEEEEEEEEL","LEEEEEEEEEEEEEEL","LEEEEEEEEEEEEEEL"
        db "LEEEEEEEEEEEEEEL","LELEEEEEEEEEELEL","LEEEEEEEEEEEEEEL","LLLLLLLLLLLLLLLL"
art_pipe_tl:
        db "LLLLLLLLLLLLLLLL","LPPHHHPPPPPPPPPP","LPPHHHPPPPPPPPPP","LPPHHHPPPPPPPPPP"
        db "LPPHHHPPPPPPPPPP","LPPHHHPPPPPPPPPP","LPPHHHPPPPPPPPPP","LPPHHHPPPPPPPPPP"
        db "LPPHHHPPPPPPPPPP","LPPHHHPPPPPPPPPP","LPPHHHPPPPPPPPPP","LPPHHHPPPPPPPPPP"
        db "LPPHHHPPPPPPPPPP","LPPHHHPPPPPPPPPP","LPPHHHPPPPPPPPPP","LPPHHHPPPPPPPPPP"
art_pipe_tr:
        db "LLLLLLLLLLLLLLLL","PPPPPPPPPPDDDDDL","PPPPPPPPPPDDDDDL","PPPPPPPPPPDDDDDL"
        db "PPPPPPPPPPDDDDDL","PPPPPPPPPPDDDDDL","PPPPPPPPPPDDDDDL","PPPPPPPPPPDDDDDL"
        db "PPPPPPPPPPDDDDDL","PPPPPPPPPPDDDDDL","PPPPPPPPPPDDDDDL","PPPPPPPPPPDDDDDL"
        db "PPPPPPPPPPDDDDDL","PPPPPPPPPPDDDDDL","PPPPPPPPPPDDDDDL","PPPPPPPPPPDDDDDL"
art_pipe_bl:
        db "ULPPHHHPPPPPPPPP","ULPPHHHPPPPPPPPP","ULPPHHHPPPPPPPPP","ULPPHHHPPPPPPPPP"
        db "ULPPHHHPPPPPPPPP","ULPPHHHPPPPPPPPP","ULPPHHHPPPPPPPPP","ULPPHHHPPPPPPPPP"
        db "ULPPHHHPPPPPPPPP","ULPPHHHPPPPPPPPP","ULPPHHHPPPPPPPPP","ULPPHHHPPPPPPPPP"
        db "ULPPHHHPPPPPPPPP","ULPPHHHPPPPPPPPP","ULPPHHHPPPPPPPPP","ULPPHHHPPPPPPPPP"
art_pipe_br:
        db "PPPPPPPPPDDDDDLU","PPPPPPPPPDDDDDLU","PPPPPPPPPDDDDDLU","PPPPPPPPPDDDDDLU"
        db "PPPPPPPPPDDDDDLU","PPPPPPPPPDDDDDLU","PPPPPPPPPDDDDDLU","PPPPPPPPPDDDDDLU"
        db "PPPPPPPPPDDDDDLU","PPPPPPPPPDDDDDLU","PPPPPPPPPDDDDDLU","PPPPPPPPPDDDDDLU"
        db "PPPPPPPPPDDDDDLU","PPPPPPPPPDDDDDLU","PPPPPPPPPDDDDDLU","PPPPPPPPPDDDDDLU"
art_stair:
        db "WWWWWWWWWWWWWWWL","WEEEEEEEEEEEEEEL","WEEEEEEEEEEEEEEL","WEEEEEEEEEEEEEEL"
        db "WEEEEEEEEEEEEEEL","WEEEEEEEEEEEEEEL","WEEEEEEEEEEEEEEL","WEEEEEEEEEEEEEEL"
        db "WEEEEEEEEEEEEEEL","WEEEEEEEEEEEEEEL","WEEEEEEEEEEEEEEL","WEEEEEEEEEEEEEEL"
        db "WEEEEEEEEEEEEEEL","WEEEEEEEEEEEEEEL","WEEEEEEEEEEEEEEL","LLLLLLLLLLLLLLLL"
art_pole:
        db "UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU"
        db "UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU"
        db "UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU"
        db "UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU"
art_pole_top:
        db "UUUUUUUYYUUUUUUU","UUUUUUYYYYUUUUUU","UUUUUUUYYUUUUUUU","UUUUUUWHHUUUUUUU"
        db "UUUUUWWHHUUUUUUU","UUUUWWWHHUUUUUUU","UUUWWWWHHUUUUUUU","UUWWWWWHHUUUUUUU"
        db "UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU"
        db "UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU","UUUUUUUHHUUUUUUU"
gfx_end:

; ===== LEVEL MAP 60 x 12 (tile codes, see tile table) : row 0 = HUD strip =====
map_orig:
        db 13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13,13        ; row 0
        db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0        ; row 1
        db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,14,0,0,0        ; row 2
        db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,12,0,0,0        ; row 3
        db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,12,0,0,0        ; row 4
        db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,11,11,11,0,0,0,0,0,0,0,11,11,11,11,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,11,11,0,0,0,0,0,0,12,0,0,0        ; row 5
        db 0,0,0,0,0,0,0,0,3,2,4,2,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,2,2,0,0,0,0,0,0,3,0,2,2,2,4,0,0,0,0,0,0,10,0,0,12,0,0,0        ; row 6
        db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,11,11,11,0,0,0,0,0,0,0,0,6,7,0,0,0,0,0,0,11,11,11,0,0,0,0,0,0,0,0,0,0,0,0,0,10,10,0,0,12,0,0,0        ; row 7
        db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,6,7,0,0,0,0,8,9,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,10,10,10,0,0,12,0,0,0        ; row 8
        db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,8,9,0,0,0,0,8,9,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,10,10,10,10,0,0,10,0,0,0        ; row 9
        db 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1        ; row 10
        db 1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1        ; row 11
map_work:                               ; working copy (changes during play)
        db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
        db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
        db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

; ===== ENEMY TABLE: 10 records x 16 bytes =====
; record: state, active, x_lo, x_hi, y_feet, vx, timer, spare   (all words)
; state 0 empty, 1 Goomba, 2 flat Goomba, 3 Koopa, 4 shell still, 5 shell sliding, 6 mushroom
enemy_init:
        dw 1,0,0xE000,0,160,0xFF80,0,0   ; Goomba 1
        dw 3,0,0x9000,1,160,0xFF40,0,0   ; Koopa 1
        dw 1,0,0xB000,1,160,0xFF80,0,0   ; Goomba 2
        dw 1,0,0x9000,2,160,0xFF80,0,0   ; Goomba 3
        dw 1,0,0xA000,2,160,0xFF80,0,0   ; Goomba 4
        dw 3,0,0xF000,2,160,0xFF40,0,0   ; Koopa 2
        dw 0,0,0,0,0,0,0,0                 ; free slot (mushrooms)
        dw 0,0,0,0,0,0,0,0                 ; free slot (mushrooms)
        dw 0,0,0,0,0,0,0,0                 ; free slot (mushrooms)
        dw 0,0,0,0,0,0,0,0                 ; free slot (mushrooms)
enemies:
        dw 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
        dw 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
enemies_end:
