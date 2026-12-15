;#### M0

bits 32
org 0x4B2000

title:
	db	"AVR macro assembler %sm3%s (by digi_cs Dec 15 2026) build 30", 10
	db	"Copyright (c) 2026 by Cyborg Production Unit", 10, 10, 0

;#### M5

bits 32
org 0x4B1000

cave:
	mov	edx, [0x4A963C]
	sub	edx, [0x4AC3A4]
	mov	ecx, [0x4A9634]
	mov	eax, [0x4A9638]
	mov	ecx, [ecx + eax * 4]
	mov	ebx, [ecx + 4]

bk:
	cmp	edx, ebx
	jbe	done
	dec	edx
	mov	al, [edx]
	cmp	al, 0x20
	je	bk
	cmp	al, 0x09
	je	bk
	cmp	al, 0x30
	jb	bkp
	cmp	al, 0x39
	ja	bkp
bkd:
	cmp	edx, ebx
	jbe	done
	dec	edx
	mov	al, [edx]
	cmp	al, 0x30
	jb	bka
	cmp	al, 0x39
	jbe	bkd
bka:
	cmp	al, 0x40
	jne	done
	jmp	bk

bkp:
	cmp	al, 0x28
	jne	done
bks:
	cmp	edx, ebx
	jbe	done
	dec	edx
	mov	al, [edx]
	cmp	al, 0x20
	je	bks
	cmp	al, 0x09
	je	bks

	lea	esi, [edx - 6]
	cmp	esi, ebx
	jb	done
	xor	ecx, ecx
cmpk:
	mov	al, [esi + ecx]
	or	al, 0x20
	cmp	al, [kw + ecx]
	jne	done
	inc	ecx
	cmp	ecx, 7
	jb	cmpk
	cmp	esi, ebx
	je	fwd
	mov	al, [esi - 1]
	call	isid
	jc	done

fwd:
	mov	edi, [0x4A963C]
	mov	al, [0x4A9640]
fwl:
	cmp	al, 0x29
	je	chk
	cmp	al, 0x20
	je	fwn
	cmp	al, 0x09
	je	fwn
	cmp	al, 0x40
	jne	done
fwg:
	inc	edi
	mov	al, [edi]
	cmp	al, 0x30
	jb	fwl
	cmp	al, 0x39
	jbe	fwg
	jmp	fwl
fwn:
	inc	edi
	mov	al, [edi]
	jmp	fwl

chk:
	push	0x4AC500
	call	[0x4BF044]
	add	esp, 4
	mov	esi, 0x4AC500
	xor	edx, edx
ckl:
	mov	al, [esi]
	test	al, al
	jz	cke
	inc	esi
	cmp	al, 0x20
	je	ckl
	cmp	al, 0x09
	je	ckl
	mov	dh, 1
	cmp	dl, 2
	je	cki
	test	dl, dl
	jnz	ckd
	cmp	al, 0x40
	je	ckl
ckd:
	cmp	al, 0x30
	jb	ck2
	cmp	al, 0x39
	jbe	bad
ck2:
	call	isid
	jnc	bad
	mov	dl, 2
	jmp	ckl
cki:
	cmp	al, 0x2E
	jne	cki2
	mov	dl, 1
	jmp	ckl
cki2:
	call	isid
	jc	ckl
	jmp	bad
cke:
	test	dh, dh
	jz	done
	cmp	dl, 2
	je	done

bad:
	mov	esi, nm
	mov	edi, 0x4AC500
cpy:
	mov	al, [esi]
	mov	[edi], al
	inc	esi
	inc	edi
	test	al, al
	jnz	cpy

done:
	mov	eax, 0x4AC500
	pop	ebx
	pop	esi
	pop	edi
	pop	ebp
	ret

isid:
	cmp	al, 0x5F
	je	isy
	cmp	al, 0x30
	jb	isn
	cmp	al, 0x39
	jbe	isy
	push	eax
	or	al, 0x20
	cmp	al, 0x61
	jb	isn2
	cmp	al, 0x7A
	ja	isn2
	pop	eax
isy:
	stc
	ret
isn2:
	pop	eax
isn:
	clc
	ret

kw:
	db	'defined'
nm:
	db	'raz_dva_tr_chetire', 0

;#### M6

bits 32
org 0x4B3000

m6pass:
	push	0
	push	nm
	call	0x4BF000
	add	esp, 8
	ret

m6def:
	push	esi
	push	edi
	mov	esi, [esp + 12]

tl:
	mov	al, [esi]
	cmp	al, 0x20
	je	tl1
	cmp	al, 0x09
	jne	te
tl1:
	inc	esi
	jmp	tl

te:
	mov	edi, esi
te1:
	cmp	byte [edi], 0
	je	rt
	inc	edi
	jmp	te1

rt:
	cmp	edi, esi
	jbe	c7
	mov	al, [edi - 1]
	cmp	al, 0x20
	je	rt1
	cmp	al, 0x09
	jne	cla
rt1:
	dec	edi
	jmp	rt

cla:
	push	ebx
	xor	ebx, ebx
	mov	al, [esi]
	cmp	al, 0x22
	je	cq
	cmp	al, 0x2D
	je	cm
	cmp	al, 0x2B
	je	cpl

	call	isname
	jc	c1

	cmp	byte [edi - 1], 0x2B
	jne	cn
	push	edi
	dec	edi
pw:
	cmp	edi, esi
	jbe	pw1
	mov	al, [edi - 1]
	cmp	al, 0x20
	je	pw2
	cmp	al, 0x09
	jne	pw1
pw2:
	dec	edi
	jmp	pw
pw1:
	call	isname
	pop	edi
	jc	c2

cn:
	call	isnum
	jc	c4
	jmp	c7

cm:
	call	sk
	call	isname
	jc	c3
	call	isnum
	jnc	c7
	neg	ebx
	jmp	c4

cpl:
	call	sk
	call	isnum
	jc	c4
	jmp	c7

cq:
	lea	edx, [esi + 1]
cq1:
	cmp	edx, edi
	jae	c7
	mov	al, [edx]
	cmp	al, 0x5C
	je	cq2
	cmp	al, 0x22
	je	cq3
	inc	edx
	jmp	cq1
cq2:
	add	edx, 2
	jmp	cq1
cq3:
	inc	edx
	cmp	edx, edi
	jne	c7
	mov	eax, 5
	jmp	cst

c1:
	mov	eax, 1
	jmp	cst
c2:
	mov	eax, 2
	jmp	cst
c3:
	mov	eax, 3
	jmp	cst
c4:
	push	ebx
	push	dn
	call	0x4BF000
	add	esp, 8
	mov	eax, 4
	jmp	cst
c7:
	mov	eax, 7

cst:
	push	eax
	push	nm
	call	0x4BF000
	add	esp, 8
	pop	ebx
	pop	edi
	pop	esi
	ret

sk:
	inc	esi
	mov	al, [esi]
	cmp	al, 0x20
	je	sk
	cmp	al, 0x09
	je	sk
	ret

isname:
	mov	edx, esi
	cmp	edx, edi
	jae	no
inp:
	cmp	byte [edx], 0x40
	jne	ins
	inc	edx
	cmp	edx, edi
	jae	no
	jmp	inp
ins:
	mov	al, [edx]
	cmp	al, 0x30
	jb	in0
	cmp	al, 0x39
	jbe	no
in0:
	call	isid
	jnc	no
in1:
	inc	edx
	cmp	edx, edi
	jae	iny
	mov	al, [edx]
	cmp	al, 0x2E
	jne	in2
	inc	edx
	cmp	edx, edi
	jae	no
	jmp	ins
in2:
	call	isid
	jc	in1
	jmp	no
iny:
	stc
	ret

isnum:
	xor	ebx, ebx
	mov	edx, esi
	mov	ecx, edi
	sub	ecx, edx
	jbe	no

	cmp	byte [edx], 0x27
	je	chr

	cmp	byte [edx], 0x24
	jne	n0
	inc	edx
	jmp	hx

n0:
	cmp	byte [edx], 0x30
	jne	dc
	cmp	ecx, 3
	jb	dc
	mov	al, [edx + 1]
	or	al, 0x20
	cmp	al, 0x78
	je	n0x
	cmp	al, 0x62
	jne	dc
	add	edx, 2
	cmp	edx, edi
	jae	no
bn:
	movzx	eax, byte [edx]
	sub	eax, 0x30
	cmp	eax, 1
	ja	no
	shl	ebx, 1
	add	ebx, eax
	inc	edx
	cmp	edx, edi
	jb	bn
	stc
	ret

n0x:
	add	edx, 2
hx:
	cmp	edx, edi
	jae	no
hx1:
	call	hd
	jnc	no
	shl	ebx, 4
	add	ebx, eax
	inc	edx
	cmp	edx, edi
	jb	hx1
	stc
	ret

dc:
	movzx	eax, byte [edx]
	sub	eax, 0x30
	cmp	eax, 9
	ja	no
	imul	ebx, ebx, 10
	add	ebx, eax
	inc	edx
	cmp	edx, edi
	jb	dc
	stc
	ret

chr:
	inc	edx
	cmp	edx, edi
	jae	no
	movzx	ebx, byte [edx]
	cmp	bl, 0x27
	je	no
	inc	edx
	cmp	bl, 0x5C
	jne	cz

	cmp	edx, edi
	jae	no
	movzx	ebx, byte [edx]
	inc	edx
	cmp	bl, 0x78
	je	ex
	cmp	bl, 0x30
	jb	esq
	cmp	bl, 0x37
	ja	esq
	sub	ebx, 0x30
	mov	ecx, 2
