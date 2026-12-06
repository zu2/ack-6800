.define Dvi, Dvu, Div16x16
.define Rmu
.sect .zero
.sect .text
.sect .rom
.sect .data
.sect .bss
.sect .text

! AccAB is the dividend; ARTH holds the divisor.

Dvi:
	stab <ARTH+3	! store dividend
	staa <ARTH+2
DviSub:
	ldaa <ARTH
	staa <SIGN
	bpl 1f
	nega
	neg ARTH+1
	sbca #0
	staa <ARTH
1:
	ldaa <ARTH+2
	bpl 2f
	nega
	neg ARTH+3
	sbca #0
	staa <ARTH+2
	com SIGN
2:
	bsr Div16x16
	ldab <ARTH+3
	ldaa <ARTH+2
	tst SIGN
	bpl 3f
	nega
	negb
	sbca #0
3:
	rts
!	
Dvu:
	stab <ARTH+3	! store dividend
	staa <ARTH+2
DvuSub:
	bsr Div16x16
	ldab <ARTH+3
	ldaa <ARTH+2
	rts
!
Rmu:
	stab <ARTH+3	! store dividend
	staa <ARTH+2
RmuSub:
!
Div16x16:
	ldx #16		! loop counter
	clra
	clrb		! carry is also cleared
8:
	rol ARTH+3	! shift divient
	rol ARTH+2
	rolb
	rola
	subb <ARTH+1	! divisor
	sbca <ARTH
	bcc 9f
	addb <ARTH+1
	adca <ARTH	! C must 1
9:
	dex		! quotient bit will be added to ARTH+3 at next loop.
	bne 8b
	rol ARTH+3	! Shift to get the remaining quotient 1 bit
	rol ARTH+2
	com ARTH+3
	com ARTH+2
	rts
!
