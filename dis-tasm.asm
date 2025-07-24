.model tiny
.code
.386
org 100h

start:
	 mov	sp, 60ffh
	 cld
	 push	ds
	 pop	es
	 mov	di, 10c0h
	 mov	cx, 503fh
	 sub	al, al
	 rep stosb
	 mov	ax, 3509h
	 int	21h
	 mov	word ptr ds:[10c6h], es
	 mov	word ptr ds:[10c8h], bx
	 push	ds
	 push	cs
	 pop	ds
	 mov	dx, 0a5ah
	 mov	ax, 2509h
	 int	21h
	 pop	ds
	 mov	ax, sp
	 shr	ax, 4
	 inc	ax
	 mov	bx, ss
	 add	ax, bx
	 mov	fs, ax
	 add	ax, 1000h
	 mov	gs, ax
	 mov	es, ax
	 mov	ah, 9
	 mov	dx, 1082h
	 int	21h
	 call FUNC_0165
	 push	fs
	 pop	es
	 mov	byte ptr ds:[DB_0b44], 0
	 mov	dword ptr ds:[DD_0a74], 0fa34c527h
	 mov	dword ptr ds:[DD_0a78], 0fd3e0bcfh
	 call FUNC_0165
	 jmp short LABL_01ae
FUNC_0165:
	 sub	di, di
	 mov	bx, 80h
LABL_016a:
	 mov	dword ptr ds:[DD_0a7c], 0ffff0000h
	 add	dword ptr ds:[DD_0a80], 400h
	 mov	cx, 80h
LABL_017f:
	 push	cx
	 call FUNC_099a
	 sub	al, 20h
	 pop	cx
	 add	dword ptr ds:[DD_0a7c], 400h
	 mov	ah, al
	 mov	word ptr es:[di + 100h], ax
	 stosw
	 dec	cx
	 jne short LABL_017f
	 add	di, 100h
	 test	bx, 0fh
	 jne short LABL_01aa
	 mov	ah, 2
	 mov	dl, 2eh
	 int	21h
LABL_01aa:
	 dec	bx
	 jne short LABL_016a
	 ret
LABL_01ae:
	 mov	ax, 0dh
	 int	10h
	 mov	dx, 3d4h
	 mov	ax, 8013h
	 out	dx, ax
	 mov	ax, 4f09h
	 out	dx, ax
	 mov	dl, 0c4h
	 mov	ax, 102h
	 out	dx, ax
	 mov	bx, 0fffh
	 call FUNC_0811
	 call FUNC_0811
	 call FUNC_084c
	 push	ds
	 pop	es
	 mov	di, 13ffh
	 mov	si, 0b45h
LABL_01d8:
	 lodsb
	 test	al, al
	 je short LABL_01e9
	 test	al, al
	 jne short LABL_01e4
	 add	di, 15h
LABL_01e4:
	 stosb
	 movsb
	 movsb
	 jmp short LABL_01d8
LABL_01e9:
	 mov	ax, 0a000h
	 mov	es, ax
	 mov	si, 0aedh
	 sub	bx, bx
LABL_01f3:
	 sub	ax, ax
	 lodsb
	 cmp	al, 0feh
	 je LABL_029a
	 cmp	al, 0ffh
	 jne short LABL_0239
	 mov	word ptr ds:[DW_0aeb], 0
	 mov	dx, 3ceh
	 mov	ax, 104h
	 out	dx, ax
	 mov	dl, 0c4h
	 mov	ax, 202h
	 out	dx, ax
	 inc	bx
	 mov	word ptr ds:[10f4h], 78h
	 call FUNC_021f
	 jmp short LABL_01f3
FUNC_021f:
LABL_021f:
	 call FUNC_0803
	 pushaw
	 call FUNC_084c
	 popaw
	 cmp	byte ptr cs:[DB_0a59], 0
	 je short LABL_0232
	 jmp LABL_07bc
LABL_0232:
	 dec	word ptr ds:[10f4h]
	 jne short LABL_021f
	 ret
LABL_0239:
	 mov	ch, al
	 lodsb
	 mov	bp, ax
	 shl	bp, 8
	 lodsb
	 mov	dl, al
LABL_0244:
	 add	bx, word ptr ds:[DW_0aeb]
	 cmp	word ptr ds:[DW_0aeb], 0
	 jne short LABL_0262
	 push	ds
	 pushaw
	 push	es
	 pop	ds
	 sub	di, di
	 mov	si, 1
	 mov	cx, 0c80h
	 rep movsw
	 call FUNC_0803
	 popaw
	 pop	ds
LABL_0262:
	 mov	cl, dl
	 mov	di, bp
LABL_0266:
	 mov	byte ptr es:[bx + di], 0ffh
	 add	di, 100h
	 dec	cl
	 jne short LABL_0266
	 dec	ch
	 jne short LABL_0244
	 jmp LABL_01f3
FUNC_0279:
	 mov	ax, word ptr ds:[10ceh]
	 mov	cx, word ptr ds:[10d0h]
	 add	ax, cx
	 rol	ax, cl
	 add	cx, 1234h
	 ror	cx, 1
	 mov	word ptr ds:[10ceh], ax
	 mov	word ptr ds:[10d0h], cx
	 add	ax, word ptr ds:[10d2h]
	 dec	word ptr ds:[10d2h]
	 ret
LABL_029a:
	 mov	word ptr ds:[10f4h], 40h
	 call FUNC_021f
	 push	ds
	 pop	es
	 mov	di, 16ffh
	 mov	si, 0e20h
LABL_02ab:
	 lodsb
	 cmp	al, 0ffh
	 je short LABL_02c9
	 sub	bx, bx
	 mov	bl, al
	 shl	bx, 1
	 mov	cx, word ptr ds:[bx + DW_0c55]
	 sub	ax, ax
LABL_02bc:
	 stosb
	 dec	ch
	 jne short LABL_02bc
	 mov	al, 80h
	 sub	ch, ch
	 rep stosb
	 jmp short LABL_02ab
LABL_02c9:
	 call FUNC_07f2
	 call FUNC_07f2
	 call FUNC_0803
	 call FUNC_084c
	 mov	ax, 13h
	 int	10h
	 call FUNC_084c
	 sub	cl, cl
	 mov	si, 0cddh
	 mov	di, 13ffh