eo:
	cmp	edx, edi
	jae	no
	movzx	eax, byte [edx]
	sub	eax, 0x30
	cmp	eax, 7
	ja	cz
	shl	ebx, 3
	add	ebx, eax
	inc	edx
	dec	ecx
	jnz	eo
	jmp	cz

ex:
	xor	ebx, ebx
	call	hd
	jnc	no
ex1:
	shl	ebx, 4
	add	ebx, eax
	inc	edx
	call	hd
	jc	ex1
	jmp	cz

esq:
	cmp	bl, 0x6E
	jne	es1
	mov	ebx, 10
	jmp	cz
es1:
	cmp	bl, 0x74
	jne	es2
	mov	ebx, 9
	jmp	cz
es2:
	cmp	bl, 0x72
	jne	es3
	mov	ebx, 13
	jmp	cz
es3:
	cmp	bl, 0x61
	jne	es4
	mov	ebx, 7
	jmp	cz
es4:
	cmp	bl, 0x62
	jne	es5
	mov	ebx, 8
	jmp	cz
es5:
	cmp	bl, 0x66
	jne	es6
	mov	ebx, 12
	jmp	cz
es6:
	cmp	bl, 0x76
	jne	cz
	mov	ebx, 11

cz:
	cmp	edx, edi
	jae	no
	cmp	byte [edx], 0x27
	jne	no
	inc	edx
	cmp	edx, edi
	jne	no
	stc
	ret

hd:
	cmp	edx, edi
	jae	hdn
	movzx	eax, byte [edx]
	sub	eax, 0x30
	cmp	eax, 9
	jbe	hdy
	movzx	eax, byte [edx]
	or	al, 0x20
	sub	eax, 0x61
	cmp	eax, 5
	ja	hdn
	add	eax, 10
hdy:
	stc
	ret
hdn:
	clc
	ret

no:
	clc
	ret

isid:
	cmp	al, 0x5F
	je	isy
	cmp	al, 0x30
	jb	isn
	cmp	al, 0x39
	jbe	isy
	or	al, 0x20
	cmp	al, 0x61
	jb	isn
	cmp	al, 0x7A
	ja	isn
isy:
	stc
	ret
isn:
	clc
	ret

nm:
	db	'TYPEOF', 0
dn:
	db	'DATAOF', 0

;#### M7

bits 32
org 0x4B4000

m7lex:
	mov	eax, [esp + 4]
	cmp	eax, 260
	jne	rt
	mov	ecx, [esp + 8]
	movsx	edx, word [0x49A9C0 + ecx * 2]
	cmp	edx, -106
	je	rt
	lea	ecx, [edx + 66]
	cmp	ecx, 0x251
	ja	rt
	cmp	word [0x49AD40 + ecx * 2], 66
	jne	rt
	lea	ecx, [edx + 5]
	cmp	ecx, 0x251
	ja	cv
	cmp	word [0x49AD40 + ecx * 2], 5
	je	rt

cv:
	push	ebx
	push	esi
	push	edi
	push	ebp
	sub	esp, 0x70
	mov	esi, [0x4A94E8]
	mov	esi, [esi + 4]

	xor	ecx, ecx
	mov	edx, -1
ln:
	mov	al, [esi + ecx]
	test	al, al
	jz	lne
	cmp	al, 0x2E
	jne	ln1
	mov	edx, ecx
ln1:
	inc	ecx
	jmp	ln
lne:
	cmp	ecx, 64
	ja	asis
	mov	[ esp + 0x6C ], edx
	cmp	edx, -1
	je	full

	lea	edi, [esi + edx + 1]
	push	edx
	push	edi
	call	0x4BF010
	add	esp, 4
	pop	edx
	cmp	eax, -1
	je	full
	mov	ebp, eax

	mov	ebx, esp
	mov	edi, esp
	push	esi
	mov	ecx, edx
	rep	movsb
	pop	esi
	mov	byte [edi], 0
	jmp	look

full:
	mov	ebx, esi
	xor	ebp, ebp

look:
	push	ebx
	call	0x4BF008
	add	esp, 4
	test	edx, edx
	jz	undef

	lea	edi, [esp + 0x44]
	push	edi
	push	ebp
	push	eax
	call	0x4BF018
	add	esp, 12
	mov	edi, eax

ou:
	push	edi
	call	[0x4AD318]
	add	esp, 4
	jmp	fin

undef:
	call	0x407600
	cmp	eax, 1
	jne	asis
	mov	ecx, [ esp + 0x6C ]
	cmp	ecx, -1
	je	err
	mov	edi, esp
	push	esi
	rep	movsb
	pop	esi
	mov	byte [ edi ], 0
	mov	eax, esp
	push	eax
	call	0x4BF008
	add	esp, 4
	test	edx, edx
	jnz	asis

err:
	push	esi
	push	fmtu
	push	dword [ 0x4A94F8 ]
	call	0x40B560
	add	esp, 12

asis:
	push	esi
	call	[0x4AD318]
	add	esp, 4

fin:
	mov	[0x4A94E8], eax
	mov	eax, 321
	add	esp, 0x70
	pop	ebp
	pop	edi
	pop	esi
	pop	ebx

rt:
	ret

fmtu:
	db	"Undefined symbol: %s", 0

;#### M8

bits 32
org 0x4B5000

m8a:
	jmp	m8a0
	times 0x1A - ( $ - $$ ) db 0x90

m8b:
	jmp	m8b0

m8a0:
	times 5 nop
	call	xs
	pushad
	push	ebp
	call	m8
	add	esp, 4
	test	eax, eax
	popad
	jnz	m8p
	mov	ecx, [0x4A9630]
	jmp	0x419B17

m8b0:
	times 5 nop
	call	xs
	pushad
	push	ebp
	call	m8
	add	esp, 4
	test	eax, eax
	popad
	jnz	m8p
	mov	eax, [0x4A9630]
	jmp	0x419FC0

m8p:
	mov	dword [0x4A964C], 0
	jmp	0x419B58

m8:
	push	ebp
	mov	ebp, esp
	sub	esp, 2152
	mov	edx, [ebp + 8]
	cmp	dword [edx + 4], 0x4BF075
	jne	go
	mov	ecx, [edx + 0x48]
	movsx	edx, word [0x49A9C0 + ecx * 2]
	cmp	edx, -106
	je	go
	lea	ecx, [edx + 66]
	cmp	ecx, 0x251
	ja	go
	cmp	word [0x49AD40 + ecx * 2], 66
	jne	go
	lea	ecx, [edx + 5]
	cmp	ecx, 0x251
	ja	r0
	cmp	word [0x49AD40 + ecx * 2], 5
	jne	r0

go:
	mov	esi, 0x4AA3A0
	mov	al, [esi]
	test	al, al
	jz	r0
	cmp	al, 0x2E
	je	r0

	xor	ecx, ecx
	mov	ebx, -1
	mov	edx, -1
sc:
	mov	al, [esi + ecx]
	test	al, al
	jz	se
	cmp	al, 0x2E
	jne	sc1
	cmp	ebx, -1
	jne	sc0
	mov	ebx, ecx
sc0:
	mov	edx, ecx
sc1:
	inc	ecx
	jmp	sc

se:
	cmp	ebx, -1
	je	r0
	cmp	ecx, 2047
	ja	r0
	mov	[ebp - 4], ecx
	mov	[ebp - 8], ebx
	mov	[ebp - 12], edx

	push	0x800
	push	0
	push	esi
	call	0x41AF60
	add	esp, 12
	test	eax, eax
	jnz	r0

	mov	eax, [ebp - 12]
	lea	edx, [esi + eax + 1]
	push	edx
	call	0x4BF010
	add	esp, 4
	mov	[ebp - 16], eax
	cmp	eax, -1
	je	sb

	mov	ecx, [ebp - 12]
	lea	edi, [ebp - 2152]
	push	esi
	rep	movsb
	pop	esi
	mov	byte [edi], 0
	lea	eax, [ebp - 2152]
	push	eax
	call	gv
	add	esp, 4
	test	edx, edx
	jz	sb

	lea	ecx, [ebp - 104]
	push	ecx
	push	dword [ebp - 16]
	push	eax
	call	0x4BF018
	add	esp, 12

	lea	edi, [ebp - 64]
	mov	byte [edi], 0x30
	mov	dl, 0x78
	test	dword [ebp - 16], 0x100
	jz	px
	mov	dl, 0x62
px:
	mov	[edi + 1], dl
	add	edi, 2
cp:
	mov	dl, [eax]
	mov	[edi], dl
	inc	eax
	inc	edi
	test	dl, dl
	jnz	cp

	lea	eax, [ebp - 64]
	call	0x417CC0
	mov	eax, 1
	jmp	rx

sb:
	mov	ecx, [ebp - 4]
	mov	eax, [ebp - 16]
	mov	edx, [ebp - 12]
	cmp	eax, -1
	je	sbz
	cmp	edx, [ebp - 8]
	jbe	sbz
	mov	ecx, edx
	jmp	sbc
sbz:
	mov	dword [ebp - 16], 0

