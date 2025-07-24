
P386N
MODEL USE16 TINY

  FRAMES_4K     EQU 120
  FRAMES_4KWAIT EQU 64
  FRAMES_DESERT EQU 380
  FRAMES_LOGO   EQU 200
  FRAMES_WOB1   EQU 240
  FRAMES_WOB2   EQU 240
  FRAMES_BUMPS  EQU 240

  MAXITER       EQU 255
  FUDGEFACTOR   EQU 27

  PALETTEMASK   EQU 15

  PAL_GRAY      EQU 0222h
  PAL_BLACK     EQU 0fffh

  PAL_RED       EQU 0ff2h
  PAL_GREEN     EQU 0f2fh
  PAL_BLUE      EQU 02ffh

  PAL_CYAN      EQU 022fh
  PAL_YELLOW    EQU 0f22h
  PAL_PURPLE    EQU 02f2h

  PAL_CYAN2     EQU 011fh
  PAL_YELLOW2   EQU 0f11h
  PAL_PURPLE2   EQU 01f1h

  PAL_BROWN     EQU 0432h
  PAL_PALEBLUE  EQU 0234h

  PAL_DESERT    EQU 0221h
  PAL_WOB1      EQU 000fh
  PAL_WOB2      EQU 0423h

  KBD_ESC       EQU 1


DATASEG

        xpos            dd 13168949
        ypos            dd -18415648
        manx            dd -65536
        many            dd -65536-1024
        julix           dd 33554432     ;0.25*FUDGE
        juliy            dd 6*(1 shl FUDGEFACTOR)/10
        frompalette     dw offset palette1
        topalette       dw offset palette2

        fractaloffset   dw offset fractaldata

        fractaldata     db 0
                        dd -77356957
                        dd 73956119

                        db 1
                        dd 21117032
                        dd 14106104

                        db 0
                        dd 100000
                        dd 114519942

                        db 0
                        dd -197316372
                        dd 1317442

                        db 0
                        dd 22063518
                        dd 88639809

                        db 0
                        dd 15877166
                        dd -87645802

                        db 0
                        dd 42406539
                        dd -3986197

                        db 0
                        dd -96624558
                        dd 34807011

                        db -1   ;restart list


        palettes        dw 00f1h        ;?
                        dw 0f21h        ;this will be first
                        dw 001fh        ;islands
                        dw 0101h        ;green+magenta
                        dw 0010h        ;?
                        dw 0100h        ;?
                        dw 0103h        ;?
                        dw 02f0h        ;?

        textadd         dw 1
        textdata        db 7,0,15, 3,14,1, 7,0,25, 2,25,1
                        db 7,0,25, 2,14,1, 3,0,15, 4,0,25, 3,14,11
                        db -1   ; change scrolling mode
                        db 14,0,25, 6,25,1, 14,0,25, 4,0,1, 12,0,25, 2,1,24
                        db 6,25,1, 8,0,1, 14,0,25, 8,0,1, 6,25,1, 2,1,24
                        db 12,0,25, 10,0,1, 6,25,1, 2,1,23, 24,0,25
                        db 2,1,23, 40,25,1
                        db -2   ; end of list

        rotdir          db 1
        fractaltype     db 1                    ;0=mandelbrot, 1=julia

        egapalette      db 63,54,32, 60,41,17, 54,61,63, 30,50,60, 0

include meshcol.inc
include ltable.inc
include sintab.inc
include logo.inc

        ExitMsg                 db 'FRACTALS!','$'
        LoadingMsg              db 'Loading and decrunching FRACTALS, please wait','$'
        CopyrightMsg            db '(c)1994Schwartz'

UDATASEG

