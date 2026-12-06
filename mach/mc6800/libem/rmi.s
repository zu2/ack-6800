.define Rmi
.sect .zero
.sect .text
.sect .rom
.sect .data
.sect .bss
.sect .text

! AccAB is the dividend; ARTH holds the divisor.
Rmi:
	stab <ARTH+3	! store dividend
	staa <ARTH+2
RmiSub:
	ldaa <ARTH
	bpl 1f
	nega
	neg ARTH+1
	sbca #0
	staa <ARTH
1:
	ldaa <ARTH+2
	staa <SIGN
	bpl 2f
	nega
	neg ARTH+3
	sbca #0
	staa <ARTH+2
2:
	jsr Div16x16
	tst SIGN
	bpl 3f
	nega
	negb
	sbca #0
3:
	rts
