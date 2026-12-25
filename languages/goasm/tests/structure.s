#include "textflag.h"

#define SYS_exit 60
^^^^^^^^^^^^^^^^^^^ @definition.macro
        ^^^^^^^^ @name
                 ^^ @parameter.around
                 ^^ @parameter.inside

// The size of a word
^^^^^^^^^^^^^^^^^^^^^ @comment.around
^^^^^^^^^^^^^^^^^^^^^ @comment.inside
#define LOAD(a, b) \
^ @definition.macro +2
^ @fold +2
        ^^^^ @name
	MOVQ a, AX; \
      ^ @parameter.around
      ^ @parameter.inside
         ^^ @parameter.around
         ^^ @parameter.inside
	MOVQ b, BX
      ^ @parameter.around
      ^ @parameter.inside
         ^^ @parameter.around
         ^^ @parameter.inside

DATA mask<>+0(SB)/8, $0x0f0f
     ^^^^^^^^^^^^^^ @parameter.around
     ^^^^^^^^^^^^^^ @parameter.inside
                     ^^^^^^^ @parameter.around
                     ^^^^^^^ @parameter.inside
GLOBL mask<>(SB), RODATA, $8
^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.constant
      ^^^^ @name
      ^^^^^^^^^^ @parameter.around
      ^^^^^^^^^^ @parameter.inside
                  ^^^^^^ @parameter.around
                  ^^^^^^ @parameter.inside
                          ^^ @parameter.around
                          ^^ @parameter.inside

/*
^ @comment.around +2
^ @comment.inside +2
^ @fold +2
 * func exit(code int32)
 */
TEXT runtime·exit(SB),NOSPLIT,$0-4
^ @definition.function +4
^ @fold +4
^ @function.around +4
     ^^^^^^^^^^^^ @name
     ^^^^^^^^^^^^^^^^ @parameter.around
     ^^^^^^^^^^^^^^^^ @parameter.inside
                      ^^^^^^^ @parameter.around
                      ^^^^^^^ @parameter.inside
                              ^^^^ @parameter.around
                              ^^^^ @parameter.inside
	MOVL	code+0(FP), DI
 ^ @function.inside +3
      ^^^^^^^^^^ @parameter.around
      ^^^^^^^^^^ @parameter.inside
                  ^^ @parameter.around
                  ^^ @parameter.inside
	MOVL	$SYS_exit, AX
      ^^^^^^^^^ @parameter.around
      ^^^^^^^^^ @parameter.inside
                 ^^ @parameter.around
                 ^^ @parameter.inside
	SYSCALL
	RET

// func loop()
^^^^^^^^^^^^^^ @comment.around
^^^^^^^^^^^^^^ @comment.inside
TEXT ·loop(SB), $0
^ @definition.function +8
^ @fold +8
^ @function.around +8
     ^^^^^ @name
     ^^^^^^^^^ @parameter.around
     ^^^^^^^^^ @parameter.inside
                ^^ @parameter.around
                ^^ @parameter.inside
	MOVQ	$10, CX
 ^ @function.inside +7
      ^^^ @parameter.around
      ^^^ @parameter.inside
           ^^ @parameter.around
           ^^ @parameter.inside
again:
	DECQ	CX
      ^^ @parameter.around
      ^^ @parameter.inside
	JNZ	again
     ^^^^^ @parameter.around
     ^^^^^ @parameter.inside
#ifdef GOOS_linux
       ^^^^^^^^^^ @parameter.around
       ^^^^^^^^^^ @parameter.inside
	NOP
#endif
	RET