LABL_02e5:
	 mov	al, byte ptr ds:[si + 3fh]
	 add	ax, 80h
	 shr	al, 2
	 and	al, 3fh
	 stosb
	 mov	al, byte ptr ds:[si + 20h]
	 add	ax, 80h
	 shr	al, 2
	 stosb
	 lodsb
	 add	ax, 80h
	 shr	al, 2
	 stosb
	 dec	cl
	 jne short LABL_02e5
	 mov	bp, 13ah
	 mov	ax, 0a000h
	 mov	es, ax
LABL_030f:
	 call FUNC_033f
	 push	bp
	 call FUNC_084c
	 pop	bp
	 dec	bp
	 jne short LABL_030f
	 mov	bp, 1ch
	 mov	si, 16ffh
LABL_0320:
	 call FUNC_033f
	 mov	di, 0f8c0h
	 mov	cx, 280h
LABL_0329:
	 lodsb
	 add	byte ptr es:[di], al
	 inc	di
	 dec	cx
	 jne short LABL_0329
	 dec	bp
	 jne short LABL_0320
	 mov	bp, 26h
LABL_0337:
	 call FUNC_033f
	 dec	bp
	 jne short LABL_0337
	 jmp short LABL_037a
FUNC_033f:
LABL_033f:
	 pushaw
	 push	ds
	 push	es
	 pop	ds
	 call FUNC_0803
	 sub	di, di
	 mov	si, 280h
	 mov	cx, 7e40h
	 rep movsw
	 pop	ds
	 mov	di, 0fc80h
	 mov	si, 280h
LABL_0357:
	 call FUNC_0279
	 sar	ax, 0ch
	 inc	ax
	 sub	dx, dx
	 sub	bx, bx
	 mov	dl, byte ptr es:[di - 140h]
	 mov	bl, byte ptr es:[di - 13fh]
	 add	bx, dx
	 sar	bx, 1
	 add	ax, bx
	 stosb
	 dec	si
	 jne short LABL_0357
	 popaw
	 ret
	 jmp short LABL_033f
LABL_037a:
	 mov	word ptr ds:[10f4h], 0c8h
	 call FUNC_021f
	 call FUNC_07f2
	 mov	word ptr ds:[10f4h], 40h
	 call FUNC_021f
	 sub	ax, ax
	 mov	bx, 0fh
	 call FUNC_0811
	 mov	word ptr ds:[10cah], 0f0h
	 call FUNC_03ba
	 mov	bx, 423h
	 call FUNC_0811
	 push	gs
	 push	fs
	 pop	gs
	 mov	word ptr ds:[10cah], 0f0h
	 call FUNC_03ba
	 pop	gs
	 jmp LABL_043e
FUNC_03ba:
LABL_03ba:
	 cmp	byte ptr cs:[DB_0a59], 0
	 je short LABL_03c5
	 jmp LABL_07bc
LABL_03c5:
	 mov	ax, 0a000h
	 mov	es, ax
	 call FUNC_084c
	 sub	di, di
	 mov	dx, 0c8h
LABL_03d2:
	 mov	si, dx
	 add	si, word ptr ds:[10eeh]
	 and	si, 0ffh
	 mov	bh, byte ptr ds:[si + DB_0cdd]
	 sar	bh, 3
	 add	bh, dl
	 add	bh, dl
	 add	bh, byte ptr ds:[10f7h]
	 mov	cx, 140h
LABL_03ee:
	 mov	si, cx
	 add	si, dx
	 sub	si, word ptr ds:[10eeh]
	 add	si, word ptr ds:[10ech]
	 and	si, 0ffh
	 mov	bl, byte ptr ds:[si + DB_0cdd]
	 sar	bl, 3
	 add	bl, cl
	 add	bl, cl
	 add	bl, byte ptr ds:[10f6h]
	 mov	al, byte ptr gs:[bx]
	 stosb
	 dec	cx
	 jne short LABL_03ee
	 dec	dx
	 jne short LABL_03d2
	 add	word ptr ds:[10ech], 0ah
	 add	word ptr ds:[10eeh], 0ah
	 add	byte ptr ds:[10f6h], 5
	 add	byte ptr ds:[10f7h], 5
	 cmp	word ptr ds:[10cah], 40h
	 jne short LABL_0435
	 call FUNC_07f2
LABL_0435:
	 dec	word ptr ds:[10cah]
	 jne LABL_03ba
	 ret
LABL_043e:
	 push	gs
	 pop	es
	 sub	di, di
	 sub	bx, bx
	 mov	dx, 100h
LABL_0448:
	 mov	cx, 100h
LABL_044b:
	 mov	bl, dl
	 shl	bl, 1
	 mov	al, byte ptr ds:[bx + DB_0cdd]
	 cbw
	 mov	si, ax
	 mov	bl, cl
	 mov	bl, byte ptr ds:[bx + DB_0cdd]
	 add	bl, dl
	 shl	bl, 1
	 mov	al, byte ptr ds:[bx + DB_0cdd]
	 cbw
	 add	ax, si
	 sar	ax, 2
	 stosb
	 loop LABL_044b
	 dec	dx
	 jne short LABL_0448
	 push	fs
	 pop	es
	 sub	di, di
	 sub	bx, bx
	 mov	dx, 100h
LABL_047a:
	 mov	cx, 100h
LABL_047d:
	 mov	bl, cl
	 shl	bl, 1
	 mov	al, byte ptr ds:[bx + DB_0cdd]
	 cbw
	 mov	si, ax
	 mov	bl, dl
	 mov	bl, byte ptr ds:[bx + DB_0cdd]
	 add	bl, cl
	 shl	bl, 1
	 mov	al, byte ptr ds:[bx + DB_0cdd]
	 cbw
	 add	ax, si
	 sar	ax, 2
	 stosb
	 loop LABL_047d
	 dec	dx
	 jne short LABL_047a
	 push	ds
	 pop	es
	 mov	bx, 0
	 call FUNC_0811
	 mov	di, word ptr ds:[DW_0a8e]
	 sub	ah, ah
	 mov	cl, 40h
LABL_04b2:
	 mov	al, cl
	 and	al, 3fh
	 mov	byte ptr ds:[di + 180h], ah
	 stosb
	 mov	byte ptr ds:[di + 180h], al
	 stosb
	 mov	byte ptr ds:[di + 180h], al
	 stosb
	 dec	cl
	 jne short LABL_04b2
	 mov	word ptr ds:[10cah], 0f0h
LABL_04cf:
	 mov	ax, 0a000h
	 mov	es, ax
	 call FUNC_084c
	 sub	di, di
	 mov	bl, byte ptr ds:[10fch]
	 mov	bh, byte ptr ds:[10fbh]
	 mov	al, byte ptr ds:[10feh]
	 mov	ah, byte ptr ds:[10fdh]
	 mov	si, ax
	 mov	dl, 0c8h
