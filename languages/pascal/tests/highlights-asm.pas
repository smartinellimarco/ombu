function Add(A, B: Integer): Integer; assembler;
^^^^^^^^ @keyword.function
         ^^^ @function
             ^ @variable.parameter
                ^ @variable.parameter
                   ^^^^^^^ @type.builtin
                             ^^^^^^^ @type.builtin
                                      ^^^^^^^^^ @keyword.storage.modifier
asm
^^^ @keyword
{$ifdef CPUX64}
^^^^^^^^^^^^^^^ @keyword.directive
  .noframe
  ^^^^^^^^ @keyword.directive
  mov eax, dword ptr [rcx + 8 * rdx + TFoo.Bar] // a
  ^^^ @keyword.operator
      ^^^ @variable.builtin
           ^^^^^ @type.builtin
                 ^^^ @keyword.operator
                      ^^^ @variable.builtin
                          ^ @operator
                            ^ @constant.numeric.integer
                              ^ @operator
                                ^^^ @variable.builtin
                                    ^ @operator
                                      ^^^^ @variable
                                           ^^^ @variable
                                                ^^^^ @comment.line
{$else}
^^^^^^^ @keyword.directive
  mov eax, A
  ^^^ @keyword.operator
      ^^^ @variable.builtin
           ^ @variable.parameter
{$endif}
^^^^^^^^ @keyword.directive
@@loop:
^^^^^^ @label
  lock cmpxchg [edx], ecx
  ^^^^ @keyword.storage.modifier
       ^^^^^^^ @keyword.operator
                ^^^ @variable.builtin
                      ^^^ @variable.builtin
  jnz @@loop
  ^^^ @keyword.operator
      ^^^^^^ @label
  and eax, $FF; call Foo
  ^^^ @keyword.operator
      ^^^ @variable.builtin
           ^^^ @constant.numeric.integer
                ^^^^ @keyword.operator
                     ^^^ @function
  rep movsb
  ^^^ @keyword.storage.modifier
      ^^^^^ @keyword.operator
  db 0Fh, 'a'
  ^^ @keyword.storage.type
     ^^^ @constant.numeric.integer
          ^^^ @string
@end: ret
^^^^ @label
      ^^^ @keyword.operator
end;
^^^ @keyword
procedure Next;
^^^^^^^^^ @keyword.function
          ^^^^ @function
asm
^^^ @keyword
  movl $0x10, %eax
  ^^^^ @keyword.operator
       ^^^^^ @constant.numeric.integer
               ^^^ @variable.builtin
end;
^^^ @keyword
