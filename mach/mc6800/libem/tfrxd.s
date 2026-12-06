.define TfrXD
.sect .zero
.sect .text
.sect .rom
.sect .data
.sect .bss

.sect .text
TfrXD:
	stx <TMP
	ldab <TMP+1
	ldaa <TMP
	rts