LABL_04ec:
	 mov	cx, 140h
	 mov	al, byte ptr fs:[si]
	 mov	ah, byte ptr gs:[bx]
	 cmp	al, ah
	 jl short LABL_04fd
	 mov	dh, ah
	 jmp short LABL_04ff
LABL_04fd:
	 mov	dh, al
LABL_04ff:
	 mov	al, byte ptr fs:[si]
	 mov	ah, byte ptr gs:[bx]
	 inc	bl
	 xchg	si, ax
	 inc	al
	 xchg	si, ax
	 cmp	al, ah
	 jl short LABL_0521
	 mov	al, ah
	 sub	al, dh
	 mov	dh, ah
	 sar	dh, 3
	 add	al, dh
	 add	al, 9fh
	 stosb
	 mov	dh, ah
	 jmp short LABL_0531
LABL_0521:
	 mov	ah, al
	 sub	al, dh
	 mov	dh, ah
	 sar	dh, 3
	 add	al, dh
	 add	al, 1fh
	 stosb
	 mov	dh, ah
LABL_0531:
	 dec	cx
	 jne short LABL_04ff
	 mov	bl, byte ptr ds:[10fch]
	 inc	bh
	 xchg	si, ax
	 mov	al, byte ptr ds:[10feh]
	 inc	ah
	 xchg	si, ax
	 dec	dl
	 jne short LABL_04ec
	 add	byte ptr ds:[10fch], 2
	 dec	byte ptr ds:[10feh]
	 inc	byte ptr ds:[10fbh]
	 inc	byte ptr ds:[10fdh]
	 cmp	byte ptr cs:[DB_0a59], 0
	 je short LABL_0561
	 jmp LABL_07bc
LABL_0561:
	 cmp	word ptr ds:[10cah], 40h
	 jne short LABL_0576
	 call FUNC_07f2
	 mov	word ptr ds:[10ffh], 0
	 mov	byte ptr ds:[1101h], 0
LABL_0576:
	 dec	word ptr ds:[10cah]
	 jne LABL_04cf
	 mov	word ptr ds:[10cah], 63h
LABL_0584:
	 call FUNC_0803
	 mov	word ptr ds:[10d6h], 0
	 mov	word ptr ds:[10dah], 13fh
	 mov	ax, word ptr ds:[10cah]
	 mov	word ptr ds:[10d8h], ax
	 mov	word ptr ds:[10dch], ax
	 call FUNC_08e5
	 mov	ax, 0c7h
	 sub	ax, word ptr ds:[10cah]
	 mov	word ptr ds:[10d8h], ax
	 mov	word ptr ds:[10dch], ax
	 call FUNC_08e5
	 sub	ax, ax
	 mov	word ptr ds:[10d8h], ax
	 mov	ax, 63h
	 mov	word ptr ds:[10dch], ax
	 sub	ax, word ptr ds:[10cah]
	 mov	word ptr ds:[10dah], ax
	 call FUNC_08e5
	 mov	ax, 13fh
	 mov	word ptr ds:[10d6h], ax
	 neg	word ptr ds:[10dah]
	 add	word ptr ds:[10dah], ax
	 call FUNC_08e5
	 sub	ax, ax
	 mov	word ptr ds:[10d6h], ax
	 mov	word ptr ds:[10d8h], 0c7h
	 mov	ax, 63h
	 mov	word ptr ds:[10dch], ax
	 sub	ax, word ptr ds:[10cah]
	 mov	word ptr ds:[10dah], ax
	 call FUNC_08e5
	 mov	ax, 13fh
	 mov	word ptr ds:[10d6h], ax
	 neg	word ptr ds:[10dah]
	 add	word ptr ds:[10dah], ax
	 call FUNC_08e5
	 dec	word ptr ds:[10cah]
	 jne LABL_0584
	 mov	word ptr ds:[10d6h], 9fh
	 mov	word ptr ds:[10d8h], 63h
	 mov	word ptr ds:[10f4h], 1
	 call FUNC_021f
	 push	gs
	 pop	es
	 mov	cx, 8000h
	 sub	ax, ax
	 rep stosw
	 mov	bx, 0fffh
	 call FUNC_0811
	 call FUNC_0811
	 call FUNC_084c
	 mov	ax, 0a000h
	 mov	es, ax
	 std
	 mov	si, 0c54h
	 mov	cx, 63h
LABL_0640:
	 lodsb
	 mov	byte ptr ds:[10fah], al
	 mov	word ptr ds:[10dah], 0
	 mov	word ptr ds:[10dch], cx
	 call FUNC_08e5
	 mov	word ptr ds:[10dah], 13fh
	 neg	byte ptr ds:[10fah]
	 add	byte ptr ds:[10fah], 0ffh
	 call FUNC_08e5
	 dec	cx
	 jns short LABL_0640
	 cld
	 mov	cx, 9fh
	 mov	si, 0b52h
	 mov	word ptr ds:[10dch], 0
LABL_0673:
	 lodsb
	 mov	byte ptr ds:[10fah], al
	 mov	word ptr ds:[10dah], cx
	 call FUNC_08e5
	 neg	word ptr ds:[10dah]
	 add	word ptr ds:[10dah], 13fh
	 neg	byte ptr ds:[10fah]
	 add	byte ptr ds:[10fah], 0ffh
	 call FUNC_08e5
	 loop LABL_0673
	 mov	di, 7d00h
	 mov	edx, 64h
LABL_069f:
	 mov	ecx, 140h
LABL_06a5:
	 mov	eax, edx
	 imul	eax, eax
	 mov	ebx, ecx
	 sub	ebx, 0a0h
	 imul	ebx, ebx
	 add	ebx, eax
	 call FUNC_0a28
	 stosb
	 loop LABL_06a5
	 dec	dx
	 jns short LABL_069f
	 push	ds
	 push	es
	 push	es
	 pop	ds
	 push	fs
	 pop	es
	 sub	di, di
	 sub	si, si
	 mov	cx, 8000h
LABL_06d4:
	 mov	ah, byte ptr ds:[si + 7d00h]
	 lodsb
	 stosw
	 loop LABL_06d4
	 pop	es
	 pop	ds
	 mov	bx, 310h
	 call FUNC_0811
