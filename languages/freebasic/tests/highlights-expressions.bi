#include once "a.bi"
^^^^^^^^ @keyword.control.import
         ^^^^ @keyword.control.import
              ^^^^^^ @string.special.path
#define PI 3.14
^^^^^^^ @keyword.directive
        ^^ @constant
           ^^^^ @constant.numeric.float
#define ADD(a, b...) ((a) + b)
^^^^^^^ @keyword.directive
        ^^^ @function.macro
            ^ @variable.parameter
               ^ @variable.parameter
                ^^^ @operator
                       ^ @variable
                          ^ @operator
                            ^ @variable
#macro LOOP3(x)
^^^^^^ @keyword.directive
       ^^^^^ @function.macro
             ^ @variable.parameter
	for i as integer = 1 to 3
 ^^^ @keyword.control.repeat
     ^ @variable
       ^^ @keyword.storage.type
          ^^^^^^^ @type.builtin
                  ^ @operator
                    ^ @constant.numeric.integer
                      ^^ @keyword.control.repeat
                         ^ @constant.numeric.integer
		x##i = #x
  ^^^^ @variable
       ^ @operator
         ^ @operator
          ^ @variable
	next
 ^^^^ @keyword.control.repeat
#endmacro
^^^^^^^^^ @keyword.directive
#if defined(__FB_WIN32__) andalso __FB_VERSION__ >= "1.0"
^^^ @keyword.directive
    ^^^^^^^ @function.builtin
            ^^^^^^^^^^^^ @variable.builtin
                          ^^^^^^^ @keyword.operator
                                  ^^^^^^^^^^^^^^ @variable.builtin
                                                 ^^ @operator
                                                    ^^^^^ @string
#lang "fb"
^^^^^ @keyword.directive
      ^^^^ @string
#endif
^^^^^^ @keyword.directive
a->b[1].c(2)->d = @e : *f = -1 : *cast(integer ptr, g) = 1
^ @variable
 ^^ @operator
   ^ @variable.other.member
     ^ @constant.numeric.integer
        ^ @function.method
          ^ @constant.numeric.integer
            ^^ @operator
              ^ @variable.other.member
                ^ @operator
                  ^ @operator
                   ^ @variable
                       ^ @operator
                        ^ @variable
                          ^ @operator
                            ^ @operator
                             ^ @constant.numeric.integer
                                 ^ @operator
                                  ^^^^ @function.builtin
                                       ^^^^^^^ @type.builtin
                                               ^^^ @keyword.storage.modifier
                                                    ^ @variable
                                                       ^ @operator
                                                         ^ @constant.numeric.integer
h += 1 : h shl= 2 : h andalso= not i
^ @variable
  ^^ @operator
     ^ @constant.numeric.integer
         ^ @variable
           ^^^^ @operator
                ^ @constant.numeric.integer
                    ^ @variable
                      ^^^^^^^^ @operator
                               ^^^ @keyword.operator
                                   ^ @variable
j = iif(k <> 0, cptr(any ptr, l), type<foo>(1, 2))
^ @variable
  ^ @operator
    ^^^ @function.builtin
        ^ @variable
          ^^ @operator
             ^ @constant.numeric.integer
                ^^^^ @function.builtin
                     ^^^ @type.builtin
                         ^^^ @keyword.storage.modifier
                              ^ @variable
                                  ^^^^ @keyword.operator
                                       ^^^ @type
                                            ^ @constant.numeric.integer
                                               ^ @constant.numeric.integer
m = &hFFul + 1.5f + 2e-3 + &b101 + 5ll mod 3
^ @variable
  ^ @operator
    ^^^^^^ @constant.numeric.integer
           ^ @operator
             ^^^^ @constant.numeric.float
                  ^ @operator
                    ^^^^ @constant.numeric.float
                         ^ @operator
                           ^^^^^ @constant.numeric.integer
                                 ^ @operator
                                   ^^^ @constant.numeric.integer
                                       ^^^ @keyword.operator
                                           ^ @constant.numeric.integer
