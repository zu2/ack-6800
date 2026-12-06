.define Ret8,Lfr8
.sect .zero
.sect .text
.sect .rom
.sect .data
.sect .bss

.sect .text
! Copy the eight-byte result from the stack into the return area.
Ret8:
	ldx	#RETURN
1:	pula
	staa	0,x
	inx
	cpx	#RETURN+8
	bne	1b
	bra	Ret0

! Save the helper's return address before pushing the result.
Lfr8:
	tsx
	ldx	0,x
	stx	<TMP
	ins
	ins
	ldx	#RETURN+8
1:	dex
	ldaa	0,x
	psha
	cpx	#RETURN
	bne	1b
	ldx	<TMP
	jmp	0,x