sbc:
	mov	edx, [ebp - 8]
	inc	edx
	sub	ecx, edx
	jbe	r0
	lea	edi, [ebp - 2152]
	push	esi
	add	esi, edx
	rep	movsb
	pop	esi
	mov	byte [edi], 0
	lea	eax, [ebp - 2152]
	push	eax
	call	gv
	add	esp, 4
	test	edx, edx
	jz	r0

	lea	ecx, [ebp - 104]
	push	ecx
	push	dword [ebp - 16]
	push	eax
	call	0x4BF018
	add	esp, 12

	mov	edi, [ebp - 8]
	add	edi, esi
cp2:
	mov	dl, [eax]
	mov	[edi], dl
	inc	eax
	inc	edi
	test	dl, dl
	jnz	cp2

r0:
	xor	eax, eax

rx:
	mov	esp, ebp
	pop	ebp
	ret

gv:
	push	0x800
	push	0
	push	dword [esp + 12]
	call	0x41AF60
	add	esp, 12
	xor	edx, edx
	test	eax, eax
	jz	gvx
	mov	ecx, [eax + 8]
	cmp	ecx, 5
	je	gvy
	cmp	ecx, 6
	jne	gvx
gvy:
	mov	eax, [eax + 0x20]
	inc	edx
gvx:
	ret

xs:
	pushad
	call	xt
	cmp	eax, 2
	popad
	je	xs2
	ret

xs2:
	add	esp, 4

m8x:
	call	0x4175E0
	call	0x417CC0
	jmp	0x418C9C

xt:
	mov	edi, 0x4AA3A0
	xor	ecx, ecx
	xor	ebx, ebx
xl:
	mov	al, [edi + ecx]
	test	al, al
	jz	xl2
	cmp	al, 0x2E
	jne	xl1
	inc	ebx
xl1:
	inc	ecx
	jmp	xl

xl2:
	test	ecx, ecx
	jz	xn
	mov	esi, [0x4A963C]
	mov	dl, [0x4A9640]
	cmp	dl, 0x2E
	jne	xa
	cmp	byte [esi + 1], 0x40
	je	xg
	jmp	xn

xa:
	cmp	dl, 0x40
	jne	xn

xg:
	mov	[esi], dl

xc:
	cmp	ecx, 2040
	jae	xe
	mov	al, [esi]
	cmp	al, 0x40
	je	xk
	cmp	al, 0x2E
	je	xk
	cmp	al, 0x5F
	je	xk
	cmp	al, 0x30
	jb	xe
	cmp	al, 0x39
	jbe	xk
	cmp	al, 0x41
	jb	xe
	cmp	al, 0x5A
	jbe	xk
	cmp	al, 0x61
	jb	xe
	cmp	al, 0x7A
	ja	xe

xk:
	mov	[edi + ecx], al
	inc	ecx
	inc	esi
	jmp	xc

xe:
	mov	byte [edi + ecx], 0
	mov	al, [esi]
	mov	[0x4A9640], al
	mov	byte [esi], 0
	mov	[0x4A963C], esi
	mov	[0x4AC3A4], ecx

	mov	eax, 1
	xor	ecx, ecx
xp:
	mov	dl, [edi + ecx]
	test	dl, dl
	jz	xr
	inc	ecx
	cmp	dl, 0x40
	jne	xp
	mov	dl, [edi + ecx]
	cmp	dl, 0x30
	jb	xp
	cmp	dl, 0x39
	ja	xp
	cmp	dword [0x4A9630], 0x19
	jne	xr
	mov	eax, 2
xr:
	ret

xn:
	xor	eax, eax
	ret

;#### M11

bits 32
org 0x4B9000

	call	0x407600
	test	eax, eax
	jne	back
	mov	eax, txt
	call	0x417CC0

back:
	jmp	0x4127C0

txt:
	db	".exit", 10, 0

;#### M12

bits 32
org 0x4B6000

	call	0x407600
	cmp	eax, 1
	jne	all
	mov	dword [ 0x4ACFFC ], 1
	jmp	0x409C3D

all:
	call	0x4073A0
	test	eax, eax
	jle	l2
	call	0x407960
	jmp	all

l2:
	call	0x4183D0
	test	eax, eax
	je	l2
	jmp	0x41A30A

	times	0x80 - ( $ - $$ ) db 0

	cmp	dword [ 0x4ACFFC ], 1
	je	ex
	mov	dword [ esp + 4 ], 0x497558
	jmp	0x48BCED

ex:
	mov	dword [ esp + 4 ], txt
	jmp	0x48BCED

txt:
	db	10, "Exiting assembly", 10, 0

;#### M13

bits 32
org 0x4B7000

	call	0x407600
	test	eax, eax
	jne	r
	mov	eax, [ 0x4A9008 ]
	test	eax, eax
	je	r
	mov	eax, [ eax + 0x50 ]
	mov	eax, [ eax + 0x7C ]

r:
	ret

	times	0x20 - ( $ - $$ ) db 0x90

	push	edi
	push	ebp
	mov	eax, [ 0x4A9008 ]
	mov	eax, [ eax + 0x50 ]
	mov	edi, [ eax + 0x08 ]
	mov	ebp, [ eax + 0x10 ]
	mov	edx, [ eax + 0x14 ]
	mov	ecx, [ eax + 0x18 ]

next:
	cmp	edi, ecx
	je	nocyc
	mov	eax, [ edi ]
	test	eax, eax
	je	skip
	push	ecx
	push	edx
	push	eax
	push	ebx
	call	[ 0x4AD31C ]
	add	esp, 8
	pop	edx
	pop	ecx
	test	eax, eax
	je	cyc

skip:
	add	edi, 0x34
	cmp	edi, ebp
	jne	next
	add	edx, 4
	mov	edi, [ edx ]
	lea	ebp, [ edi + 0x1D4 ]
	jmp	next

nocyc:
	pop	ebp
	pop	edi
	call	0x407360
	cmp	eax, 256
	jg	deep
	jmp	0x417FB6

cyc:
	pop	ebp
	pop	edi
	mov	[ esp + 8 ], ebx
	mov	dword [ esp + 4 ], scyc
	jmp	fail

deep:
	mov	dword [ esp + 8 ], 256
	mov	dword [ esp + 4 ], sdeep

fail:
	mov	eax, [ 0x4A94F8 ]
	mov	[ esp ], eax
	call	0x40B560
	jmp	0x409C3D

scyc:
	db	"circular include '%s'", 0

sdeep:
	db	"too deeply nested include (%d)", 0

;#### M14

bits 32
org 0x4B8000

	mov	edx, [ ebp - 0x14 ]
	cmp	dword [ edx - 0x0C ], 1
	jbe	raw1
	push	edx
	call	warn
	add	esp, 4
	lea	ecx, [ ebp - 0x18 ]
	mov	[ ebp - 0x60 ], ecx
	mov	dword [ ebp - 0x58 ], 3
	mov	dword [ esp ], 1
	mov	dword [ esp + 4 ], 0x3F
	call	0x462820
	sub	esp, 8
	jmp	0x412057

raw1:
	lea	eax, [ ebp - 0x14 ]
	lea	ecx, [ ebp - 0x18 ]
	jmp	0x412045

	times	0x60 - ( $ - $$ ) db 0x90

	mov	edx, [ ebp - 0x14 ]
	cmp	dword [ edx - 0x0C ], 1
	jbe	raw2
	lea	ecx, [ ebp - 0x20 ]
	mov	[ ebp - 0x60 ], ecx
	mov	dword [ ebp - 0x58 ], 5
	mov	dword [ esp ], 1
	mov	dword [ esp + 4 ], 0x3F
	call	0x462820
	sub	esp, 8
	jmp	0x412219

raw2:
	lea	eax, [ ebp - 0x14 ]
	lea	ecx, [ ebp - 0x20 ]
	jmp	0x41227F

warn:
	call	0x407600
	test	eax, eax
	jne	wr
	mov	eax, [ 0x4A9008 ]
	test	eax, eax
	je	wr
	mov	eax, [ eax + 0x50 ]
	cmp	dword [ eax + 0x7C ], 0
	jne	wr
	sub	esp, 12
	mov	eax, [ 0x4A94F8 ]
	mov	[ esp ], eax
	mov	dword [ esp + 4 ], fmt
	mov	eax, [ esp + 16 ]
	mov	[ esp + 8 ], eax
	call	0x4099E0
	add	esp, 12

wr:
	ret

fmt:
	db	"macro parameter %s not passed", 0

;#### M16

bits 32
org 0x4BA000

ma:
	mov	byte [0x4ACFF8], 1
	mov	eax, [0x4AC3A4]
	jmp	0x418E0C
	times 0x20 - ( $ - $$ ) db 0x90

mb:
	je	mz
	mov	byte [0x4ACFF8], 0
	jmp	0x41A27A

mz:
	mov	eax, [0x4A94E8]
	mov	al, [eax]
	cmp	al, 0
	je	me
	cmp	al, 0x0A
	je	me
	cmp	al, 0x0D
	jne	md

me:
	cmp	byte [0x4ACFF8], 0
	je	md
	mov	byte [0x4ACFF8], 0
	jmp	0x41A27A

md:
	mov	byte [0x4ACFF8], 0
	jmp	0x418C32

;#### M17

bits 32
org 0x4BB000