LABL_06e4:
	 cmp	dword ptr ds:[10c0h], 0
	 ja short LABL_0732
	 mov	bx, word ptr ds:[10c4h]
	 add	bx, 2
	 and	bx, 0fh
	 mov	word ptr ds:[10c4h], bx
	 mov	bx, word ptr ds:[bx + DW_0adb]
	 call FUNC_0811
	 neg	byte ptr ds:[DB_0b43]
LABL_0705:
	 mov	si, word ptr ds:[DW_0a90]
	 lodsb
	 cmp	al, 0ffh
	 jne short LABL_0716
	 mov	word ptr ds:[DW_0a90], 0a92h
	 jmp short LABL_0705
LABL_0716:
	 mov	byte ptr ds:[DB_0b44], al
	 lodsd
	 mov	dword ptr ds:[DD_0a74], eax
	 lodsd
	 mov	dword ptr ds:[DD_0a78], eax
	 mov	word ptr ds:[DW_0a90], si
	 mov	dword ptr ds:[10c0h], 2000000h
LABL_0732:
	 sub	ax, ax
	 mov	ah, byte ptr ds:[10f8h]
	 mov	di, ax
	 sub	bx, bx
LABL_073c:
	 call FUNC_087b
	 call FUNC_099a
	 cmp	al, byte ptr gs:[bx + di - 4]
	 jne short LABL_076b
	 cmp	al, byte ptr gs:[bx + di + 0feh]
	 jne short LABL_076b
	 cmp	al, byte ptr gs:[bx + di + 0ffh]
	 jne short LABL_076b
	 cmp	al, byte ptr gs:[bx + di + 0fdh]
	 jne short LABL_076b
	 mov	ah, al
	 mov	word ptr gs:[bx + di], ax
	 mov	word ptr gs:[bx + di + 2], ax
	 add	bx, 3
	 jmp short LABL_078c
LABL_076b:
	 mov	byte ptr gs:[bx + di], al
	 inc	bx
	 call FUNC_087b
	 call FUNC_099a
	 mov	byte ptr gs:[bx + di], al
	 inc	bx
	 call FUNC_087b
	 call FUNC_099a
	 mov	byte ptr gs:[bx + di], al
	 inc	bx
	 call FUNC_087b
	 call FUNC_099a
	 mov	byte ptr gs:[bx + di], al
LABL_078c:
	 inc	bl
	 jne short LABL_073c
	 call FUNC_08a5
	 mov	al, byte ptr ds:[DB_0b43]
	 add	byte ptr ds:[10f9h], al
	 sub	byte ptr ds:[10f8h], 1
	 mov	eax, dword ptr ds:[10c0h]
	 imul	eax, eax, 3fh
	 sar	eax, 6
	 mov	dword ptr ds:[10c0h], eax
	 call FUNC_084c
	 cmp	byte ptr cs:[DB_0a59], 0
	 je LABL_06e4
LABL_07bc:
	 mov	bx, 0fffh
	 call FUNC_0811
	 mov	word ptr ds:[10f4h], 40h
LABL_07c8:
	 call FUNC_0803
	 call FUNC_084c
	 dec	word ptr ds:[10f4h]
	 jne short LABL_07c8
	 mov	ax, 3
	 int	10h
	 mov	ah, 9
	 mov	dx, 1078h
	 int	21h
	 mov	dx, word ptr ds:[10c8h]
	 mov	ds, word ptr ds:[10c6h]
	 mov	ax, 2509h
	 int	21h
	 mov	ax, 4c00h
	 int	21h
FUNC_07f2:
	 call FUNC_0811
	 push	ds
	 pop	es
	 mov	di, word ptr ds:[DW_0a8e]
	 mov	al, 3fh
	 mov	cx, 300h
	 rep stosb
	 ret
FUNC_0803:
LABL_0803:
	 mov	dx, 3dah
	 in	al, dx
	 and	al, 8
	 jne short LABL_0803
LABL_080b:
	 in	al, dx
	 and	al, 8
	 je short LABL_080b
	 ret
FUNC_0811:
	 push	es
	 push	ds
	 pop	es
	 mov	di, word ptr ds:[DW_0a8e]
	 xchg	word ptr ds:[DW_0a8c], di
	 mov	word ptr ds:[DW_0a8e], di
	 sub	ch, ch
LABL_0822:
	 mov	al, ch
	 mov	cl, bl
	 and	cl, 0fh
	 shr	al, cl
	 mov	ah, ch
	 mov	cl, bl
	 shr	cl, 4
	 shr	ah, cl
	 and	ax, 3f3fh
	 stosw
	 mov	al, ch
	 mov	cl, bh
	 shr	al, cl
	 and	al, 3fh
	 stosb
	 dec	ch
	 jne short LABL_0822
	 mov	ax, 0a000h
	 mov	es, ax
	 pop	es
	 ret
FUNC_084c:
	 mov	si, word ptr ds:[DW_0a8c]
	 mov	di, word ptr ds:[DW_0a8e]
	 mov	cx, 300h
LABL_0857:
	 mov	al, byte ptr ds:[si]
	 cmp	al, byte ptr ds:[di]
	 je short LABL_0864
	 jb short LABL_0862
	 sub	byte ptr ds:[si], 2
LABL_0862:
	 inc	byte ptr ds:[si]
LABL_0864:
	 inc	si
	 inc	di
	 loop LABL_0857
	 mov	si, word ptr ds:[DW_0a8c]
	 mov	dx, 3c8h
	 sub	al, al
	 out	dx, al
	 inc	dx
	 mov	cx, 300h
LABL_0876:
	 lodsb
	 out	dx, al
	 loop LABL_0876
	 ret
FUNC_087b:
	 movsx	eax, byte ptr ds:[bx + DB_0cdd]
	 imul	dword ptr ds:[10c0h]
	 shrd	eax, edx, 3
	 mov	dword ptr ds:[DD_0a7c], eax
	 movsx	eax, byte ptr ds:[bx + DB_0d1d]
	 cwd
	 imul	dword ptr ds:[10c0h]
	 shrd	eax, edx, 3
	 mov	dword ptr ds:[DD_0a80], eax
	 ret
FUNC_08a5:
	 push	ds
	 mov	dl, byte ptr ds:[10f9h]
	 mov	dh, byte ptr ds:[10f8h]
	 push	fs
	 pop	ds
	 sub	si, si
	 mov	di, 0
	 mov	cx, 3e80h
	 sub	eax, eax