udatastart:

        fraczoom        dd ?
        paletteoffset   dw ?

        oldint9seg      dw ?
        oldint9ofs      dw ?

        framecounter    dw ?
        k               dw ?

        seed1           dw ?
        seed2           dw ?
        seed3           dw ?
        seed4           dw ?

        lx1             dw ?
        ly1             dw ?
        lx2             dw ?
        ly2             dw ?
        lsx             dw ?
        lsy             dw ?
        ldx             dw ?
        ldy             dw ?
        lax             dw ?
        lay             dw ?
        ld              dw ?

        wobblex         dw ?
        wobbley         dw ?

        bumpx           dw ?
        bumpy           dw ?

        delay           dw ?

        wobblexpos      db ?
        wobbleypos      db ?

        zoom            db ?
        rot             db ?

        lcolor          db ?

        bumpy1          db ?
        bumpx1          db ?
        bumpy2          db ?
        bumpx2          db ?

        palette1        db 256*3 dup (?)
        palette2        db 256*3 dup (?)

        logobitmap      db 56*320 dup (?)

        dw 200h dup (?)
MyStack label word

CODESEG

  STARTUPCODE

  mov sp,offset MyStack
  cld

;--- clear udataseg
  push ds
  pop es
  mov di,offset udatastart
  mov cx,offset mystack-offset udatastart
  sub al,al
  rep stosb

;--- set new keyboard handler
  mov ax,03509h
  int 21h
  mov oldint9seg,es
  mov oldint9ofs,bx
  push ds
  push cs
  pop ds
  mov dx,offset newint9
  mov ax,02509h
  int 21h
  pop ds

;--- setup extra data segments
  mov ax,sp
  shr ax,4
  inc ax
  mov bx,ss
  add ax,bx
  mov fs,ax                     ;fs->mesh   (320*100)
  add ax,65536 / 16
  mov gs,ax                     ;gs->bitmap (256*256)

  mov es,ax                     ;es->bitmap (256*256)

  mov ah,9
  mov dx,offset loadingmsg
  int 21h

  call makewobblefractal
  push fs
  pop es
  mov fractaltype,0
  mov xpos,-97204953
  mov ypos,-46265393
  call makewobblefractal
  jmp start_scroll

makewobblefractal:
  sub di,di
  mov bx,128
makewobblerow:
  mov manx,-65536
  add many,1024
  mov cx,128
makewobblepix:

  push cx
  call calc_fractal
  sub al,32
  pop cx

  add manx,1024

  mov ah,al
  mov es:[di+256],ax
  stosw

  dec cx
  jnz makewobblepix

  add di,256

  test bx,15
  jnz dontputdot
  mov ah,2
  mov dl,'.'
  int 21h
dontputdot:

  dec bx
  jnz makewobblerow

  ret

;----------------
; Scroll INTRO through 4K
;----------------
start_scroll:

  mov ax,0dh
  int 10h

  mov dx,3d4h
  mov ax,08013h
  out dx,ax
  mov ax,04f09h
  out dx,ax
  mov dl,0c4h
  mov ax,0102h
  out dx,ax

  mov bx,PAL_BLACK
  call create_palette
  call create_palette
  call fade_palette

  push ds
  pop es
  mov di,offset palette2
  mov si,offset egapalette
egapaletteloop:
  lodsb
  test al,al
  je endegapalette
  test al,al
  jnz normalcolor
  add di,7*3
normalcolor:
  stosb
  movsb
  movsb
  jmp egapaletteloop
endegapalette:

  mov ax,0a000h
  mov es,ax

  mov si,offset textdata
  sub bx,bx
textloop:
  sub ax,ax
  lodsb
  cmp al,-2
  je endtextloop

  cmp al,-1
  jne normalcolumn

  mov textadd,0

  mov dx,3ceh
  mov ax,0104h
  out dx,ax

  mov dl,0c4h
  mov ax,0202h
  out dx,ax
  inc bx

  mov delay,FRAMES_4K
  call wait_delay

  jmp textloop

wait_delay:
  call wait_vsync
  pusha
  call fade_palette
  popa
  cmp byte ptr cs:escpressed,0
  jz dontexityet
  jmp emergencyexit
dontexityet:
  dec delay
  jnz wait_delay

  ret

normalcolumn:

  mov ch,al
  lodsb
  mov bp,ax
  shl bp,8
  lodsb
  mov dl,al
textcolumnloop:
  add bx,textadd

  cmp textadd,0
  jne still4k

  push ds
  pusha

  push es
  pop ds

  sub di,di
  mov si,1
  mov cx,128*25
  rep movsw
  call wait_vsync

  popa
  pop ds

