#include "textflag.h"

// func a()
TEXT ·a(SB), NOSPLIT, $0
	MOVQ	AX, BX
	// b
	ADDQ	CX, BX
loop:
	DECQ	BX
#ifdef GOARCH_amd64
	JNZ	loop
#endif
	RET

DATA c<>+0(SB)/8, $1
GLOBL c<>(SB), RODATA, $8

TEXT ·d(SB), NOSPLIT, $0
	RET