LABL_08bc:
	 mov	ax, word ptr ds:[si]
	 inc	si
	 inc	si
	 add	ax, dx
	 mov	bh, byte ptr gs:[eax]
	 mov	ax, word ptr ds:[si]
	 inc	si
	 inc	si
	 add	ax, dx
	 mov	bl, byte ptr gs:[eax]
	 not	di
	 mov	word ptr es:[di - 601h], bx
	 xchg	bh, bl
	 not	di
	 mov	word ptr es:[di], bx
	 inc	di
	 inc	di
	 dec	cx
	 jne short LABL_08bc
	 pop	ds
	 ret
FUNC_08e5:
	 pushaw
	 mov	dl, byte ptr ds:[10fah]
	 mov	ax, word ptr ds:[10d8h]
	 shl	ax, 6
	 mov	di, ax
	 shl	ax, 2
	 add	di, ax
	 add	di, word ptr ds:[10d6h]
	 mov	ax, word ptr ds:[10dah]
	 sub	ax, word ptr ds:[10d6h]
	 ja short LABL_0918
	 je short LABL_0910
	 mov	word ptr ds:[10deh], 1
	 neg	ax
	 jmp short LABL_091e
LABL_0910:
	 mov	word ptr ds:[10deh], 0
	 jmp short LABL_091e
LABL_0918:
	 mov	word ptr ds:[10deh], 0ffffh
LABL_091e:
	 mov	word ptr ds:[10e2h], ax
	 shl	ax, 1
	 mov	bx, ax
	 mov	ax, word ptr ds:[10dch]
	 sub	ax, word ptr ds:[10d8h]
	 ja short LABL_0942
	 je short LABL_093a
	 mov	word ptr ds:[10e0h], 140h
	 neg	ax
	 jmp short LABL_0948
LABL_093a:
	 mov	word ptr ds:[10e0h], 0
	 jmp short LABL_0948
LABL_0942:
	 mov	word ptr ds:[10e0h], 0fec0h
LABL_0948:
	 mov	word ptr ds:[10e4h], ax
	 shl	ax, 1
	 cmp	ax, bx
	 ja short LABL_0974
	 mov	si, bx
	 shr	si, 1
	 neg	si
	 add	si, ax
LABL_0959:
	 mov	byte ptr es:[di], dl
	 test	si, si
	 js short LABL_0966
	 sub	di, word ptr ds:[10e0h]
	 sub	si, bx
LABL_0966:
	 sub	di, word ptr ds:[10deh]
	 add	si, ax
	 dec	word ptr ds:[10e2h]
	 jne short LABL_0959
	 jmp short LABL_0995
LABL_0974:
	 mov	si, ax
	 shr	si, 1
	 neg	si
	 add	si, bx
LABL_097c:
	 mov	byte ptr es:[di], dl
	 test	si, si
	 js short LABL_0989
	 sub	di, word ptr ds:[10deh]
	 sub	si, ax
LABL_0989:
	 sub	di, word ptr ds:[10e0h]
	 add	si, bx
	 dec	word ptr ds:[10e4h]
	 jne short LABL_097c
LABL_0995:
	 mov	byte ptr es:[di], dl
	 popaw
	 ret
FUNC_099a:
	 push	bx
	 push	di
	 mov	word ptr ds:[10cch], 0ffh
	 mov	esi, dword ptr ds:[DD_0a7c]
	 mov	edi, dword ptr ds:[DD_0a80]
	 add	esi, dword ptr ds:[DD_0a74]
	 add	edi, dword ptr ds:[DD_0a78]
	 cmp	byte ptr ds:[DB_0b44], 0
	 jne short LABL_09c5
	 mov	ecx, esi
	 mov	ebp, edi
	 jmp short LABL_09cf
LABL_09c5:
	 mov	ecx, dword ptr ds:[DD_0a84]
	 mov	ebp, dword ptr ds:[DD_0a88]
LABL_09cf:
	 mov	eax, esi
	 imul	esi
	 shrd	eax, edx, 1bh
	 shr	edx, 1ah
	 jne short LABL_0a22
	 mov	ebx, eax
	 mov	eax, edi
	 imul	edi
	 shrd	eax, edx, 1bh
	 shr	edx, 1ah
	 jne short LABL_0a22
	 add	eax, ebx
	 add	ebx, ebx
	 sub	ebx, eax
	 cmp	eax, 20000000h
	 jae short LABL_0a22
	 mov	eax, edi
	 imul	esi
	 shrd	eax, edx, 1ah
	 add	eax, ebp
	 mov	edi, eax
	 add	ebx, ecx
	 mov	esi, ebx
	 dec	word ptr ds:[10cch]
	 jne short LABL_09cf
LABL_0a22:
	 mov	ax, word ptr ds:[10cch]
	 pop	di
	 pop	bx
	 ret
FUNC_0a28:
	 mov	ebp, 40000000h
	 sub	esi, esi
LABL_0a31:
	 mov	eax, ebp
	 add	eax, esi
	 cmp	eax, ebx
	 jbe short LABL_0a41
	 shr	esi, 1
	 jmp short LABL_0a4d
LABL_0a41:
	 sub	ebx, esi
	 sub	ebx, ebp
	 shr	esi, 1
	 or	esi, ebp
LABL_0a4d:
	 shr	ebp, 2
	 jne short LABL_0a31
	 mov	eax, esi
	 ret

; ### data

	db 00h
	db 00h

DB_0a59:
	db 00h
	db 2eh
	db 0a3h
	db 57h
	db 0ah
	db 0e4h
	db 60h
	db 3ch
	db 01h
	db 75h
	db 06h
	db 2eh
	db 0c6h
	db 06h
	db 59h
	db 0ah
	db 01h
	db 0b0h
	db 20h
	db 0e6h
	db 20h
	db 2eh
	db 0a1h
	db 57h
	db 0ah
	db 0cfh
	db 00h

DD_0a74:
	db 35h
	db 0f1h
	db 0c8h
	db 00h

DD_0a78:
	db 0e0h
	db 0ffh
	db 0e6h
	db 0feh

DD_0a7c:
	db 00h
	db 00h
	db 0ffh
	db 0ffh

DD_0a80:
	db 00h
	db 0fch
	db 0feh
	db 0ffh

DD_0a84:
	db 00h
	db 00h
	db 00h
	db 02h

DD_0a88:
	db 0cch
	db 0cch
	db 0cch
	db 04h

DW_0a8c:
	db 0ffh
	db 10h

DW_0a8e:
	db 0ffh
	db 13h