still4k:
  mov cl,dl
  mov di,bp
textpixloop:
  mov byte ptr es:[di+bx],255
  add di,256
  dec cl
  jnz textpixloop

  dec ch
  jnz textcolumnloop

  jmp textloop

;
; Create a pseudorandom integer to ax
;
random:

  mov ax,seed1
  mov cx,seed2
  add ax,cx
  rol ax,cl
  add cx,01234h
  ror cx,1
  mov seed1,ax
  mov seed2,cx
  add ax,seed3
  dec seed3
  ret

endtextloop:

  mov delay,FRAMES_4KWAIT
  call wait_delay

;----------------
; Logo over desert
;----------------

;--- unpack logo

  push ds
  pop es
  mov di,offset logobitmap
  mov si,offset logo
nextpair:
  lodsb
  cmp al,-1
  je endlogo

  sub bx,bx
  mov bl,al
  shl bx,1
  mov cx,[offset ltable+bx]
  sub ax,ax
emptyfill:
  stosb
  dec ch
  jnz emptyfill
  mov al,128
  sub ch,ch
  rep stosb

  jmp nextpair
endlogo:

;--- desert palette
  call white_palette
  call white_palette

  call wait_vsync
  call fade_palette
  mov ax,13h
  int 10h
  call fade_palette

  sub cl,cl
  mov si,offset sintab
  mov di,offset palette2
desertpalloop:
  mov al,[si+63]
  add ax,128
  shr al,2
  and al,63
  stosb
  mov al,[si+32]
  add ax,128
  shr al,2
  stosb
  lodsb
  add ax,128
  shr al,2
  stosb

  dec cl
  jnz desertpalloop

;---desert

  mov bp,FRAMES_DESERT-38-28
  mov ax,0a000h
  mov es,ax

desertloop:
  call desertline
  push bp
  call fade_palette
  pop bp

  dec bp
  jnz desertloop

  mov bp,28
  mov si,offset logobitmap
logoloop:
  call desertline
  mov di,64000-320
  mov cx,640
logopix:
  lodsb
  add es:[di],al
  inc di
  dec cx
  jnz logopix

  dec bp
  jnz logoloop

  mov bp,38

desertloop2:
  call desertline

  dec bp
  jnz desertloop2

  jmp desertend

desertline:
  pusha
  push ds
  push es
  pop ds

  call wait_vsync

  sub di,di
  mov si,640
  mov cx,32000+320
  rep movsw

  pop ds

  mov di,64000+640
  mov si,640

desertpix:
  call random
  sar ax,12
  inc ax

  sub dx,dx
  sub bx,bx
  mov dl,es:[di-320]
  mov bl,es:[di-319]
  add bx,dx
  sar bx,1
  add ax,bx
  stosb

  dec si
  jnz desertpix

;  mov ax,di
;  shr ax,2
;  add ax,64+160
;  call start_address


  popa
  ret

;  mov ah,1
;  int 16h
;  jnz endlogo

  jmp desertline

desertend:

  mov delay,FRAMES_LOGO
  call wait_delay

  call white_palette
  mov delay,64
  call wait_delay

  sub ax,ax
;  call start_address

;----------------
; 'Wobble' two fractal patterns
;----------------
  mov bx,PAL_WOB1
  call create_palette

  mov framecounter,FRAMES_WOB1
  call wobbleloop

  mov bx,PAL_WOB2
  call create_palette
  push gs
  push fs
  pop gs
  mov framecounter,FRAMES_WOB2
  call wobbleloop
  pop gs

  jmp start_bumps

wobbleloop:
  cmp byte ptr cs:escpressed,0
  je nowobblusinterruptus
  jmp emergencyexit
nowobblusinterruptus:

  mov ax,0a000h
  mov es,ax
  call fade_palette
  sub di,di
  mov dx,200
wobblerow:

  mov si,dx
  add si,wobbley
  and si,255
  mov bh,[offset sintab+si]
  sar bh,3      ;###3
  add bh,dl
  add bh,dl
  add bh,wobbleypos

  mov cx,320