tbl:
	dd	0x49EC3C, 0x10D
	dd	0x49EC40, 0x113
	dd	0x49EC45, 0x114
	dd	0x49EC4A, 0x115
	dd	0x49EC4F, 0x10E
	dd	0x49EC54, 0x11A
	dd	0x49EC5C, 0x10F
	dd	0x49EC5F, 0x110
	dd	0x49EC62, 0x111
	dd	0x49EC65, 0x112
	dd	0x49EC68, 0x116
	dd	0x49EC6C, 0x117
	dd	0x49EC72, 0x118
	dd	0x49EC76, 0x119
	dd	0x49EC7A, 0x11B
	dd	0x49EC7F, 0x122
	dd	0x49EC85, 0x123
	dd	0x49EC8A, 0x123
	dd	0x49EC93, 0x11C
	dd	0x49EC9C, 0x11D
	dd	0x49ECA1, 0x11E
	dd	0x49ECA9, 0x11F
	dd	0x49ECB0, 0x120
	dd	0x49ECB7, 0x124
	dd	0x49ECBF, 0x125
	dd	0x49ECC7, 0x126
	dd	0x49ECCD, 0x129
	dd	0x49ECD0, 0x12A
	dd	0x49ECD6, 0x12B
	dd	0x49ECDD, 0x12C
	dd	0x49ECE2, 0x12D
	dd	0x49ECE7, 0x12E
	dd	0x49ECED, 0x12F
	dd	0x49ECF5, 0x130
	dd	0x49ECFF, 0x131
	dd	swh, 0x129
	dd	sew, 0x12E
	dd	sbr, 0x130
	dd	sco, 0x130
	dd	0, 0

swh:
	db	'while', 0
sew:
	db	'endw', 0
sbr:
	db	'break', 0
sco:
	db	'continue', 0
ebo:
	db	'.break outside .while', 0
eco:
	db	'.continue outside .while', 0
ewm:
	db	'.while is only allowed inside a macro', 0
ewe:
	db	'.while without .endw', 0
eew:
	db	'.endw without .while', 0
eit:
	db	'too many .while iterations (limit %u)', 0
swl:
	db	'WHILE_LIMIT', 0
enn:
	db	'.while nesting too deep', 0

	align	16, db 0x90

m17d:
	push	ebx
	push	esi
	push	edi
	mov	esi, eax

	push	swh
	push	esi
	call	[0x4AD31C]
	add	esp, 8
	test	eax, eax
	jz	dw

	push	sew
	push	esi
	call	[0x4AD31C]
	add	esp, 8
	test	eax, eax
	jz	de

	push	sbr
	push	esi
	call	[0x4AD31C]
	add	esp, 8
	test	eax, eax
	jz	dbk

	push	sco
	push	esi
	call	[0x4AD31C]
	add	esp, 8
	test	eax, eax
	jz	dct

	mov	eax, esi
	pop	edi
	pop	esi
	pop	ebx
	jmp	0x417460

dw:
	mov	eax, [0x4A9630]
	sub	eax, 0x19
	cmp	eax, 3
	jbe	dw1
	push	ewm
	call	0x409C70
	add	esp, 4
	mov	eax, 0x129
	pop	edi
	pop	esi
	pop	ebx
	ret

dw1:
	sub	esp, 48
	call	lnp
	mov	eax, [eax]
	mov	[esp + 32], eax
	call	0x4BF020
	mov	[esp], eax
	mov	esi, edx
	mov	cl, [0x4A9640]
	mov	[edx], cl
	mov	[esp + 4], esi

	mov	edi, esi
dw2:
	mov	al, [edi]
	test	al, al
	jz	dw4
	cmp	al, 0x0A
	je	dw4
	inc	edi
	jmp	dw2

dw4:
	mov	ebx, esi
dw5:
	cmp	ebx, edi
	jae	dw6
	cmp	byte [ebx], 0x3B
	je	dw6
	inc	ebx
	jmp	dw5

dw6:
	mov	[esp + 8], ebx
	mov	eax, edi
	cmp	byte [edi], 0x0A
	jne	dw7
	inc	eax
dw7:
	mov	[esp + 12], eax
	call	gblk
	test	eax, eax
	jnz	dw8
	push	ewe
	call	0x409C70
	add	esp, 4
	add	esp, 48
	mov	eax, 0x129
	pop	edi
	pop	esi
	pop	ebx
	ret

dw8:
	mov	[esp + 16], eax
	mov	[esp + 20], edx

	mov	esi, [esp + 4]
	mov	ecx, [esp + 8]
	xor	edi, edi
	call	cpx
	mov	[esp + 28], eax
	mov	esi, [esp + 12]
	mov	ecx, [esp + 16]
	xor	edi, edi
	call	cpx
	add	eax, [esp + 28]
	add	eax, 32
	push	eax
	call	[0x4AD3E8]
	add	esp, 4
	mov	[esp + 24], eax
	mov	edi, eax

	mov	esi, shd
	call	cps
	mov	esi, [esp + 4]
	mov	ecx, [esp + 8]
	call	cpx
	mov	byte [edi], 0x0A
	inc	edi
	mov	esi, [esp + 12]
	mov	ecx, [esp + 16]
	call	cpx
	mov	esi, stl
	call	cps
	mov	byte [edi], 0
	mov	eax, edi
	sub	eax, [esp + 24]
	mov	[esp + 36], eax

	mov	esi, [esp + 12]
	mov	ecx, [esp + 16]
	mov	edx, [esp + 32]
	inc	edx
dwc:
	cmp	esi, ecx
	jae	dwd
	cmp	byte [esi], 0x0A
	jne	dwe
	inc	edx
dwe:
	inc	esi
	jmp	dwc
dwd:
	mov	[esp + 40], edx

	mov	eax, [esp]
	mov	edx, [esp + 20]
	call	0x4BF028

	mov	eax, [esp + 24]
	call	0x417CC0
	push	dword [esp + 24]
	call	[0x4AD3BC]
	add	esp, 4
	call	lnp
	mov	edx, [esp + 32]
	dec	edx
	mov	[eax], edx

	call	prg
	mov	eax, [0x4ACFF0]
	test	eax, eax
	jnz	dw9
	push	1024 * 40
	call	[0x4AD3E8]
	add	esp, 4
	mov	[0x4ACFF0], eax
	mov	dword [0x4ACFF4], 0
dw9:
	mov	ecx, [0x4ACFF4]
	cmp	ecx, 1024
	jb	dwa
	push	enn
	call	0x409C70
	add	esp, 4
	jmp	dwz

dwa:
	imul	ecx, ecx, 40
	lea	ebx, [eax + ecx]
	mov	eax, [0x4A9634]
	mov	edx, [0x4A9638]
	mov	eax, [eax + edx * 4]
	mov	[ebx], eax
	mov	[ebx + 4], edx
	mov	eax, [eax + 4]
	mov	[ebx + 8], eax
	mov	dword [ebx + 12], 0
	mov	eax, [0x4A9670]
	mov	[ebx + 16], eax
	mov	eax, [esp + 32]
	mov	[ebx + 20], eax
	mov	eax, [esp + 40]
	mov	[ebx + 24], eax
	mov	eax, [esp + 36]
	mov	[ebx + 28], eax
	push	swl
	call	0x4BF008
	add	esp, 4
	test	edx, edx
	jnz	dwl
	mov	eax, 65536
dwl:
	test	eax, eax
	jnz	dwm
	dec	eax
dwm:
	mov	[ebx + 32], eax
	inc	dword [0x4ACFF4]

dwz:
	add	esp, 48
	pop	edi
	pop	esi
	pop	ebx
	add	esp, 4
	jmp	0x418C9C

de:
	mov	eax, [0x4A9630]
	sub	eax, 0x19
	cmp	eax, 3
	ja	de2
	call	prg
	mov	ecx, [0x4ACFF4]
	test	ecx, ecx
	jz	de2
	dec	ecx
	imul	ecx, ecx, 40
	mov	ebx, [0x4ACFF0]
	add	ebx, ecx
	mov	edx, [0x4A9638]
	cmp	[ebx + 4], edx
	jne	de2
	mov	eax, [0x4A9634]
	mov	eax, [eax + edx * 4]
	cmp	[ebx], eax
	jne	de2
	inc	dword [ebx + 12]
	mov	eax, [ebx + 12]
	cmp	eax, [ebx + 32]
	jbe	de1
	push	dword [ebx + 32]
	push	eit
	call	0x409C70
	add	esp, 8
	jmp	de3

de1:
	mov	eax, [ebx]
	mov	edx, [ebx + 8]
	call	0x4BF028
	call	lnp
	mov	edx, [ebx + 20]
	dec	edx
	mov	[eax], edx
	jmp	de3

de2:
	push	eew
	call	0x409C70
	add	esp, 4

de3:
	mov	eax, 0x12E
	pop	edi
	pop	esi
	pop	ebx
	ret

dbk:
	mov	edi, 0
	jmp	dk0

dct:
	mov	edi, 1

dk0:
	mov	eax, [0x4A9630]
	sub	eax, 0x19
	cmp	eax, 3
	ja	dke
	call	prg
	mov	ecx, [0x4ACFF4]
	test	ecx, ecx
	jz	dke
	dec	ecx
	imul	ecx, ecx, 40
	mov	ebx, [0x4ACFF0]
	add	ebx, ecx
	mov	edx, [0x4A9638]
	cmp	[ebx + 4], edx
	jne	dke
	mov	eax, [0x4A9634]
	mov	eax, [eax + edx * 4]
	cmp	[ebx], eax
	jne	dke

	mov	esi, [0x4A9670]
	sub	esi, [ebx + 16]
	cmp	esi, 1
	jge	dk1
	mov	esi, 1
dk1:
	test	edi, edi
	jz	dk2
	inc	dword [ebx + 12]
	mov	eax, [ebx + 12]
	cmp	eax, [ebx + 32]
	jbe	dk3
	push	dword [ebx + 32]
	push	eit
	call	0x409C70
	add	esp, 8
	jmp	dk3