DW_0a90:
	db 92h
	db 0ah
	db 00h
	db 63h
	db 0a0h
	db 63h
	db 0fbh
	db 17h
	db 7bh
	db 68h
	db 04h
	db 01h
	db 68h
	db 38h
	db 42h
	db 01h
	db 0f8h
	db 3dh
	db 0d7h
	db 00h
	db 00h
	db 0a0h
	db 86h
	db 01h
	db 00h
	db 86h
	db 6fh
	db 0d3h
	db 06h
	db 00h
	db 0ech
	db 30h
	db 3dh
	db 0f4h
	db 42h
	db 1ah
	db 14h
	db 00h
	db 00h
	db 9eh
	db 0a9h
	db 50h
	db 01h
	db 41h
	db 89h
	db 48h
	db 05h
	db 00h
	db 2eh
	db 44h
	db 0f2h
	db 00h
	db 96h
	db 0a1h
	db 0c6h
	db 0fah
	db 00h
	db 8bh
	db 12h
	db 87h
	db 02h
	db 0ebh
	db 2ch
	db 0c3h
	db 0ffh
	db 00h
	db 52h
	db 0a0h
	db 3dh
	db 0fah
	db 0e3h
	db 1ch
	db 13h
	db 02h
	db 0ffh

DW_0adb:
	db 0f1h
	db 00h
	db 21h
	db 0fh
	db 1fh
	db 00h
	db 01h
	db 01h
	db 10h
	db 00h
	db 00h
	db 01h
	db 03h
	db 01h
	db 0f0h
	db 02h

DW_0aeb:
	db 01h
	db 00h
	db 07h
	db 00h
	db 0fh
	db 03h
	db 0eh
	db 01h
	db 07h
	db 00h
	db 19h
	db 02h
	db 19h
	db 01h
	db 07h
	db 00h
	db 19h
	db 02h
	db 0eh
	db 01h
	db 03h
	db 00h
	db 0fh
	db 04h
	db 00h
	db 19h
	db 03h
	db 0eh
	db 0bh
	db 0ffh
	db 0eh
	db 00h
	db 19h
	db 06h
	db 19h
	db 01h
	db 0eh
	db 00h
	db 19h
	db 04h
	db 00h
	db 01h
	db 0ch
	db 00h
	db 19h
	db 02h
	db 01h
	db 18h
	db 06h
	db 19h
	db 01h
	db 08h
	db 00h
	db 01h
	db 0eh
	db 00h
	db 19h
	db 08h
	db 00h
	db 01h
	db 06h
	db 19h
	db 01h
	db 02h
	db 01h
	db 18h
	db 0ch
	db 00h
	db 19h
	db 0ah
	db 00h
	db 01h
	db 06h
	db 19h
	db 01h
	db 02h
	db 01h
	db 17h
	db 18h
	db 00h
	db 19h
	db 02h
	db 01h
	db 17h
	db 28h
	db 19h
	db 01h
	db 0feh

DB_0b43:
	db 01h

DB_0b44:
	db 01h
	db 3fh
	db 36h
	db 20h
	db 3ch
	db 29h
	db 11h
	db 36h
	db 3dh
	db 3fh
	db 1eh
	db 32h
	db 3ch
	db 00h
	db 00h
	db 00h
	db 01h
	db 02h
	db 02h
	db 03h
	db 04h
	db 04h
	db 05h
	db 06h
	db 06h
	db 07h
	db 08h
	db 08h
	db 09h
	db 09h
	db 0ah
	db 0bh
	db 0bh
	db 0ch
	db 0dh
	db 0eh
	db 0eh
	db 0fh
	db 10h
	db 10h
	db 11h
	db 12h
	db 12h
	db 13h
	db 13h
	db 14h
	db 15h
	db 15h
	db 16h
	db 17h
	db 17h
	db 18h
	db 18h
	db 19h
	db 1ah
	db 1bh
	db 1bh
	db 1ch
	db 1ch
	db 1dh
	db 1dh
	db 1eh
	db 1fh
	db 1fh
	db 20h
	db 20h
	db 21h
	db 21h
	db 22h
	db 23h
	db 23h
	db 24h
	db 24h
	db 25h
	db 25h
	db 26h
	db 26h
	db 27h
	db 28h
	db 28h
	db 29h
	db 29h
	db 29h
	db 2ah
	db 2bh
	db 2bh
	db 2ch
	db 2ch
	db 2dh
	db 2dh
	db 2dh
	db 2eh
	db 2fh
	db 2fh
	db 2fh
	db 30h
	db 30h
	db 31h
	db 32h
	db 32h
	db 32h
	db 33h
	db 33h
	db 34h
	db 34h
	db 35h
	db 35h
	db 35h
	db 36h
	db 36h
	db 37h
	db 37h
	db 38h
	db 38h
	db 38h
	db 38h
	db 39h
	db 39h
	db 3ah
	db 3ah
	db 3bh
	db 3bh
	db 3bh
	db 3ch
	db 3ch
	db 3dh
	db 3dh
	db 3dh
	db 3dh
	db 3eh
	db 3eh
	db 3eh
	db 3fh
	db 3fh
	db 40h
	db 40h
	db 40h
	db 41h
	db 41h
	db 41h
	db 42h
	db 42h
	db 42h
	db 42h
	db 43h
	db 43h
	db 43h
	db 44h
	db 44h
	db 44h
	db 45h
	db 45h
	db 45h
	db 46h
	db 46h
	db 46h
	db 46h
	db 47h
	db 47h
	db 47h
	db 48h
	db 48h
	db 48h
	db 48h
	db 49h
	db 49h
	db 49h
	db 49h
	db 4ah
	db 4ah
	db 4ah
	db 4ah
	db 4bh
	db 4bh
	db 4bh
	db 4ch
	db 4ch
	db 4dh
	db 4dh
	db 4dh
	db 4eh
	db 4eh
	db 4eh
	db 4fh
	db 4fh
	db 50h
	db 50h
	db 51h
	db 51h
	db 52h
	db 52h
	db 53h
	db 53h
	db 53h
	db 54h
	db 54h
	db 55h
	db 55h
	db 56h
	db 56h
	db 57h
	db 57h
	db 58h
	db 58h
	db 59h
	db 59h
	db 5ah
	db 5ah
	db 5bh
	db 5bh
	db 5bh
	db 5ch
	db 5dh
	db 5dh
	db 5eh
	db 5eh
	db 5fh
	db 5fh
	db 60h
	db 60h
	db 61h
	db 61h
	db 62h
	db 63h
	db 63h
	db 63h
	db 64h
	db 65h
	db 65h
	db 66h
	db 66h
	db 67h
	db 67h
	db 68h
	db 69h
	db 69h
	db 6ah
	db 6ah
	db 6bh
	db 6bh
	db 6ch
	db 6dh
	db 6dh
	db 6eh
	db 6eh
	db 6fh
	db 70h
	db 70h
	db 71h
	db 71h
	db 72h
	db 73h
	db 73h
	db 74h
	db 74h
	db 75h
	db 75h
	db 76h
	db 77h
	db 77h
	db 78h
	db 79h
	db 79h
	db 7ah
	db 7ah
	db 7bh
	db 7ch
	db 7ch
	db 7dh
	db 7eh
	db 7eh
	db 7fh
	db 7fh

