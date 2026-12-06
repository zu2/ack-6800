.define Mli, Mlix
.define Mlu, Mlux
.sect .zero
.sect .text
.sect .rom
.sect .data
.sect .bss

! Multiply modulo 65536; signed and unsigned results are identical.
! Mlix, Mlux: multiply AccAB by X.
! Mli, Mlu: multiply AccAB by ARTH.
! Stack entry points are in mli2.s.

.sect .text
Mlix:
Mlux:
	stx <ARTH
Mli:
Mlu:
	stab <ARTH+3
	staa <ARTH+2
	clrb
	clra
    	ldx #16
1:
	aslb
	rola
	rol ARTH+1
	rol ARTH
	bcc 2f
	addb <ARTH+3
	adca <ARTH+2
2:	dex
	bne 1b
	rts