wobblepix:

  mov si,cx
  add si,dx
  sub si,wobbley
  add si,wobblex
  and si,255
  mov bl,[offset sintab+si]
  sar bl,3      ;###3
  add bl,cl
  add bl,cl
  add bl,wobblexpos

  mov al,gs:[bx]
  stosb

  dec cx
  jnz wobblepix

  dec dx
  jnz wobblerow

  add wobblex,10
  add wobbley,10

  add wobblexpos,5
  add wobbleypos,5

  cmp framecounter,64
  jne wobbledontfadeout
  call white_palette
wobbledontfadeout:

  dec framecounter
  jnz wobbleloop

  ret

;----------------
; Bumps
;----------------
start_bumps:
  push gs
  pop es                        ;es->bitmap2

  sub di,di
  sub bx,bx
  mov dx,256
makebitmap2row:

  mov cx,256
makebitmap2pix:

  mov bl,dl
  shl bl,1
  mov al,[offset sintab+bx]
  cbw
  mov si,ax
  mov bl,cl
  mov bl,[offset sintab+bx]
  add bl,dl
  shl bl,1
  mov al,[offset sintab+bx]
  cbw
  add ax,si
  sar ax,2
  stosb
  loop makebitmap2pix
  dec dx
  jnz makebitmap2row

  push fs
  pop es                        ;es->bitmap1

  sub di,di
  sub bx,bx
  mov dx,256
makebitmap1row:

  mov cx,256
makebitmap1pix:
  mov bl,cl
  shl bl,1
  mov al,[offset sintab+bx]
  cbw
  mov si,ax
  mov bl,dl
  mov bl,[offset sintab+bx]
  add bl,cl
  shl bl,1
  mov al,[offset sintab+bx]
  cbw
  add ax,si
  sar ax,2
  stosb
  loop makebitmap1pix
  dec dx
  jnz makebitmap1row

  push ds
  pop es

  mov bx,0000h
  call create_palette
  mov di,topalette
  sub ah,ah
  mov cl,64
make_bumppal:
  mov al,cl
  and al,63
  mov [di+128*3],ah
  stosb
  mov [di+128*3],al
  stosb
  mov [di+128*3],al
  stosb
  dec cl
  jnz make_bumppal

  mov framecounter,FRAMES_BUMPS
bumploop:

  mov ax,0a000h
  mov es,ax

  call fade_palette

  sub di,di

  mov bl,bumpx1
  mov bh,bumpy1

  mov al,bumpx2
  mov ah,bumpy2
  mov si,ax


  mov dl,200
bumprow:

  mov cx,320
  mov al,fs:[si]
  mov ah,gs:[bx]
  cmp al,ah
  jl firstallesser
  mov dh,ah
  jmp bumppix
firstallesser:
  mov dh,al
bumppix:
  mov al,fs:[si]
  mov ah,gs:[bx]

  inc bl
  xchg ax,si
  inc al
  xchg ax,si

  cmp al,ah
  jl allesser

;  shr ax,8
;  mov ah,al

  mov al,ah
  sub al,dh
  mov dh,ah
  sar dh,3
  add al,dh
  add al,31+128

  stosb
  mov dh,ah

  jmp nextbumppix
allesser:

  mov ah,al
  sub al,dh
  mov dh,ah
  sar dh,3
  add al,dh
  add al,31

  stosb
  mov dh,ah

nextbumppix:

  dec cx
  jnz bumppix

  mov bl,bumpx1
  inc bh
  xchg ax,si
  mov al,bumpx2
  inc ah
  xchg ax,si

  dec dl
  jnz bumprow

  add bumpx1,2
  dec bumpx2

  inc bumpy1
;  add bumpy2,2
  inc bumpy2

  cmp byte ptr cs:escpressed,0
  je nobumpusinterruptus
  jmp emergencyexit
nobumpusinterruptus:

  cmp framecounter,64
  jne bumpsdontfadeout
  call white_palette
  mov word ptr [offset palette1],0000h
  mov byte ptr [offset palette1+2],00h
bumpsdontfadeout:
  dec framecounter
  jnz bumploop

;----------------
; Line fading
;----------------
  mov framecounter,99