DW_0c55:
	db 0dh
	db 05h
	db 14h
	db 03h
	db 14h
	db 0bh
	db 14h
	db 14h
	db 14h
	db 0ah
	db 14h
	db 1ch
	db 23h
	db 08h
	db 0fh
	db 02h
	db 23h
	db 2bh
	db 0fh
	db 14h
	db 26h
	db 03h
	db 0eh
	db 03h
	db 24h
	db 04h
	db 26h
	db 0bh
	db 26h
	db 02h
	db 15h
	db 03h
	db 24h
	db 03h
	db 14h
	db 04h
	db 26h
	db 04h
	db 24h
	db 05h
	db 14h
	db 01h
	db 24h
	db 02h
	db 0dh
	db 04h
	db 0bh
	db 06h
	db 24h
	db 06h
	db 0bh
	db 07h
	db 24h
	db 15h
	db 25h
	db 01h
	db 26h
	db 01h
	db 25h
	db 03h
	db 22h
	db 04h
	db 22h
	db 05h
	db 26h
	db 05h
	db 1eh
	db 07h
	db 22h
	db 07h
	db 1eh
	db 08h
	db 1eh
	db 0bh
	db 10h
	db 14h
	db 14h
	db 17h
	db 24h
	db 01h
	db 10h
	db 02h
	db 22h
	db 02h
	db 3ah
	db 02h
	db 12h
	db 03h
	db 12h
	db 05h
	db 14h
	db 05h
	db 22h
	db 06h
	db 26h
	db 07h
	db 12h
	db 08h
	db 0dh
	db 09h
	db 23h
	db 09h
	db 1eh
	db 0ah
	db 15h
	db 0bh
	db 14h
	db 0ch
	db 12h
	db 0dh
	db 12h
	db 0fh
	db 14h
	db 13h
	db 15h
	db 13h
	db 22h
	db 14h
	db 3bh
	db 14h
	db 23h
	db 15h
	db 12h
	db 16h
	db 22h
	db 16h
	db 23h
	db 16h
	db 25h
	db 16h
	db 37h
	db 18h
	db 1eh
	db 19h
	db 24h
	db 2ah

DB_0cdd:
	db 00h
	db 03h
	db 06h
	db 09h
	db 0ch
	db 10h
	db 13h
	db 16h
	db 19h
	db 1ch
	db 1fh
	db 22h
	db 25h
	db 28h
	db 2bh
	db 2eh
	db 31h
	db 33h
	db 36h
	db 39h
	db 3ch
	db 3fh
	db 41h
	db 44h
	db 47h
	db 49h
	db 4ch
	db 4eh
	db 51h
	db 53h
	db 55h
	db 58h
	db 5ah
	db 5ch
	db 5eh
	db 60h
	db 62h
	db 64h
	db 66h
	db 68h
	db 6ah
	db 6bh
	db 6dh
	db 6fh
	db 70h
	db 71h
	db 73h
	db 74h
	db 75h
	db 76h
	db 78h
	db 79h
	db 7ah
	db 7ah
	db 7bh
	db 7ch
	db 7dh
	db 7dh
	db 7eh
	db 7eh
	db 7eh
	db 7fh
	db 7fh
	db 7fh

