;  FILE 04_frame.asm  -  frame buffer, sprites, tile map (Modules 5, 4, 3)
;  Part of mario.asm; build.bat joins all files in numbered order.
;  Owner: Student 1

; MODULE 5 : FRAME BUFFER
; ClearFrame : fill the frame buffer with sky, black HUD strip and black bottom
ClearFrame:
        push ax
        push cx
        push di
        push es
        mov  es,[bufseg]
        cld
        xor  di,di
        mov  ax,0x1010                  ; colour 16 twice = sky
        mov  cx,32000
        rep  stosw
        xor  di,di
        xor  ax,ax
        mov  cx,2560                    ; top 16 rows = HUD strip
        rep  stosw
        mov  di,61440                   ; row 192
        mov  cx,1280                    ; bottom 8 rows stay black
        rep  stosw
        pop  es
        pop  di
        pop  cx
        pop  ax
        ret

; Present : copy the frame buffer to video memory with one block move
Present:
        push ax
        push cx
        push si
        push di
        push ds
        push es
        mov  ax,[bufseg]
        mov  ds,ax
        mov  ax,0xA000
        mov  es,ax
        xor  si,si
        xor  di,di
        mov  cx,32000
        cld
        rep  movsw
        pop  es
        pop  ds
        pop  di
        pop  si
        pop  cx
        pop  ax
        ret

; MODULE 4 : SPRITES
; DrawSprite(x, y, addr, flags, h) : 16 pixels wide, h rows, colour 0 transparent,
; clipped on all four sides. flags bit 0 = mirror left/right.
; In: push x ; y ; addr ; flags ; h      Out: none      Regs: none changed
DrawSprite:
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
        mov  si,[bp+8]                  ; si = start of current sprite row
        mov  dx,[bp+10]                 ; dx = screen y of current row
        mov  bx,[bp+4]                  ; bx = rows left
dsp_row:cmp  bx,0
        jg   dsp_go
        jmp  dsp_done
dsp_go:         cmp  dx,0
        jl   dsp_next
        cmp  dx,200
        jge  dsp_next
        mov  di,dx
        mov  cl,8
        shl  di,cl
        mov  ax,dx
        mov  cl,6
        shl  ax,cl
        add  di,ax                      ; di = y * 320
        push bx
        push dx
        xor  cx,cx                      ; cx = column 0..15
dsp_pix:mov  bx,[bp+12]
        add  bx,cx                      ; bx = screen x
        cmp  bx,0
        jl   dsp_skip
        cmp  bx,320
        jge  dsp_skip
        mov  dx,cx                      ; source column
        test word [bp+6],1
        jz   dsp_src
        mov  dx,15
        sub  dx,cx                      ; mirrored
dsp_src:push bx
        mov  bx,dx
        mov  al,[si+bx]                 ; pixel
        pop  bx
        cmp  al,0
        je   dsp_skip
        push di
        add  di,bx
        mov  [es:di],al
        pop  di
dsp_skip:
        inc  cx
        cmp  cx,16
        jb   dsp_pix
        pop  dx
        pop  bx
dsp_next:
        add  si,16
        inc  dx
        dec  bx
        jmp  dsp_row
dsp_done:
        pop  es
        pop  di
        pop  si
        pop  dx
        pop  cx
        pop  bx
        pop  ax
        pop  bp
        ret  10

; MODULE 3 : LEVEL MAP AND TILES
; GetTile(px, py) : tile code at a pixel position (signed words)
; Outside the level left/right/top = solid (13), below the map = sky (0)
; In: push px ; push py      Out: AX = tile code      Regs: AX only
GetTile:
        push bp
        mov  bp,sp
        push bx
        push cx
        push dx
        mov  ax,[bp+6]                  ; px
        mov  bx,[bp+4]                  ; py
        cmp  ax,0
        jl   gt_solid
        cmp  ax,960
        jge  gt_solid
        cmp  bx,0
        jl   gt_solid
        cmp  bx,192
        jge  gt_sky
        mov  cl,4
        shr  ax,cl                      ; column
        shr  bx,cl                      ; row
        mov  cx,ax                      ; cx = column
        mov  ax,60
        mul  bx                         ; ax = row * 60
        add  ax,cx
        mov  bx,ax
        mov  al,[map_work+bx]
        xor  ah,ah
        jmp  gt_done