dk2:
	mov	eax, [ebx]
	mov	edx, [ebx + 8]
	add	edx, [ebx + 28]
	call	0x4BF028
	call	lnp
	mov	edx, [ebx + 24]
	dec	edx
	sub	edx, esi
	mov	[eax], edx
	jmp	dk4

dk3:
	mov	eax, [ebx]
	mov	edx, [ebx + 8]
	call	0x4BF028
	call	lnp
	mov	edx, [ebx + 20]
	sub	edx, 2
	sub	edx, esi
	mov	[eax], edx

dk4:
	lea	eax, [esi * 8 + 8]
	push	eax
	call	[0x4AD3E8]
	add	esp, 4
	mov	ebx, eax
	mov	edi, eax
	mov	byte [edi], 0x0A
	inc	edi
dk5:
	push	esi
	mov	esi, sen
	call	cps
	pop	esi
	dec	esi
	jnz	dk5
	mov	byte [edi], 0
	mov	eax, ebx
	call	0x417CC0
	push	ebx
	call	[0x4AD3BC]
	add	esp, 4
	pop	edi
	pop	esi
	pop	ebx
	add	esp, 4
	jmp	0x418C9C

dke:
	test	edi, edi
	jnz	dkc
	push	ebo
	jmp	dkf
dkc:
	push	eco
dkf:
	call	0x409C70
	add	esp, 4
	mov	eax, 0x130
	pop	edi
	pop	esi
	pop	ebx
	ret

prg:
	mov	ecx, [0x4ACFF4]
	test	ecx, ecx
	jz	prr
	dec	ecx
	imul	edx, ecx, 40
	mov	eax, [0x4ACFF0]
	add	eax, edx
	push	ebx
	push	esi
	mov	ebx, [eax]
	mov	edx, [0x4A9634]
	test	edx, edx
	jz	pr2
	mov	esi, [0x4A9638]
	cmp	ebx, [edx + esi * 4]
	je	pr4
pr2:
	mov	esi, [0x4A98A0]
	mov	edx, [0x4A98A4]
pr3:
	test	esi, esi
	jz	pr5
	dec	esi
	cmp	ebx, [edx + esi * 4]
	jne	pr3
pr4:
	mov	edx, [ebx + 4]
	cmp	edx, [eax + 8]
	jne	pr5
	pop	esi
	pop	ebx
prr:
	ret

pr5:
	pop	esi
	pop	ebx
	mov	[0x4ACFF4], ecx
	jmp	prg

lnp:
	mov	eax, [0x4A9008]
	mov	eax, [eax + 0x50]
	mov	edx, [eax + 0x18]
	cmp	edx, [eax + 8]
	je	ln1
	cmp	edx, [eax + 0x1C]
	je	ln2
ln3:
	sub	edx, 0x34
	lea	eax, [edx + 8]
	ret

ln1:
	lea	eax, [eax + 0x34]
	ret

ln2:
	mov	ecx, [eax + 0x24]
	mov	edx, [ecx - 4]
	add	edx, 0x1D4
	jmp	ln3

gblk:
	mov	esi, [esp + 16]
	xor	ebx, ebx
gb1:
	mov	edi, esi
gb2:
	mov	al, [esi]
	cmp	al, 0x20
	je	gb3
	cmp	al, 0x09
	jne	gb4
gb3:
	inc	esi
	jmp	gb2

gb4:
	test	al, al
	jz	gbn
	cmp	al, 0x2E
	jne	gbl
	lea	eax, [esi + 1]
	push	5
	push	swh
	push	eax
	call	[0x4AD320]
	add	esp, 12
	test	eax, eax
	jnz	gb5
	movzx	eax, byte [esi + 6]
	call	isid
	jc	gbl
	inc	ebx
	jmp	gbl

gb5:
	lea	eax, [esi + 1]
	push	4
	push	sew
	push	eax
	call	[0x4AD320]
	add	esp, 12
	test	eax, eax
	jnz	gbl
	movzx	eax, byte [esi + 5]
	call	isid
	jc	gbl
	test	ebx, ebx
	jz	gbf
	dec	ebx

gbl:
	mov	al, [esi]
	test	al, al
	jz	gbn
	inc	esi
	cmp	al, 0x0A
	jne	gbl
	jmp	gb1

gbf:
	mov	eax, edi
gbf1:
	mov	cl, [esi]
	test	cl, cl
	jz	gbf2
	cmp	cl, 0x0A
	je	gbf2
	inc	esi
	jmp	gbf1
gbf2:
	mov	edx, esi
	ret

gbn:
	xor	eax, eax
	ret

isid:
	cmp	al, 0x5F
	je	isy
	cmp	al, 0x30
	jb	isn
	cmp	al, 0x39
	jbe	isy
	or	al, 0x20
	cmp	al, 0x61
	jb	isn
	cmp	al, 0x7A
	ja	isn
isy:
	stc
	ret
isn:
	clc
	ret

cpx:
	push	ebx
	push	ebp
	sub	esp, 24
	mov	[esp], ecx
	xor	ebp, ebp

cx1:
	cmp	esi, [esp]
	jae	cxd
	mov	al, [esi]
	cmp	al, 0x40
	jne	cxp
	mov	bl, [esi + 1]
	sub	bl, 0x30
	cmp	bl, 9
	ja	cxp

	lea	ebx, [esp + 4]
	mov	byte [ebx], 0x40
	inc	ebx
	inc	esi
cx2:
	cmp	esi, [esp]
	jae	cx3
	mov	al, [esi]
	sub	al, 0x30
	cmp	al, 9
	ja	cx3
	mov	al, [esi]
	mov	[ebx], al
	inc	ebx
	inc	esi
	lea	eax, [esp + 18]
	cmp	ebx, eax
	jb	cx2
cx3:
	mov	byte [ebx], 0
	call	0x407400
	mov	ecx, eax
	mov	edx, 0x0D
	lea	eax, [esp + 4]
	push	0
	call	0x4174B0
	add	esp, 4
	test	eax, eax
	jz	cx1
	mov	edx, [eax + 0x20]
cx4:
	mov	al, [edx]
	test	al, al
	jz	cx1
	call	cxw
	inc	edx
	jmp	cx4

cxp:
	call	cxw
	inc	esi
	jmp	cx1

cxd:
	test	edi, edi
	jnz	cxe
	mov	eax, ebp
cxe:
	add	esp, 24
	pop	ebp
	pop	ebx
	ret

cxw:
	inc	ebp
	test	edi, edi
	jz	cxr
	mov	[edi], al
	inc	edi
cxr:
	ret

cps:
	mov	al, [esi]
	test	al, al
	jz	cpr
	mov	[edi], al
	inc	esi
	inc	edi
	jmp	cps

cpn:
	cmp	esi, ecx
	jae	cpr
	mov	al, [esi]
	mov	[edi], al
	inc	esi
	inc	edi
	jmp	cpn
cpr:
	ret

shd:
	db	0x0A, '.if ', 0
stl:
	db	'.endw', 0
sen:
	db	'.endif', 0x0A, 0

;#### M18

bits 32
org 0x4BC000

ns:
	pushad
	mov	esi, [0x4AC3A0]
	mov	eax, [0x4A9634]
	test	eax, eax
	jz	nsn
	mov	edx, [0x4A9638]
	mov	eax, [eax + edx * 4]
	test	eax, eax
	jz	nsn
	mov	ebx, [eax + 4]

	mov	edi, esi
nb:
	cmp	edi, ebx
	jbe	nf
	mov	al, [edi - 1]
	cmp	al, 0x0A
	je	nf
	cmp	al, 0x20
	je	nb1
	cmp	al, 0x09
	jne	nsn
nb1:
	dec	edi
	jmp	nb

nf:
	mov	edi, [0x4A963C]
	mov	al, [0x4A9640]
na:
	cmp	al, 0x20
	je	na1
	cmp	al, 0x09
	jne	nc
na1:
	inc	edi
	mov	al, [edi]
	jmp	na

nc:
	cmp	al, 0x3D
	jne	nsn
	cmp	byte [edi + 1], 0x3D
	je	nsn

	sub	esp, 512
	mov	edi, esp
	mov	esi, sst
nd1:
	mov	al, [esi]
	test	al, al
	jz	nd2
	mov	[edi], al
	inc	esi
	inc	edi
	jmp	nd1
nd2:
	mov	esi, 0x4AA3A0
	lea	ecx, [esp + 500]
nd3:
	cmp	edi, ecx
	jae	nd5
	mov	al, [esi]
	test	al, al
	jz	nd4
	mov	[edi], al
	inc	esi
	inc	edi
	jmp	nd3
nd4:
	mov	byte [edi], 0
	mov	eax, esp
	call	0x417CC0
	add	esp, 512
	popad
	add	esp, 4
	mov	dword [0x4A964C], 0
	jmp	0x419B58

nd5:
	add	esp, 512

nsn:
	popad
	ret

sst:
	db	'.set ', 0

;#### M19

bits 32
org 0x4BD000

hb:
	mov	eax, [0x4A94E8]
	cmp	byte [eax], 0x80
	jb	0x4BA033

	mov	byte [0x4ACFF8], 0
	jmp	0x41A27A

;#### M20

bits 32
org 0x4BE000

%macro emit 0
	mov	[ebp], al
	inc	ebp
%endmacro

