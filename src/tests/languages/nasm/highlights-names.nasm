; c
^^^ @comment.line
%include "a.inc"
^^^^^^^^ @keyword.control.import
         ^^^^^^^ @string.special.path
%define X 1
^^^^^^^ @keyword.directive
        ^ @constant
%macro foo 2
^^^^^^ @keyword.directive
       ^^^ @function.macro
           ^ @constant.numeric.integer
  mov eax, %1
           ^^ @variable.parameter
%endmacro
^^^^^^^^^ @keyword.directive
section .data
^^^^^^^ @keyword.directive
        ^^^^^ @namespace
  msg: db "hi", 0x0A
  ^^^ @label
     ^ @punctuation.delimiter
       ^^ @keyword.storage.type
          ^^^^ @string
                ^^^^ @constant.numeric.integer
  len equ $ - msg
      ^^^ @keyword.storage.type
          ^ @variable.builtin
            ^ @operator
global _start
^^^^^^ @keyword.directive
       ^^^^^^ @label
%if X
^^^ @keyword.control.conditional
%endif
^^^^^^ @keyword.control.conditional
_start:
^^^^^^ @label
  mov rax, [rbx + 4*rcx]
  ^^^ @keyword.operator
      ^^^ @variable.builtin
           ^ @punctuation.bracket
            ^^^ @variable.builtin
                ^ @operator
                  ^ @constant.numeric.integer
                       ^ @punctuation.bracket
  mov byte [rdi], 'a'
      ^^^^ @type.builtin
.loop:
^^^^^ @label
  jne .loop
  ^^^ @keyword.operator
      ^^^^^ @label
  call printf
       ^^^^^^ @function
  lock inc dword [rax]
  ^^^^ @keyword.storage.modifier
           ^^^^^ @type.builtin