linefade:
  call wait_vsync

  mov lx1,0
  mov lx2,319
  mov ax,framecounter
  mov ly1,ax
  mov ly2,ax
  call draw_line

  mov ax,199
  sub ax,framecounter
  mov ly1,ax
  mov ly2,ax
  call draw_line

  sub ax,ax
  mov ly1,ax
  mov ax,99
  mov ly2,ax
  sub ax,framecounter
  mov lx2,ax
  call draw_line

  mov ax,319
  mov lx1,ax
  neg lx2
  add lx2,ax
  call draw_line

  sub ax,ax
  mov lx1,ax
  mov ly1,199
  mov ax,99
  mov ly2,ax
  sub ax,framecounter
  mov lx2,ax
  call draw_line

  mov ax,319
  mov lx1,ax
  neg lx2
  add lx2,ax
  call draw_line

  dec framecounter
  jnz linefade

  mov lx1,159
  mov ly1,99

  mov delay,1
  call wait_delay

;----------------
; Zoom mandelbrot & julia fractals
;----------------
  push gs
  pop es
  mov cx,08000h
  sub ax,ax
  rep stosw

  mov bx,PAL_BLACK
  call create_palette
  call create_palette
  call fade_palette             ;change the palette to all black

  mov ax,0a000h
  mov es,ax

;--- draw horizontal angle lines on screen
  std
  mov si,offset lastmeshcolor
  mov cx,99
horzline:
  lodsb
  mov lcolor,al
  mov lx2,0
  mov ly2,cx                    ; \
  call draw_line                ;__\
  mov lx2,319
  neg lcolor
  add lcolor,180+75             ; /
  call draw_line                ;/__

  dec cx
  jns horzline

;--- draw vertical angle lines on screen

  cld
  mov cx,159
  mov si,offset meshxcolors
  mov ly2,0
vertline:
  lodsb
  mov lcolor,al

  mov lx2,cx                    ;\ |
  call draw_line                ; \|
  neg lx2
  add lx2,319
  neg lcolor
  add lcolor,255                ; | /
  call draw_line                ; |/
  loop vertline

;--- draw distance bytes on screen
  mov di,32000
  mov edx,100
distrow:
  mov ecx,320
distpix:

  mov eax,edx
  imul eax,eax

  mov ebx,ecx
  sub ebx,160
  imul ebx,ebx

  add ebx,eax
  call sqrt_ebx

  stosb

  loop distpix

  dec dx
  jns distrow

;--- make mesh
  push ds
  push es

  push es
  pop ds                        ;ds->screen
  push fs
  pop es                        ;es->mesh

  sub di,di
  sub si,si
  mov cx,08000h
makemesh:
  mov ah,[si+32000]
  lodsb
  stosw
  loop makemesh

  pop es                        ;es->screen
  pop ds                        ;ds->data

  mov bx,0310h
  call create_palette


zoomloop:

  cmp fraczoom,0
  ja zoomstart

  mov bx,paletteoffset
  add bx,2
  and bx,PALETTEMASK
  mov paletteoffset,bx
  mov bx,[offset palettes+bx]
  call create_palette
  neg rotdir

restartzoom:
  mov si,fractaloffset
  lodsb
  cmp al,-1
  jne normalfractal
  mov fractaloffset,offset fractaldata
  jmp restartzoom
normalfractal:
  mov fractaltype,al
  lodsd
  mov xpos,eax
  lodsd
  mov ypos,eax
  mov fractaloffset,si
  mov fraczoom,1 shl (FUDGEFACTOR-2)

zoomstart:

  sub ax,ax
  mov ah,zoom
  mov di,ax

  sub bx,bx

fractline:

  call get_coordinates

  call calc_fractal

  cmp al,gs:[di+bx-4]
  jne calcallpixels
  cmp al,gs:[di+bx-2+256]
  jne calcallpixels
  cmp al,gs:[di+bx-1+256]
  jne calcallpixels
  cmp al,gs:[di+bx-3+256]
  jne calcallpixels

  mov ah,al
  mov gs:[di+bx],ax
  mov gs:[di+bx+2],ax
  add bx,3
  jmp nextpix