sf:
	pushad
	cmp	dword [0x4AC3A4], 3
	jne	sfn
	mov	eax, [0x4AA3A0]
	or	eax, 0x00202020
	cmp	eax, 0x00727473
	jne	sfn

	mov	esi, [0x4A963C]
	mov	al, [0x4A9640]
	mov	[esi], al
sf1:
	mov	al, [esi]
	cmp	al, 0x20
	je	sf2
	cmp	al, 0x09
	jne	sf3
sf2:
	inc	esi
	jmp	sf1

sf3:
	cmp	al, 0x28
	jne	sfr
	inc	esi
	mov	edi, esi
	xor	ecx, ecx
	xor	edx, edx

sk:
	mov	al, [esi]
	test	al, al
	jz	sfr
	cmp	al, 0x0A
	je	sfr
	test	dl, dl
	jnz	sq

	cmp	al, 0x22
	je	sq0
	cmp	al, 0x27
	je	sq0
	cmp	al, 0x28
	jne	ss1
	inc	ecx
	jmp	sx
ss1:
	cmp	al, 0x29
	jne	sx
	test	ecx, ecx
	jz	sd
	dec	ecx
	jmp	sx

sq0:
	mov	dl, al
	jmp	sx

sq:
	cmp	al, 0x5C
	jne	sq1
	cmp	byte [esi + 1], 0
	je	sfr
	inc	esi
	jmp	sx
sq1:
	cmp	al, dl
	jne	sx
	xor	edx, edx

sx:
	inc	esi
	jmp	sk

sd:
	mov	ebx, esi
tm1:
	cmp	edi, ebx
	jae	tm2
	mov	al, [edi]
	cmp	al, 0x20
	je	tm3
	cmp	al, 0x09
	jne	tm2
tm3:
	inc	edi
	jmp	tm1
tm2:
	cmp	ebx, edi
	jbe	tm4
	mov	al, [ebx - 1]
	cmp	al, 0x20
	je	tm5
	cmp	al, 0x09
	jne	tm4
tm5:
	dec	ebx
	jmp	tm2

tm4:
	sub	esp, 1056
	mov	[esp + 1052], esi
	mov	ebp, esp
	mov	byte [ebp], 0x22
	inc	ebp

so:
	cmp	edi, ebx
	jae	se
	lea	eax, [esp + 1000]
	cmp	ebp, eax
	jae	se
	mov	al, [edi]
	cmp	al, 0x40
	jne	sc
	cmp	dword [0x4A9630], 0x19
	jne	sc

	lea	esi, [esp + 1024]
	mov	byte [esi], 0x40
	inc	esi
	lea	edx, [edi + 1]
sn:
	cmp	edx, ebx
	jae	sn2
	mov	al, [edx]
	cmp	al, 0x5F
	je	sn1
	cmp	al, 0x30
	jb	sn2
	cmp	al, 0x39
	jbe	sn1
	or	al, 0x20
	cmp	al, 0x61
	jb	sn2
	cmp	al, 0x7A
	ja	sn2
sn1:
	mov	al, [edx]
	mov	[esi], al
	inc	esi
	inc	edx
	lea	eax, [esp + 1044]
	cmp	esi, eax
	jb	sn
sn2:
	lea	eax, [esp + 1025]
	cmp	esi, eax
	je	sc0
	mov	byte [esi], 0
	mov	[esp + 1048], edx
	call	0x407400
	mov	ecx, eax
	mov	edx, 0x0D
	lea	eax, [esp + 1024]
	push	0
	call	0x4174B0
	add	esp, 4
	test	eax, eax
	jz	sc0
	mov	edx, [eax + 0x20]
	mov	edi, [esp + 1048]
sv:
	mov	al, [edx]
	test	al, al
	jz	so
	lea	ecx, [esp + 1000]
	cmp	ebp, ecx
	jae	se
	emit
	inc	edx
	jmp	sv

sc0:
	mov	al, [edi]
sc:
	emit
	inc	edi
	jmp	so

se:
	mov	byte [ebp], 0x22
	mov	byte [ebp + 1], 0
	call	0x4BF020
	mov	edx, [esp + 1052]
	inc	edx
	call	0x4BF028
	mov	eax, esp
	call	0x417CC0
	add	esp, 1056
	popad
	mov	dword [0x4A964C], 0
	jmp	0x418C32

sfr:
	mov	esi, [0x4A963C]
	mov	byte [esi], 0

sfn:
	popad
	jmp	0x419AE4

;#### MC

bits 32
org 0x4C1000

ap:
	pushad
	sub	esp, 0x300
	mov	ebp, esp

	mov	eax, [0x4A967C]
	mov	eax, [eax + 4]
	mov	[ebp + 0x10], eax
	mov	eax, [0x4A94F8]
	mov	eax, [eax + 0x64]
	mov	[ebp + 0x14], eax
	call	0x4073C0
	mov	[ebp + 0x18], eax
	call	0x407400
	mov	[ebp + 0x1C], eax
	mov	byte [ebp + 0x250], 0

	lea	eax, [ebp + 0x250]
	mov	[esp], eax
	mov	eax, [ebp + 0x10]
	mov	[esp + 4], eax
	mov	eax, [ebp + 0x14]
	mov	[esp + 8], eax
	call	0x410D10
	mov	esi, eax
	lea	edi, [ebp + 0x40]
	call	cpy

	mov	byte [ebp + 0x140], 0
	cmp	dword [ebp + 0x18], 0
	je	ap1
	lea	eax, [ebp + 0x250]
	mov	[esp], eax
	mov	eax, [ebp + 0x18]
	mov	[esp + 4], eax
	mov	eax, [ebp + 0x1C]
	mov	[esp + 8], eax
	call	0x410D10
	mov	esi, eax
	lea	edi, [ebp + 0x140]
	call	cpy

ap1:
	mov	eax, n02
	lea	edx, [ebp + 0x40]
	call	put
	mov	eax, n03
	lea	edx, [ebp + 0x140]
	call	put
	mov	eax, n04
	mov	edx, [ebp + 0x10]
	call	put
	mov	eax, n05
	mov	edx, [ebp + 0x18]
	test	edx, edx
	jnz	ap2
	lea	edx, [ebp + 0x250]
ap2:
	call	put

	mov	ebx, ncp
ap3:
	cmp	byte [ebx], 0
	je	ap6
	lea	esi, [ebp + 0x250]
	cmp	dword [ebp + 0x18], 0
	je	ap5
	mov	eax, ebx
	mov	ecx, [ebp + 0x1C]
	mov	edx, 0x0D
	push	0
	call	0x4174B0
	add	esp, 4
	test	eax, eax
	jz	ap5
	mov	esi, [eax + 0x20]
ap5:
	mov	eax, ebx
	mov	edx, esi
	call	put
	add	ebx, 4
	jmp	ap3

ap6:
	add	esp, 0x300
	popad
	jmp	0x418170

;_____________________________________________
cpy:

	mov	ecx, 250
cp1:
	mov	al, [esi]
	mov	[edi], al
	test	al, al
	jz	cp2
	inc	esi
	inc	edi
	dec	ecx
	jnz	cp1
	mov	byte [edi], 0
cp2:
	ret

;_____________________________________________
put:

	push	esi
	push	edi
	mov	esi, eax
	mov	edi, edx
	sub	esp, 16

	mov	[esp], esi
	mov	eax, [ebp + 0x10]
	mov	[esp + 4], eax
	mov	eax, [ebp + 0x14]
	mov	[esp + 8], eax
	call	0x410D10
	mov	esi, eax

	mov	[esp], edi
	call	0x4107A0
	mov	edi, eax

	mov	[esp], esi
	mov	dword [esp + 4], 0x0D
	mov	dword [esp + 8], 0x32C
	mov	[esp + 12], edi
	call	0x41B360

	add	esp, 16
	pop	edi
	pop	esi
	ret

n02:
	db	'@02', 0
n03:
	db	'@03', 0
n04:
	db	'@04', 0
n05:
	db	'@05', 0
ncp:
	db	'@00', 0, '@01', 0, '@06', 0, '@07', 0, '@08', 0, '@09', 0, 0

;#### M21

bits 32
org 0x4C2000

SWF	equ	0x4ACD00
SC	equ	0x4ACFEC
GB	equ	0x4ACE00
GXS	equ	0x4ACE04
GE	equ	0x4ACE08
GL	equ	0x4ACE0C
GN	equ	0x4ACE10
GT	equ	0x4ACE14
GC	equ	0x4ACE18
GK	equ	0x4ACE1C
GI	equ	0x4ACE20
IFD	equ	0x4A9670
PRG	equ	0x4BB66B
LNP	equ	0x4BB6C4
CPX	equ	0x4BB79A
M17D	equ	0x4BB230

	jmp	near mdn
	align	8, db 0x90
	jmp	near mds
	align	8, db 0x90
	jmp	near mde
	align	16, db 0x90

