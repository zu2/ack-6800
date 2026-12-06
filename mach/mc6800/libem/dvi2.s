.define Dvi2,Dvu2,Rmi2,Rmu2
.sect .zero
.sect .text
.sect .rom
.sect .data
.sect .bss
.sect .text

! AccAB is the divisor; the dividend is on the stack.
Dvi2:
	tsx
	bsr Store
	jsr Dvi
	bra Return
Dvu2:
	tsx
	bsr Store
	jsr Dvu
	bra Return
Rmi2:
	tsx
	bsr Store
	jsr Rmi
	bra Return
Rmu2:
	tsx
	bsr Store
	jsr Rmu
Return:
	tsx
	ldx 0,x
	ins
	ins
	ins
	ins
	jmp 0,x

Store:
	stab <ARTH+1
	staa <ARTH
	ldab 3,x
	ldaa 2,x
	rts