calcallpixels:
  mov gs:[di+bx],al
  inc bx

  call get_coordinates
  call calc_fractal
  mov gs:[di+bx],al
  inc bx

  call get_coordinates
  call calc_fractal
  mov gs:[di+bx],al
  inc bx

  call get_coordinates
  call calc_fractal
  mov gs:[di+bx],al

nextpix:
  inc bl
  jnz fractline

  call draw_screen

  mov al,rotdir
  add rot,al
  sub zoom,1

  mov eax,fraczoom
  imul eax,63
  sar eax,6
  mov fraczoom,eax

  call fade_palette

  cmp byte ptr cs:escpressed,0
  je zoomloop

emergencyexit:
  mov bx,PAL_BLACK
  call create_palette
  mov delay,64
finalfadeout:
  call wait_vsync
  call fade_palette
  dec delay
  jnz finalfadeout

  mov ax,3
  int 10h

  mov ah,9
  mov dx,offset ExitMsg
  int 21h

  mov dx,oldint9ofs
  mov ds,oldint9seg
  mov ax,02509h
  int 21h

  mov ax,4c00h
  int 21h

;
; Create a white palette
;
white_palette:
  call create_palette
  push ds
  pop es
  mov di,topalette
  mov al,63
  mov cx,256*3
  rep stosb
  ret

;
; Wait for vertical retrace
;
wait_vsync:
  mov dx,3dah
  in al,dx
  and al,8
  jnz wait_vsync
vsync:
  in al,dx
  and al,8
  jz vsync
  ret

COMMENT ~
;
; Set visual screen start address
;
start_address:
  push ax
  mov dx,3dah
startnovsync:
  in al,dx
  and al,8
  jnz startnovsync
  mov dl,0d4h

  pop ax
  mov cx,ax
  mov ah,al
  mov cl,0ch
  mov al,0dh
  out dx,ax
  mov ax,cx
  out dx,ax
  call wait_vsync
  ret
~

;
; Create a palette to next fade buffer
;
create_palette:
  push es
  push ds
  pop es
  mov di,topalette
  xchg di,frompalette
  mov topalette,di

  sub ch,ch
create_paletteloop:
  mov al,ch
  mov cl,bl
  and cl,15
  shr al,cl
  mov ah,ch
  mov cl,bl
  shr cl,4
  shr ah,cl
  and ax,03f3fh
  stosw
  mov al,ch
  mov cl,bh
  shr al,cl
  and al,03fh
  stosb
  dec ch
  jnz create_paletteloop

  mov ax,0a000h
  mov es,ax
  pop es
  ret

;
; Fade one step and set the palette
;
fade_palette:
  mov si,frompalette
  mov di,topalette
  mov cx,256*3
fade_paletteloop:
  mov al,[si]
  cmp al,[di]
  je dontchange
  jb below
  sub byte ptr [si],2
below:
  inc byte ptr [si]
dontchange:

  inc si
  inc di
  loop fade_paletteloop
  mov si,frompalette
  mov dx,3c8h
  sub al,al
  out dx,al
  inc dx
  mov cx,256*3
setpalette:
  lodsb
  out dx,al
  loop setpalette
  ret


;
; Get mesh fractal x,y coordinate for mesh
;
get_coordinates:
  movsx eax,byte ptr [offset sintab+bx]
  imul fraczoom
  shrd eax,edx,3               ;####4
  mov manx,eax

  movsx eax,byte ptr [offset sintab+64+bx]
  cwd
  imul fraczoom
  shrd eax,edx,3                ;###4
  mov many,eax
  ret

;
; Draw bitmap on screen according to the mesh
;
draw_screen:

  push ds

  mov dl,rot
  mov dh,zoom

  push fs
  pop ds
  sub si,si             ;ds:si->mesh

  mov di,0
  mov cx,320*100/2
  sub eax,eax

draw_screenloop:
  mov ax,[si]           ;lodsw might be a winner on some systems?
  inc si
  inc si
  add ax,dx
  mov bh,gs:[eax]
  mov ax,[si]
  inc si
  inc si
  add ax,dx
  mov bl,gs:[eax]

  not di
  mov es:[di-1537],bx
  xchg bl,bh
  not di
  mov es:[di],bx

  inc di
  inc di

  dec cx
  jnz draw_screenloop

  pop ds

  ret