n = !"a\n\65\u1234" & $"b\n" & wstr("c")
^ @variable
  ^ @operator
    ^^^ @string
       ^^^^^^^^^^^ @constant.character.escape
                  ^ @string
                    ^ @operator
                      ^^^^^^ @string
                             ^ @operator
                               ^^^^ @function.builtin
                                    ^^^ @string
with o
^^^^ @keyword
     ^ @variable
	.p = .q + ..r
  ^ @variable.other.member
    ^ @operator
       ^ @variable.other.member
         ^ @operator
           ^^ @operator
             ^ @variable
end with
^^^^^^^^ @keyword
asm mov eax, 1
^^^ @keyword
    ^^^ @keyword.operator
        ^^^ @variable.builtin
             ^ @constant.numeric.integer
if a = 0 then b: c else print "d"; e, using "#"; f
^^ @keyword.control.conditional
   ^ @variable
     ^ @operator
       ^ @constant.numeric.integer
         ^^^^ @keyword.control.conditional
              ^ @function
                 ^ @function
                   ^^^^ @keyword.control.conditional
                        ^^^^^ @function.builtin
                              ^^^ @string
                                   ^ @variable
                                      ^^^^^ @function.builtin
                                            ^^^ @string
                                                 ^ @variable
for i as long = 1 to 10 step -1 : continue for : next i
^^^ @keyword.control.repeat
    ^ @variable
      ^^ @keyword.storage.type
         ^^^^ @type.builtin
              ^ @operator
                ^ @constant.numeric.integer
                  ^^ @keyword.control.repeat
                     ^^ @constant.numeric.integer
                        ^^^^ @keyword.control.repeat
                             ^ @operator
                              ^ @constant.numeric.integer
                                  ^^^^^^^^^ @keyword.control
                                           ^^^ @keyword.control.repeat
                                                 ^^^^ @keyword.control.repeat
                                                      ^ @variable
do while a : exit do : loop until b
^^ @keyword.control.repeat
   ^^^^^ @keyword.control.repeat
         ^ @variable
             ^^^^^ @keyword.control
                  ^^ @keyword.control.repeat
                       ^^^^ @keyword.control.repeat
                            ^^^^^ @keyword.control.repeat
                                  ^ @variable
delete[] p
^^^^^^ @keyword.operator
         ^ @variable
open "a" for input encoding "utf8" as #1
^^^^ @keyword
     ^^^ @string
         ^^^ @keyword
             ^^^^^ @keyword
                   ^^^^^^^^ @keyword
                            ^^^^^^ @string
                                   ^^ @keyword
                                      ^ @operator
                                       ^ @constant.numeric.integer
if open(a for binary as #f) then return
^^ @keyword.control.conditional
   ^^^^ @keyword
        ^ @variable
          ^^^ @keyword
              ^^^^^^ @keyword
                     ^^ @keyword
                        ^ @operator
                         ^ @variable
                            ^^^^ @keyword.control.conditional
                                 ^^^^^^ @keyword.control.return
line (1, 2)-step(3, 4), 5, bf
^^^^ @function.builtin
      ^ @constant.numeric.integer
         ^ @constant.numeric.integer
           ^ @operator
            ^^^^ @keyword
                 ^ @constant.numeric.integer
                    ^ @constant.numeric.integer
                        ^ @constant.numeric.integer
                           ^^ @variable
on error goto s
^^ @keyword.control.exception
   ^^^^^ @variable
         ^^^^ @keyword.control
              ^ @label
s: print /' in ' the ' middle '/ 1 ' end
^ @label
   ^^^^^ @function.builtin
         ^^^^^^^^^^^^^^^^^^^^^^^ @comment.block
                                 ^ @constant.numeric.integer
                                   ^^^^^ @comment.line
function = threadcall t(1)
^^^^^^^^ @keyword.function
         ^ @operator
           ^^^^^^^^^^ @keyword.operator
                      ^ @function
                        ^ @constant.numeric.integer