tbl:
	dd	0x49EC3C, 0x10D
	dd	0x49EC40, 0x113
	dd	0x49EC45, 0x114
	dd	0x49EC4A, 0x115
	dd	0x49EC4F, 0x10E
	dd	0x49EC54, 0x11A
	dd	0x49EC5C, 0x10F
	dd	0x49EC5F, 0x110
	dd	0x49EC62, 0x111
	dd	0x49EC65, 0x112
	dd	0x49EC68, 0x116
	dd	0x49EC6C, 0x117
	dd	0x49EC72, 0x118
	dd	0x49EC76, 0x119
	dd	0x49EC7A, 0x11B
	dd	0x49EC7F, 0x122
	dd	0x49EC85, 0x123
	dd	0x49EC8A, 0x123
	dd	0x49EC93, 0x11C
	dd	0x49EC9C, 0x11D
	dd	0x49ECA1, 0x11E
	dd	0x49ECA9, 0x11F
	dd	0x49ECB0, 0x120
	dd	0x49ECB7, 0x124
	dd	0x49ECBF, 0x125
	dd	0x49ECC7, 0x126
	dd	0x49ECCD, 0x129
	dd	0x49ECD0, 0x12A
	dd	0x49ECD6, 0x12B
	dd	0x49ECDD, 0x12C
	dd	0x49ECE2, 0x12D
	dd	0x49ECE7, 0x12E
	dd	0x49ECED, 0x12F
	dd	0x49ECF5, 0x130
	dd	0x49ECFF, 0x131
	dd	swh, 0x129
	dd	sew, 0x12E
	dd	sbr, 0x130
	dd	sco, 0x130
	dd	ssw, 0x129
	dd	ses, 0x12E
	dd	sca, 0x130
	dd	sdf, 0x130
	dd	0, 0

swh:
	db	'while', 0
sew:
	db	'endw', 0
sbr:
	db	'break', 0
sco:
	db	'continue', 0
ssw:
	db	'switch', 0
ses:
	db	'endsw', 0
sca:
	db	'case', 0
sdf:
	db	'default', 0
enn:
	db	'.switch nesting too deep', 0
eca:
	db	'.case outside .switch', 0
edf:
	db	'.default outside .switch', 0
ees:
	db	'.endsw without .switch', 0
ewe:
	db	'.switch without .endsw', 0
ecc:
	db	".case without ':'", 0
edc:
	db	".default without ':'", 0
t_sm:
	db	10, '.set ', 0
t_e0:
	db	' = 0', 0
t_e1:
	db	' = 1', 0
t_eq:
	db	' = ', 0
t_i0:
	db	10, '.if 0', 0
t_ei:
	db	10, '.endif', 0
t_if:
	db	10, '.if ', 0
t_c1:
	db	' == 0 && ( ', 0
t_c2:
	db	' || ', 0
t_c3:
	db	' == ( ', 0
t_c4:
	db	' ) )', 0
t_d0:
	db	' == 0', 0
t_sw:
	db	'SWITCH_', 0

	align	16, db 0x90

mdn:
	push	ebx
	push	esi
	push	edi
	push	ebp
	mov	esi, eax
	xor	ebp, ebp

	mov	edi, ssw
	call	nq
	jz	hsw
	mov	edi, sca
	call	nq
	jz	hca
	mov	edi, sdf
	call	nq
	jz	hdf
	mov	edi, ses
	call	nq
	jz	hes
	mov	edi, sbr
	call	nq
	jz	hbr

nm:
	mov	eax, esi
	pop	ebp
	pop	edi
	pop	esi
	pop	ebx
	jmp	M17D

mds:
	mov	ecx, [0x4A9630]
	sub	ecx, 0x0F
	cmp	ecx, 1
	ja	0x417460
	push	ebx
	push	esi
	push	edi
	push	ebp
	mov	esi, eax
	mov	ebp, 1

	mov	edi, sca
	call	nq
	jz	sk1
	mov	edi, sdf
	call	nq
	jz	sk2
	mov	edi, ses
	call	nq
	jz	sk3

ns:
	mov	eax, esi
	pop	ebp
	pop	edi
	pop	esi
	pop	ebx
	jmp	0x417460

sk1:
	call	skc
	jnz	ns
	call	0x417220
	jmp	hca

sk2:
	call	skc
	jnz	ns
	call	0x417220
	jmp	hdf

sk3:
	call	skc
	jnz	ns
	call	0x417220
	jmp	hes

hsw:
	call	gl
	call	pur
	mov	ecx, [SC]
	cmp	ecx, 16
	jb	sw1
	push	enn
	jmp	err

sw1:
	shl	ecx, 4
	lea	ebx, [SWF + ecx]
	mov	eax, [IFD]
	mov	[ebx], eax
	call	PRG
	mov	eax, [0x4ACFF4]
	mov	[ebx + 4], eax
	mov	dword [ebx + 8], 1
	inc	dword [SC]
	mov	eax, [SC]
	mov	[GI], eax

	call	el
	add	eax, 256
	call	alc
	mov	esi, t_sm
	call	ws
	mov	al, 'M'
	call	wv
	mov	esi, t_e0
	call	ws
	mov	esi, t_sm
	call	ws
	mov	al, 'D'
	call	wv
	mov	esi, t_e0
	call	ws
	mov	esi, t_sm
	call	ws
	mov	al, 'V'
	call	wv
	mov	esi, t_eq
	call	ws
	call	ce
	mov	esi, t_i0
	call	ws
	mov	dword [GC], 3
	jmp	fin

hca:
	call	gl
	call	pur
	test	ebx, ebx
	jnz	ca1
	push	eca
	jmp	err

ca1:
	call	ckc
	jz	ca2
	push	ecc
	jmp	err

ca2:
	call	pre
	call	wm1
	call	wek
	mov	esi, t_if
	call	ws
	mov	al, 'D'
	call	wv
	mov	esi, t_c1
	call	ws
	mov	al, 'M'
	call	wv
	mov	esi, t_c2
	call	ws
	mov	al, 'V'
	call	wv
	mov	esi, t_c3
	call	ws
	call	ce
	mov	esi, t_c4
	call	ws
	inc	dword [GC]
	jmp	fin

hdf:
	call	gl
	call	pur
	test	ebx, ebx
	jnz	df1
	push	edf
	jmp	err

df1:
	call	ckc
	jz	df2
	push	edc
	jmp	err

df2:
	call	pre
	call	wm1
	call	wek
	mov	esi, t_if
	call	ws
	mov	al, 'D'
	call	wv
	mov	esi, t_d0
	call	ws
	inc	dword [GC]
	jmp	fin

hes:
	call	gl
	call	pur
	test	ebx, ebx
	jnz	es1
	push	ees
	jmp	err

es1:
	call	pre
	call	wek
	dec	dword [SC]
	jmp	fin

hbr:
	call	pur
	test	ebx, ebx
	jz	nm
	call	PRG
	mov	eax, [0x4ACFF4]
	cmp	eax, [ebx + 4]
	jne	nm

	call	gl
	call	pur
	call	pre
	mov	esi, t_sm
	call	ws
	mov	al, 'D'
	call	wv
	mov	esi, t_e1
	call	ws
	inc	dword [GC]
	call	wek
	mov	ecx, [GK]

br1:
	test	ecx, ecx
	jz	fin
	push	ecx
	mov	esi, t_i0
	call	ws
	pop	ecx
	inc	dword [GC]
	dec	ecx
	jmp	br1

fin:
	mov	byte [edi], 0
	mov	eax, [GB]
	mov	edx, [GL]
	call	0x4BF028
	mov	eax, [GT]
	call	0x417CC0
	push	dword [GT]
	call	[0x4AD3BC]
	add	esp, 4
	call	LNP
	mov	edx, [GN]
	sub	edx, [GC]
	mov	[eax], edx

rst:
	pop	ebp
	pop	edi
	pop	esi
	pop	ebx
	add	esp, 4
	jmp	0x418C9C

err:
	call	0x409C70
	add	esp, 4
	mov	eax, [GB]
	mov	edx, [GL]
	call	0x4BF028
	jmp	rst

mde:
	movzx	eax, word [esp + 0x1C]
	mov	ecx, [SC]
	test	ecx, ecx
	jz	de1
	mov	edx, ecx
	shl	edx, 4
	cmp	[SWF + edx - 16], eax
	jl	de1

de2:
	test	ecx, ecx
	jz	de3
	mov	edx, ecx
	shl	edx, 4
	cmp	[SWF + edx - 16], eax
	jl	de3
	dec	ecx
	jmp	de2

de3:
	mov	[SC], ecx
	mov	dword [esp], ewe
	jmp	de4

de1:
	mov	dword [esp], 0x49C8D8

de4:
	call	0x409C70
	jmp	0x4185ED

nq:
	push	edi
	push	esi
	call	[0x4AD31C]
	add	esp, 8
	test	eax, eax
	ret

skc:
	call	pur
	test	ebx, ebx
	jz	sc1
	mov	eax, [ebx]
	inc	eax
	cmp	eax, [IFD]
	ret

sc1:
	or	eax, 1
	ret

ckc:
	mov	eax, [GE]

ck1:
	cmp	eax, [GXS]
	jbe	ck3
	mov	cl, [eax - 1]
	cmp	cl, 0x20
	je	ck2
	cmp	cl, 0x09
	je	ck2
	cmp	cl, 0x3A
	jne	ck3
	dec	eax
	mov	[GE], eax
	xor	eax, eax
	ret

ck2:
	dec	eax
	jmp	ck1

ck3:
	or	eax, 1
	ret

pur:
	mov	ecx, [SC]

pu1:
	xor	ebx, ebx
	test	ecx, ecx
	jz	pu2
	mov	ebx, ecx
	shl	ebx, 4
	lea	ebx, [SWF + ebx - 16]
	mov	eax, [ebx]
	cmp	eax, [IFD]
	jl	pu2
	dec	ecx
	jmp	pu1

pu2:
	mov	[SC], ecx
	ret

gl:
	call	LNP
	mov	eax, [eax]
	mov	[GN], eax
	call	0x4BF020
	mov	[GB], eax
	mov	cl, [0x4A9640]
	mov	[edx], cl
	mov	[GXS], edx
	mov	eax, edx