gt_solid:
        mov  ax,13
        jmp  gt_done
gt_sky: xor  ax,ax
gt_done:pop  dx
        pop  cx
        pop  bx
        pop  bp
        ret  4

; SolidAt(px, py) : AX = 1 if the tile at that pixel is solid
SolidAt:
        push bp
        mov  bp,sp
        push bx
        push word [bp+6]
        push word [bp+4]
        call GetTile
        mov  bx,ax
        mov  al,[tile_solid+bx]
        xor  ah,ah
        pop  bx
        pop  bp
        ret  4

; DrawTile(x, y, addr) : opaque 16x16 tile; fast row copy when fully on screen
DrawTile:
        push bp
        mov  bp,sp
        push ax
        push bx
        push cx
        push dx
        push si
        push di
        push es
        mov  ax,[bp+8]                  ; x
        cmp  ax,0
        jl   dt_slow
        cmp  ax,304
        jg   dt_slow
        mov  es,[bufseg]
        mov  di,[bp+6]
        mov  cl,8
        shl  di,cl
        mov  bx,[bp+6]
        mov  cl,6
        shl  bx,cl
        add  di,bx
        add  di,ax                      ; di = y*320 + x
        mov  si,[bp+4]
        mov  dx,16
        cld
dt_row: mov  cx,16
        rep  movsb                      ; one tile row
        add  di,304
        dec  dx
        jnz  dt_row
        jmp  dt_done
dt_slow:push ax                         ; partly off screen: clipped sprite routine
        push word [bp+6]
        push word [bp+4]
        xor  ax,ax
        push ax
        mov  ax,16
        push ax
        call DrawSprite
dt_done:pop  es
        pop  di
        pop  si
        pop  dx
        pop  cx
        pop  bx
        pop  ax
        pop  bp
        ret  6

; DrawMapTile : draw tile (t_col, t_row) at screen x = t_x   (uses the t_ variables)
DrawMapTile:
        push ax
        push bx
        push cx
        push dx
        push si
        mov  al,[t_row]
        mov  dl,60
        mul  dl                         ; ax = row * 60
        add  ax,[t_col]
        mov  bx,ax
        mov  al,[map_work+bx]           ; al = tile code
        cmp  al,0
        je   dmt_done
        cmp  al,13
        je   dmt_done
        cmp  al,11
        je   dmt_coin
        xor  ah,ah
        mov  bx,ax
        shl  bx,1
        mov  si,[tile_art+bx]
        cmp  si,0
        je   dmt_done
        push word [t_x]
        mov  ax,[t_row]
        mov  cl,4
        shl  ax,cl
        push ax
        push si
        call DrawTile
        jmp  dmt_done
dmt_coin:
        push word [t_x]
        mov  ax,[t_row]
        mov  cl,4
        shl  ax,cl
        push ax
        mov  ax,spr_coin
        push ax
        xor  ax,ax
        push ax
        mov  ax,16
        push ax
        call DrawSprite
dmt_done:
        pop  si
        pop  dx
        pop  cx
        pop  bx
        pop  ax
        ret

; DrawMap : draw the visible tile columns (21 columns, pixel scrolling)
DrawMap:
        push ax
        push bx
        push cx
        mov  ax,[cam]
        mov  cl,4
        shr  ax,cl
        mov  [t_col],ax                 ; first visible column = camera / 16
        mov  ax,[cam]
        and  ax,15
        xor  bx,bx
        sub  bx,ax
        mov  [t_x],bx                   ; screen x of first column = -(camera mod 16)
        mov  bx,21                      ; columns to draw
dm_col: cmp  word [t_col],60
        jae  dm_next
        mov  word [t_row],1             ; row 0 is the HUD
dm_row: call DrawMapTile
        inc  word [t_row]
        cmp  word [t_row],12
        jae  dm_next
        jmp  dm_row
dm_next:inc  word [t_col]
        add  word [t_x],16
        dec  bx
        jnz  dm_col
        pop  cx
        pop  bx
        pop  ax
        ret

; ResetMap : copy the original map over the working map with one block move
ResetMap:
        push cx
        push si
        push di
        push es
        push ds
        pop  es
        cld
        mov  si,map_orig
        mov  di,map_work
        mov  cx,720
        rep  movsb
        pop  es
        pop  di
        pop  si
        pop  cx
        ret