;
; Draw a line from x1,y1 to x2,y2
;
draw_line:
  pusha

  mov dl,lcolor

  mov ax,ly1
  shl ax,6
  mov di,ax
  shl ax,2
  add di,ax
  add di,lx1

  mov ax,lx2
  sub ax,lx1
  ja sxnegative
  je sxzero
  mov lsx,1
  neg ax
  jmp savelax
sxzero:
  mov lsx,0
  jmp savelax
sxnegative:
  mov lsx,-1
savelax:
  mov ldx,ax
  shl ax,1
  mov bx,ax                     ;bx=lax

  mov ax,ly2
  sub ax,ly1
  ja synegative
  je syzero
  mov lsy,320
  neg ax
  jmp savelay
syzero:
  mov lsy,0
  jmp savelay
synegative:
  mov lsy,-320
savelay:
  mov ldy,ax
  shl ax,1                      ;ax=lay

  cmp ax,bx
  ja ydominant
  mov si,bx
  shr si,1
  neg si
  add si,ax                     ;si=d

xdomloop:
  mov es:[di],dl

  test si,si
  js noystep

  sub di,lsy
  sub si,bx

noystep:

  sub di,lsx
  add si,ax

  dec ldx
  jnz xdomloop
  jmp end_drawline

ydominant:

  mov si,ax
  shr si,1
  neg si
  add si,bx

ydomloop:
  mov es:[di],dl
  test si,si
  js noxstep

  sub di,lsx
  sub si,ax

noxstep:

  sub di,lsy
  add si,bx

  dec ldy
  jnz ydomloop

end_drawline:
  mov es:[di],dl
  popa
  ret

;
; Calculate Mandelbrot or Julia fractal
;
calc_fractal:

  push bx
  push di

  mov k,MAXITER

  mov esi,manx
  mov edi,many

  add esi,xpos
  add edi,ypos

  cmp fractaltype,0
  jne juliaparams
  mov ecx,esi
  mov ebp,edi
  jmp kloop

juliaparams:
  mov ecx,julix
  mov ebp,juliy

kloop:
  mov eax,esi
  imul esi
  shrd eax,edx,FUDGEFACTOR
  shr edx,FUDGEFACTOR-1
  jne kloopend1

  mov ebx,eax

  mov eax,edi
  imul edi
  shrd eax,edx,FUDGEFACTOR
  shr edx,FUDGEFACTOR-1
  jne kloopend1

  add eax,ebx
  add ebx,ebx
  sub ebx,eax
  cmp eax,4 shl FUDGEFACTOR
  jae kloopend1

  mov eax,edi
  imul esi
  shrd eax,edx,FUDGEFACTOR-1

  add eax,ebp           ;ebp=juliy
  mov edi,eax

  add ebx,ecx           ;ecx=julix
  mov esi,ebx

  dec k
  jnz kloop

kloopend1:
  mov ax,k
  pop di
  pop bx

  ret
;
; Take the square root of ebx and place it to eax
;
sqrt_ebx:
  mov ebp,040000000h
  sub esi,esi
sqrt:
  mov eax,ebp
  add eax,esi
  cmp eax,ebx
  jbe sqrt_1
  shr esi,1
  jmp sqrt_2
sqrt_1:
  sub ebx,esi
  sub ebx,ebp
  shr esi,1
  or esi,ebp
sqrt_2:
  shr ebp,2
  jnz sqrt

  mov eax,esi

;  cmp eax,ebx           ;round the result..
;  jae sqrt_3
;  inc eax
;sqrt_3:                 ;..not necessary here
  ret

        saved_ax        dw ?
        escpressed      db 0

newint9:
  mov cs:saved_ax,ax
  in al,60h

  cmp al,KBD_ESC
  jne notesc

  mov byte ptr cs:escpressed,1

notesc:
  mov al,20h
  out 20h,al
  mov ax,cs:saved_ax
  iret

END




