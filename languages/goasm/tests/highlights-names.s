#include "textflag.h"
^^^^^^^^ @keyword.control.import
         ^^^^^^^^^^^^ @string.special.path

#define STACK 0x20
^^^^^^^ @keyword.directive
        ^^^^^ @constant
              ^^^^ @constant.numeric.integer
#define ADD2(x, y) \
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^ @variable.parameter
	ADDQ x, AX; ADDQ y, BX
 ^^^^ @keyword.operator
      ^ @variable
         ^^ @variable.builtin
             ^^^^ @keyword.operator
                  ^ @variable
                     ^^ @variable.builtin

TEXT runtime·save<ABIInternal>(SB), NOSPLIT|NOFRAME, $STACK-8
^^^^ @keyword.directive
     ^^^^^^^^^^^^ @function
                  ^^^^^^^^^^^ @attribute
                               ^^ @variable.builtin
                                    ^^^^^^^ @constant
                                           ^ @operator
                                            ^^^^^^^ @constant
                                                      ^^^^^ @constant
                                                           ^ @operator
                                                            ^ @constant.numeric.integer
	MOVQ	name+0(FP), AX // the first
 ^^^^ @keyword.operator
      ^^^^ @variable.parameter
          ^ @operator
           ^ @constant.numeric.integer
             ^^ @variable.builtin
                  ^^ @variable.builtin
                     ^^^^^^^^^^^^ @comment.line
	MOVQ	$-1.5e3, X0
 ^^^^ @keyword.operator
       ^ @operator
        ^^^^^ @constant.numeric.float
               ^^ @variable.builtin
	LEAQ	8(SP)(CX*4), R11
 ^^^^ @keyword.operator
      ^ @constant.numeric.integer
        ^^ @variable.builtin
            ^^ @variable.builtin
              ^ @operator
               ^ @constant.numeric.integer
                   ^^^ @variable.builtin
	ADD2(CX, $'a')
 ^^^^ @function.macro
      ^^ @variable.builtin
           ^^^ @constant.character
	get_tls(CX)
 ^^^^^^^ @function.macro
         ^^ @variable.builtin
	CALL	runtime·gcWriteBarrier1<>(SB)
 ^^^^ @keyword.operator
      ^^^^^^^^^^^^^^^^^^^^^^^ @function
                                ^^ @variable.builtin
	MOVQ	$runtime·main(SB), DX
 ^^^^ @keyword.operator
       ^^^^^^^^^^^^ @function
                    ^^ @variable.builtin
                         ^^ @variable.builtin
	JMP	done
 ^^^ @keyword.operator
     ^^^^ @label
	MOVD.P	R1<<2, 8(RSP)
 ^^^^ @keyword.operator
     ^^ @attribute
        ^^ @variable.builtin
          ^^ @operator
            ^ @constant.numeric.integer
               ^ @constant.numeric.integer
                 ^^^ @variable.builtin
	VLD1	(R0), [V0.B16, V1.B16]
 ^^^^ @keyword.operator
       ^^ @variable.builtin
             ^^ @variable.builtin
               ^^^^ @attribute
                     ^^ @variable.builtin
                       ^^^^ @attribute
	STP	(R3, ZR), 16(R4)
 ^^^ @keyword.operator
      ^^ @variable.builtin
          ^^ @variable.builtin
               ^^ @constant.numeric.integer
                  ^^ @variable.builtin
	MOVW	R1@>7, g
 ^^^^ @keyword.operator
      ^^ @variable.builtin
        ^^ @operator
          ^ @constant.numeric.integer
             ^ @variable.builtin
	SAVE_REGS
 ^^^^^^^^^ @function.macro
	PCALIGN	$16
 ^^^^^^^ @keyword.operator
          ^^ @constant.numeric.integer
done:	RET
^^^^ @label
      ^^^ @keyword.operator

DATA text<>+0(SB)/8, $"a\x00b\n"
^^^^ @keyword.directive
     ^^^^ @constant
           ^ @operator
            ^ @constant.numeric.integer
              ^^ @variable.builtin
                 ^ @operator
                  ^ @constant.numeric.integer
                      ^^ @string
                        ^^^^ @constant.character.escape
                            ^ @string
                             ^^ @constant.character.escape
                               ^ @string
#define a_ptr R1
#define b(off) (off + 32)(a_ptr)
