;  FILE 03_main.asm  -  start, main loop, init, video mode, palette, pixels, rectangles (Modules 1, 2)
;  Part of mario.asm; build.bat joins all files in numbered order.
;  Owner: Student 1

; MODULE 1 : PROGRAM SKELETON AND MAIN LOOP
start:
        call InitFont
        call InitGraphicsData
        mov  ax,cs
        add  ax,0x1000                  ; frame buffer = free segment 64 KB above our own
        mov  [bufseg],ax
        call SetVideoMode13
        call SetPalette
        call HookInterrupts
        call NewGame
        xor  ax,ax
        mov  [state],ax                 ; start on the TITLE screen
mainloop:
        mov  ax,[ticks]
ml_wait:cmp  ax,[ticks]                 ; wait until the timer tick changes
        je   ml_wait
        mov  bx,[state]
        shl  bx,1
        call word [bx+state_table]      ; run the handler of the current state
        cmp  word [state],1
        je   ml_next
        mov  word [secs],0              ; the game clock only runs while PLAYING
ml_next:jmp  mainloop

; ---------------------------------------------------------------------
; InitFont : ask the BIOS where the 8x8 ROM font is (INT 10h, AX=1130h)
; In: none   Out: font_seg, font_off   Regs: none changed
InitFont:
        push ax
        push bx
        push cx
        push dx
        push es
        push bp
        mov  ax,0x1130
        mov  bh,3                       ; 8x8 ROM font, characters 0..127
        int  0x10                       ; returns ES:BP
        mov  [font_seg],es
        mov  [font_off],bp
        pop  bp
        pop  es
        pop  dx
        pop  cx
        pop  bx
        pop  ax
        ret

; ---------------------------------------------------------------------
; InitGraphicsData : turn the letters of every sprite/tile into palette numbers
; In: none   Out: sprite data converted in place   Regs: none changed
InitGraphicsData:
        push ax
        push cx
        push dx
        push si
        push di
        push es
        push ds
        pop  es                         ; ES = DS for SCASB
        cld
        mov  si,gfx_start
        mov  dx,gfx_end - gfx_start     ; number of bytes to convert
igd_loop:
        mov  al,[si]
        mov  di,char_map
        mov  cx,17
        repne scasb                     ; look for the letter in char_map
        jne  igd_none
        mov  al,[di+16]                 ; colour_map is the 17 bytes after char_map
        jmp  igd_store
igd_none:
        xor  al,al                      ; unknown letter = transparent
igd_store:
        mov  [si],al
        inc  si
        dec  dx
        jnz  igd_loop
        pop  es
        pop  di
        pop  si
        pop  dx
        pop  cx
        pop  ax
        ret

; ---------------------------------------------------------------------
; st_exit : EXIT state - restore everything and return to DOS (only exit path)
st_exit:
        call UnhookInterrupts           ; keyboard + timer vectors and timer rate
        mov  ax,0x0003
        int  0x10                       ; back to text mode
        mov  ax,0x4c00
        int  0x21

; MODULE 2 : VIDEO MODE, PALETTE, PIXELS, RECTANGLES
; SetVideoMode13 : VGA mode 13h (320 x 200 x 256)   Regs: none changed
SetVideoMode13:
        push ax
        mov  ax,0x0013
        int  0x10
        pop  ax
        ret

; SetPalette : load the 16 custom colours (indexes 16..31) into the VGA DAC
SetPalette:
        push ax
        push cx
        push dx
        push si
        mov  si,pal_table
        mov  cx,16
spal_loop:
        mov  dx,0x3C8
        mov  al,[si]
        out  dx,al                      ; colour number
        inc  dx
        mov  al,[si+1]
        out  dx,al                      ; red
        mov  al,[si+2]
        out  dx,al                      ; green
        mov  al,[si+3]
        out  dx,al                      ; blue
        add  si,4
        loop spal_loop
        pop  si
        pop  dx
        pop  cx
        pop  ax
        ret

; PutPixel(x, y, colour) : one pixel into the frame buffer, clipped
; In: push x ; push y ; push colour      Out: none      Regs: none changed
PutPixel:
        push bp
        mov  bp,sp
        push ax
        push bx
        push cx
        push di
        push es
        mov  ax,[bp+8]                  ; x
        cmp  ax,320
        jae  pp_done                    ; unsigned compare also rejects negatives
        mov  bx,[bp+6]                  ; y
        cmp  bx,200
        jae  pp_done
        mov  es,[bufseg]
        mov  di,bx
        mov  cl,8
        shl  di,cl                      ; y * 256
        mov  cl,6
        shl  bx,cl                      ; y * 64
        add  di,bx                      ; y * 320
        add  di,ax                      ; + x
        mov  al,[bp+4]
        mov  [es:di],al
pp_done:pop  es
        pop  di
        pop  cx
        pop  bx
        pop  ax
        pop  bp
        ret  6

; FillRect(x, y, w, h, colour) : filled rectangle, clipped to the screen
; In: push x ; y ; w ; h ; colour        Out: none      Regs: none changed
FillRect:
        push bp
        mov  bp,sp
        push ax
        push bx
        push cx
        push dx
        push si
        push di
        push es
        mov  es,[bufseg]
        mov  ax,[bp+12]                 ; x
        mov  dx,ax
        add  dx,[bp+8]                  ; right edge (exclusive)
        cmp  ax,0
        jge  fr_xok
        xor  ax,ax                      ; clip left edge
fr_xok: cmp  dx,320
        jle  fr_rok
        mov  dx,320                     ; clip right edge
fr_rok: sub  dx,ax                      ; visible width
        jle  fr_done
        mov  si,dx                      ; si = width
        mov  bx,[bp+10]                 ; bx = current y
        mov  dx,[bp+6]                  ; dx = rows left
        cld
fr_row: cmp  dx,0
        jle  fr_done
        cmp  bx,0
        jl   fr_next
        cmp  bx,200
        jge  fr_done
        mov  di,bx
        mov  cl,8
        shl  di,cl                      ; y * 256
        push bx
        mov  cl,6
        shl  bx,cl                      ; y * 64
        add  di,bx
        pop  bx
        add  di,ax                      ; + x
        push ax
        mov  al,[bp+4]
        mov  cx,si
        rep  stosb                      ; one row
        pop  ax
fr_next:inc  bx
        dec  dx
        jmp  fr_row
fr_done:pop  es
        pop  di
        pop  si
        pop  dx
        pop  cx
        pop  bx
        pop  ax
        pop  bp
        ret  10

; DrawRectList(ptr) : draw records x,y,w,h,colour until w = 0
DrawRectList:
        push bp
        mov  bp,sp
        push ax
        push si
        mov  si,[bp+4]
drl_loop:
        cmp  word [si+4],0
        je   drl_done
        push word [si]
        push word [si+2]
        push word [si+4]
        push word [si+6]
        push word [si+8]
        call FillRect
        add  si,10
        jmp  drl_loop
drl_done:
        pop  si
        pop  ax
        pop  bp
        ret  2