gl1:
	mov	cl, [eax]
	test	cl, cl
	jz	gl3
	cmp	cl, 0x0A
	je	gl3
	cmp	cl, 0x3B
	je	gl2
	cmp	cl, 0x0D
	je	gl2
	inc	eax
	jmp	gl1

gl2:
	mov	[GE], eax

gl4:
	mov	cl, [eax]
	test	cl, cl
	jz	gl5
	cmp	cl, 0x0A
	je	gl5
	inc	eax
	jmp	gl4

gl3:
	mov	[GE], eax

gl5:
	mov	[GL], eax
	ret

pre:
	mov	eax, [SC]
	mov	[GI], eax
	mov	eax, [IFD]
	sub	eax, [ebx]
	mov	[GK], eax
	mov	dword [GC], 0
	cmp	dword [ebx + 8], 0
	je	pe1
	mov	dword [ebx + 8], 0
	dec	dword [GN]

pe1:
	call	el
	mov	ecx, [GK]
	shl	ecx, 5
	add	eax, ecx
	add	eax, 256

alc:
	push	eax
	call	[0x4AD3E8]
	add	esp, 4
	mov	[GT], eax
	mov	edi, eax
	ret

el:
	mov	eax, [0x4A9630]
	sub	eax, 0x19
	cmp	eax, 3
	ja	el1
	push	esi
	push	edi
	mov	esi, [GXS]
	mov	ecx, [GE]
	xor	edi, edi
	call	CPX
	pop	edi
	pop	esi
	ret

el1:
	mov	eax, [GE]
	sub	eax, [GXS]
	ret

ce:
	mov	esi, [GXS]
	mov	ecx, [GE]
	mov	eax, [0x4A9630]
	sub	eax, 0x19
	cmp	eax, 3
	ja	ce1
	jmp	CPX

ce1:
	cmp	esi, ecx
	jae	ce2
	mov	al, [esi]
	mov	[edi], al
	inc	esi
	inc	edi
	jmp	ce1

ce2:
	ret

wm1:
	test	ebp, ebp
	jnz	wm2
	mov	esi, t_sm
	call	ws
	mov	al, 'M'
	call	wv
	mov	esi, t_e1
	call	ws
	inc	dword [GC]

wm2:
	ret

wek:
	mov	ecx, [GK]

wk1:
	test	ecx, ecx
	jz	wk2
	push	ecx
	mov	esi, t_ei
	call	ws
	pop	ecx
	inc	dword [GC]
	dec	ecx
	jmp	wk1

wk2:
	ret

wv:
	push	eax
	mov	esi, t_sw
	call	ws
	pop	eax
	mov	[edi], al
	inc	edi
	mov	eax, [GI]
	cmp	eax, 10
	jb	wv1
	mov	byte [edi], '1'
	inc	edi
	sub	eax, 10

wv1:
	add	al, '0'
	mov	[edi], al
	inc	edi
	ret

ws:
	mov	al, [esi]
	test	al, al
	jz	ws1
	mov	[edi], al
	inc	esi
	inc	edi
	jmp	ws

ws1:
	ret


;#### LIB

bits 32
org 0x4BF000

	jmp	near setvar
	align	8, db 0x90
	jmp	near getvar
	align	8, db 0x90
	jmp	near sfxvar
	align	8, db 0x90
	jmp	near fmtvar
	align	8, db 0x90
	jmp	near getpos
	align	8, db 0x90
	jmp	near setpos
	align	8, db 0x90
	times	2 * 8 db 0xC3

vpass:
	dd	none
vdef:
	dd	none
vlex:
	dd	none
vrd:
	dd	none
vwr:
	dd	none
	times	3 dd none

	align	0x20, db 0x90
hpass:
	call	0x40C510
	call	[vpass]
	ret

	align	0x10, db 0x90
hlex:
	call	0x418960
	push	dword [esp + 0x40]
	push	eax
	call	[vlex]
	add	esp, 8
	ret

	align	0x10, db 0x90
hrd:
	pushad
	mov	eax, esp
	push	dword [eax + 44]
	push	dword [eax + 40]
	push	dword [eax + 36]
	call	[vrd]
	add	esp, 12
	popad
	sub	esp, 0x1C
	mov	eax, [0x4A9008]
	jmp	0x41AF68

	align	0x10, db 0x90
hwr:
	pushad
	mov	eax, esp
	push	dword [eax + 44]
	push	dword [eax + 40]
	push	dword [eax + 36]
	call	[vwr]
	add	esp, 12
	popad
	push	esi
	push	ebx
	sub	esp, 0x34
	jmp	0x40B8B5

	align	0x10, db 0x90

setvar:
	push	ebx
	push	0x804
	push	0
	push	dword [esp + 16]
	call	0x41B360
	add	esp, 12
	mov	ebx, eax
	test	eax, eax
	jz	sx

	mov	ecx, [0x4A94F8]
	push	dword [esp + 12]
	push	6
	push	eax
	call	0x40B8B0
	mov	eax, ebx

sx:
	pop	ebx
	ret

getvar:
	push	0x800
	push	0
	push	dword [esp + 12]
	call	0x41AF60
	add	esp, 12
	test	eax, eax
	jz	gn
	cmp	dword [eax + 8], 0
	je	gn
	mov	eax, [eax + 0x20]
	mov	edx, 1
	ret

gn:
	xor	eax, eax
	xor	edx, edx
	ret

sfxvar:
	mov	edx, [esp + 4]
	mov	al, [edx]
	or	al, 0x20
	cmp	al, 0x68
	jne	sfb
	mov	al, [edx + 1]
	or	al, 0x20
	cmp	al, 0x65
	jne	sfn
	mov	al, [edx + 2]
	or	al, 0x20
	cmp	al, 0x78
	jne	sfn
	xor	eax, eax
	jmp	sfw
sfb:
	cmp	al, 0x62
	jne	sfn
	mov	al, [edx + 1]
	or	al, 0x20
	cmp	al, 0x69
	jne	sfn
	mov	al, [edx + 2]
	or	al, 0x20
	cmp	al, 0x6E
	jne	sfn
	mov	eax, 0x100

sfw:
	add	edx, 3
	cmp	byte [edx], 0x38
	je	sf8
	cmp	word [edx], 0x3631
	je	sf16
	cmp	word [edx], 0x3233
	je	sf32
	jmp	sfn
sf8:
	or	eax, 8
	inc	edx
	jmp	sfz
sf16:
	or	eax, 16
	add	edx, 2
	jmp	sfz
sf32:
	or	eax, 32
	add	edx, 2
sfz:
	cmp	byte [edx], 0x30
	jne	sfe
	or	eax, 0x200
	inc	edx
sfe:
	cmp	byte [edx], 0
	jne	sfn
	ret
sfn:
	mov	eax, -1
	ret

fmtvar:
	push	ebx
	push	edi
	mov	eax, [esp + 12]
	mov	ebx, [esp + 16]
	mov	edi, [esp + 20]
	test	ebx, ebx
	jnz	fmf

	add	edi, 39
	mov	byte [edi], 0
	mov	ecx, 10
fmd:
	xor	edx, edx
	div	ecx
	add	dl, 0x30
	dec	edi
	mov	[edi], dl
	test	eax, eax
	jnz	fmd
	jmp	fmo

fmf:
	push	esi
	mov	esi, edi
	mov	ecx, ebx
	and	ecx, 0xFF
	mov	edx, ecx
	mov	ecx, 32
	sub	ecx, edx
	shl	eax, cl
	test	ebx, 0x100
	jnz	fmb

	mov	ecx, edx
	shr	ecx, 2
fmh:
	rol	eax, 4
	mov	edx, eax
	and	edx, 0x0F
	cmp	edx, 9
	jbe	fmh1
	add	edx, 7
fmh1:
	add	edx, 0x30
	mov	[edi], dl
	inc	edi
	dec	ecx
	jnz	fmh
	jmp	fmt0

fmb:
	mov	ecx, edx
fmb1:
	rol	eax, 1
	mov	edx, eax
	and	edx, 1
	add	edx, 0x30
	mov	[edi], dl
	inc	edi
	dec	ecx
	jnz	fmb1

fmt0:
	mov	byte [edi], 0
	mov	edi, esi
	pop	esi
	test	ebx, 0x200
	jnz	fmo
fmz:
	cmp	byte [edi], 0x30
	jne	fmo
	cmp	byte [edi + 1], 0
	je	fmo
	inc	edi
	jmp	fmz

fmo:
	mov	eax, edi
	pop	edi
	pop	ebx
	ret

getpos:
	mov	eax, [0x4A9634]
	test	eax, eax
	jz	gp1
	mov	edx, [0x4A9638]
	mov	eax, [eax + edx * 4]
gp1:
	mov	edx, [0x4A963C]
	ret

setpos:
	push	ebx
	mov	ebx, [0x4A9634]
	test	ebx, ebx
	jz	sp0
	mov	ecx, [0x4A9638]
	cmp	eax, [ebx + ecx * 4]
	jne	sp0
	mov	ebx, [0x4A963C]
	mov	cl, [0x4A9640]
	mov	[ebx], cl
	mov	cl, [edx]
	mov	[0x4A9640], cl
	mov	byte [edx], 0
	mov	[0x4A963C], edx
	mov	eax, 1
	pop	ebx
	ret

sp0:
	xor	eax, eax
	pop	ebx
	ret

none:
	ret

