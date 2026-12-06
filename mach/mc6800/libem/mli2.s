.define Mli2,Mlu2
.sect .zero
.sect .text
.sect .rom
.sect .data
.sect .bss

.sect .text
! Multiply AccAB by the word on the stack.
Mli2:
Mlu2:
	stab <ARTH+1
	staa <ARTH
	tsx
	ldx 0,x
	stx <TMP
	ins
	ins
	pula
	pulb
	bsr Mlu
	ldx <TMP
	jmp 0,x