DB_0d1d:
	db 7fh
	db 7fh
	db 7fh
	db 7fh
	db 7eh
	db 7eh
	db 7eh
	db 7dh
	db 7dh
	db 7ch
	db 7bh
	db 7ah
	db 7ah
	db 79h
	db 78h
	db 76h
	db 75h
	db 74h
	db 73h
	db 71h
	db 70h
	db 6fh
	db 6dh
	db 6bh
	db 6ah
	db 68h
	db 66h
	db 64h
	db 62h
	db 60h
	db 5eh
	db 5ch
	db 5ah
	db 58h
	db 55h
	db 53h
	db 51h
	db 4eh
	db 4ch
	db 49h
	db 47h
	db 44h
	db 41h
	db 3fh
	db 3ch
	db 39h
	db 36h
	db 33h
	db 31h
	db 2eh
	db 2bh
	db 28h
	db 25h
	db 22h
	db 1fh
	db 1ch
	db 19h
	db 16h
	db 13h
	db 10h
	db 0ch
	db 09h
	db 06h
	db 03h
	db 00h
	db 0fdh
	db 0fah
	db 0f7h
	db 0f4h
	db 0f0h
	db 0edh
	db 0eah
	db 0e7h
	db 0e4h
	db 0e1h
	db 0deh
	db 0dbh
	db 0d8h
	db 0d5h
	db 0d2h
	db 0cfh
	db 0cdh
	db 0cah
	db 0c7h
	db 0c4h
	db 0c1h
	db 0bfh
	db 0bch
	db 0b9h
	db 0b7h
	db 0b4h
	db 0b2h
	db 0afh
	db 0adh
	db 0abh
	db 0a8h
	db 0a6h
	db 0a4h
	db 0a2h
	db 0a0h
	db 9eh
	db 9ch
	db 9ah
	db 98h
	db 96h
	db 95h
	db 93h
	db 91h
	db 90h
	db 8fh
	db 8dh
	db 8ch
	db 8bh
	db 8ah
	db 88h
	db 87h
	db 86h
	db 86h
	db 85h
	db 84h
	db 83h
	db 83h
	db 82h
	db 82h
	db 82h
	db 81h
	db 81h
	db 81h
	db 81h
	db 81h
	db 81h
	db 81h
	db 82h
	db 82h
	db 82h
	db 83h
	db 83h
	db 84h
	db 85h
	db 86h
	db 86h
	db 87h
	db 88h
	db 8ah
	db 8bh
	db 8ch
	db 8dh
	db 8fh
	db 90h
	db 91h
	db 93h
	db 95h
	db 96h
	db 98h
	db 9ah
	db 9ch
	db 9eh
	db 0a0h
	db 0a2h
	db 0a4h
	db 0a6h
	db 0a8h
	db 0abh
	db 0adh
	db 0afh
	db 0b2h
	db 0b4h
	db 0b7h
	db 0b9h
	db 0bch
	db 0bfh
	db 0c1h
	db 0c4h
	db 0c7h
	db 0cah
	db 0cdh
	db 0cfh
	db 0d2h
	db 0d5h
	db 0d8h
	db 0dbh
	db 0deh
	db 0e1h
	db 0e4h
	db 0e7h
	db 0eah
	db 0edh
	db 0f0h
	db 0f4h
	db 0f7h
	db 0fah
	db 0fdh
	db 00h
	db 03h
	db 06h
	db 09h
	db 0ch
	db 10h
	db 13h
	db 16h
	db 19h
	db 1ch
	db 1fh
	db 22h
	db 25h
	db 28h
	db 2bh
	db 2eh
	db 31h
	db 33h
	db 36h
	db 39h
	db 3ch
	db 3fh
	db 41h
	db 44h
	db 47h
	db 49h
	db 4ch
	db 4eh
	db 51h
	db 53h
	db 55h
	db 58h
	db 5ah
	db 5ch
	db 5eh
	db 60h
	db 62h
	db 64h
	db 66h
	db 68h
	db 6ah
	db 6bh
	db 6dh
	db 6fh
	db 70h
	db 71h
	db 73h
	db 74h
	db 75h
	db 76h
	db 78h
	db 79h
	db 7ah
	db 7ah
	db 7bh
	db 7ch
	db 7dh
	db 7dh
	db 7eh
	db 7eh
	db 7eh
	db 7fh
	db 7fh
	db 7fh
	db 7fh
	db 7fh
	db 7fh
	db 27h
	db 21h
	db 24h
	db 24h
	db 18h
	db 21h
	db 30h
	db 42h
	db 12h
	db 1eh
	db 22h
	db 22h
	db 0ah
	db 1eh
	db 2dh
	db 3eh
	db 0eh
	db 10h
	db 13h
	db 13h
	db 0eh
	db 10h
	db 11h
	db 1ah
	db 1ch
	db 10h
	db 13h
	db 13h
	db 0eh
	db 10h
	db 11h
	db 1ah
	db 1bh
	db 0ah
	db 0ah
	db 0ah
	db 15h
	db 0ah
	db 01h
	db 3bh
	db 39h
	db 0bh
	db 0fh
	db 0bh
	db 0fh
	db 0bh
	db 04h
	db 34h
	db 0bh
	db 01h
	db 25h
	db 18h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 09h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 09h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 09h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 09h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 09h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 09h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 09h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 17h
	db 02h
	db 02h
	db 00h
	db 01h
	db 09h
	db 31h
	db 14h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 09h
	db 26h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 09h
	db 26h
	db 03h
	db 16h
	db 11h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 25h
	db 40h
	db 1dh
	db 12h
	db 01h
	db 05h
	db 0dh
	db 01h
	db 3ah
	db 12h
	db 15h
	db 20h
	db 01h
	db 05h
	db 0dh
	db 01h
	db 3ch
	db 0eh
	db 29h
	db 2fh
	db 01h
	db 05h
	db 0dh
	db 01h
	db 1ah
	db 1ch
	db 15h
	db 20h
	db 01h
	db 05h
	db 0dh
	db 01h
	db 3fh
	db 1bh
	db 1dh
	db 12h
	db 01h
	db 05h
	db 0dh
	db 01h
	db 41h
	db 38h
	db 16h
	db 11h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 43h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 08h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 08h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 08h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 08h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 08h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 08h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 08h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 08h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 08h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 08h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 08h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 05h
	db 02h
	db 00h
	db 01h
	db 08h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 17h
	db 02h
	db 02h
	db 00h
	db 01h
	db 17h
	db 16h
	db 32h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 00h
	db 07h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 00h
	db 07h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 00h
	db 07h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 00h
	db 07h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 00h
	db 07h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 00h
	db 07h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 00h
	db 07h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 00h
	db 07h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 00h
	db 07h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 00h
	db 07h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 00h
	db 07h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 00h
	db 07h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 01h
	db 00h
	db 04h
	db 02h
	db 00h
	db 01h
	db 00h
	db 07h
	db 06h
	db 03h
	db 00h
	db 01h
	db 00h
	db 0fh
	db 0bh
	db 04h
	db 02h
	db 00h
	db 0fh
	db 0bh
	db 28h
	db 18h
	db 03h
	db 00h
	db 01h
	db 00h
	db 0ah
	db 04h
	db 02h
	db 00h
	db 0ah
	db 2ah
	db 03h
	db 00h
	db 01h
	db 00h
	db 0ch
	db 02h
	db 02h
	db 00h
	db 0ch
	db 0ch
	db 14h
	db 03h
	db 00h
	db 01h
	db 00h
	db 0ch
	db 02h
	db 02h
	db 00h
	db 0ch
	db 0ch
	db 14h
	db 03h
	db 00h
	db 01h
	db 00h
	db 1fh
	db 35h
	db 02h
	db 00h
	db 1fh
	db 2eh
	db 2bh
	db 3dh
	db 19h
	db 2ch
	db 19h
	db 23h
	db 37h
	db 36h
	db 19h
	db 23h
	db 33h
	db 0ffh
	db 46h
	db 52h
	db 41h
	db 43h
	db 54h
	db 41h
	db 4ch
	db 53h
	db 21h
	db 24h
	db 4ch
	db 6fh
	db 61h
	db 64h
	db 69h
	db 6eh
	db 67h
	db 20h
	db 61h
	db 6eh
	db 64h
	db 20h
	db 64h
	db 65h
	db 63h
	db 72h
	db 75h
	db 6eh
	db 63h
	db 68h
	db 69h
	db 6eh
	db 67h
	db 20h
	db 46h
	db 52h
	db 41h
	db 43h
	db 54h
	db 41h
	db 4ch
	db 53h
	db 2ch
	db 20h
	db 70h
	db 6ch
	db 65h
	db 61h
	db 73h
	db 65h
	db 20h
	db 77h
	db 61h
	db 69h
	db 74h
	db 24h
	db 28h
	db 63h
	db 29h
	db 31h
	db 39h
	db 39h
	db 34h
	db 53h
	db 63h
	db 68h
	db 77h
	db 61h
	db 72h
	db 74h
	db 7ah
END start
