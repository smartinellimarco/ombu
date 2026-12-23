/* SPDX-License-Identifier: MIT */
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @comment.block
#include <linux/linkage.h>
^^^^^^^^ @keyword.control.import
         ^^^^^^^^^^^^^^^^^ @string.special.path
#include "asm.h"
^^^^^^^^ @keyword.control.import
         ^^^^^^^ @string.special.path
#define LOAD(reg, at) ldr reg, [x0, at]
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^^^ @variable.parameter
                  ^^ @variable.parameter
                      ^^^ @keyword.operator
                          ^^^ @variable
                                ^^ @variable.builtin
                                    ^^ @variable
#if defined(CONFIG_X86) && SIZE > 4
^^^ @keyword.directive
    ^^^^^^^ @keyword.directive
            ^^^^^^^^^^ @constant
                        ^^ @operator
                           ^^^^ @constant
                                ^ @operator
                                  ^ @constant.numeric.integer
#endif
^^^^^^ @keyword.directive
    .section .rodata.str1.1, "aMS", @progbits, 1
    ^^^^^^^^ @keyword.directive
             ^^^^^^^^^^^^^^ @namespace
                             ^^^^^ @string
                                    ^^^^^^^^^ @attribute
                                               ^ @constant.numeric.integer
    .globl  main, other
    ^^^^^^ @keyword.directive
            ^^^^ @label
                  ^^^^^ @label
    .set    SIZE, 0x10
    ^^^^ @keyword.directive
            ^^^^ @constant
                  ^^^^ @constant.numeric.integer
    .macro  save from:req, to=8
    ^^^^^^ @keyword.directive
            ^^^^ @function.macro
                 ^^^^ @variable.parameter
                      ^^^ @keyword.storage.modifier
                           ^^ @variable.parameter
                             ^ @operator
                              ^ @constant.numeric.integer
    stp     \from, x1, [sp, #-16]!
    ^^^ @keyword.operator
            ^^^^^ @variable.parameter
                   ^^ @variable.builtin
                        ^^ @variable.builtin
                             ^ @operator
                              ^^ @constant.numeric.integer
                                 ^ @operator
    .endm
    ^^^^^ @keyword.directive
    .ifdef  FOO
    ^^^^^^ @keyword.control.conditional
            ^^^ @constant
    .rept   4
    ^^^^^ @keyword.control.repeat
            ^ @constant.numeric.integer
    .byte   1, 'a', 1.5
    ^^^^^ @keyword.directive
            ^ @constant.numeric.integer
               ^^^ @constant.character
                    ^^^ @constant.numeric.float
    .endr
    ^^^^^ @keyword.control.repeat
    .endif
    ^^^^^^ @keyword.control.conditional
message:
^^^^^^^ @label
    .asciz  "hi\n"
    ^^^^^^ @keyword.directive
            ^^^ @string
               ^^ @constant.character.escape
                 ^ @string
main:
^^^^ @label
    lock cmpxchg %rcx, (%rdi)
    ^^^^ @keyword.storage.modifier
         ^^^^^^^ @keyword.operator
                 ^^^^ @variable.builtin
                        ^^^^ @variable.builtin
    movq    $message, %rax
    ^^^^ @keyword.operator
             ^^^^^^^ @variable
                      ^^^^ @variable.builtin
    movl    $SIZE, 8(%rsp,%rax,4)
    ^^^^ @keyword.operator
             ^^^^ @constant
                   ^ @constant.numeric.integer
                     ^^^^ @variable.builtin
                          ^^^^ @variable.builtin
                               ^ @constant.numeric.integer
    mov     eax, dword ptr [rbx + 4*rcx]
    ^^^ @keyword.operator
            ^^^ @variable.builtin
                 ^^^^^ @type.builtin
                       ^^^ @keyword.operator
                            ^^^ @variable.builtin
                                ^ @operator
                                  ^ @constant.numeric.integer
                                   ^ @operator
                                    ^^^ @variable.builtin
    call    printf@PLT
    ^^^^ @keyword.operator
            ^^^^^^ @function
                  ^^^^ @attribute
    jne     1f
    ^^^ @keyword.operator
            ^^ @label
1:  adrp    x0, :got:message // one
^ @label
    ^^^^ @keyword.operator
            ^^ @variable.builtin
                ^^^^^ @attribute
                     ^^^^^^^ @variable
                             ^^^^^^ @comment.line
    bl      other
    ^^ @keyword.operator
            ^^^^^ @function
    cbz     w1, 1b
    ^^^ @keyword.operator
            ^^ @variable.builtin
                ^^ @label
    lui     a0, %hi(message)
    ^^^ @keyword.operator
            ^^ @variable.builtin
                ^^^ @attribute
                    ^^^^^^^ @variable
    li      $v0, 4
    ^^ @keyword.operator
             ^^ @variable.builtin
                 ^ @constant.numeric.integer
    beq     $t0, $zero, main
    ^^^ @keyword.operator
             ^^ @variable.builtin
                  ^^^^ @variable.builtin
                        ^^^^ @label
    ldmia   r0!, {r4-r7, lr}
    ^^^^^ @keyword.operator
            ^^ @variable.builtin
              ^ @operator
                  ^^ @variable.builtin
                    ^ @operator
                     ^^ @variable.builtin
                         ^^ @variable.builtin
    SAVE_ALL
    ^^^^^^^^ @function.macro
    ENTRY(main)
    ^^^^^ @function.macro
          ^^^^ @variable
    mov     r0, #SIZE @ two
    ^^^ @keyword.operator
            ^^ @variable.builtin
                 ^^^^ @constant
                      ^^^^^ @comment.line
    ret
    ^^^ @keyword.operator
