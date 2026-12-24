type cxx as long alias "long"
^^^^ @keyword.storage.type
     ^^^ @type
         ^^ @keyword.storage.type
            ^^^^ @type.builtin
                 ^^^^^ @keyword.storage.modifier
                       ^^^^^^ @string
type foo.bar extends object field = 1
^^^^ @keyword.storage.type
     ^^^ @namespace
         ^^^ @type
             ^^^^^^^ @keyword.storage.modifier
                     ^^^^^^ @type
                            ^^^^^ @keyword.storage.modifier
                                  ^ @operator
                                    ^ @constant.numeric.integer
	union
 ^^^^^ @keyword.storage.type
		type as integer
  ^^^^ @variable.other.member
       ^^ @keyword.storage.type
          ^^^^^^^ @type.builtin
		shared:3 as ubyte
  ^^^^^^ @variable.other.member
         ^ @constant.numeric.integer
           ^^ @keyword.storage.type
              ^^^^^ @type.builtin
	end union
 ^^^^^^^^^ @keyword.storage.type
	as const zstring ptr a, b(0 to 3)
 ^^ @keyword.storage.type
    ^^^^^ @keyword.storage.type
          ^^^^^^^ @type.builtin
                  ^^^ @keyword.storage.modifier
                      ^ @variable.other.member
                         ^ @variable.other.member
                           ^ @constant.numeric.integer
                             ^^ @keyword.operator
                                ^ @constant.numeric.integer
	static as integer c
 ^^^^^^ @keyword.storage.type
        ^^ @keyword.storage.type
           ^^^^^^^ @type.builtin
                   ^ @variable
	declare constructor (byref rhs as const foo)
 ^^^^^^^ @keyword.function
         ^^^^^^^^^^^ @keyword.function
                      ^^^^^ @keyword.storage.modifier
                            ^^^ @variable.parameter
                                ^^ @keyword.storage.type
                                   ^^^^^ @keyword.storage.type
                                         ^^^ @type
	declare virtual function d cdecl alias "e" (byval as any ptr, f as integer = 5, ...) byref as string * 10
 ^^^^^^^ @keyword.function
         ^^^^^^^ @keyword.storage.modifier
                 ^^^^^^^^ @keyword.function
                          ^ @function
                            ^^^^^ @keyword.storage.modifier
                                  ^^^^^^ @keyword.storage.modifier
                                        ^^^ @string
                                             ^^^^^ @keyword.storage.modifier
                                                   ^^ @keyword.storage.type
                                                      ^^^ @type.builtin
                                                          ^^^ @keyword.storage.modifier
                                                               ^ @variable.parameter
                                                                 ^^ @keyword.storage.type
                                                                    ^^^^^^^ @type.builtin
                                                                            ^ @operator
                                                                              ^ @constant.numeric.integer
                                                                                 ^^^ @operator
                                                                                      ^^^^^ @keyword.storage.modifier
                                                                                            ^^ @keyword.storage.type
                                                                                               ^^^^^^ @type.builtin
                                                                                                      ^ @operator
                                                                                                        ^^ @constant.numeric.integer
protected:
^^^^^^^^^ @keyword.storage.modifier
	declare operator cast() as string
 ^^^^^^^ @keyword.function
         ^^^^^^^^ @keyword.function
                  ^^^^ @function.method
                         ^^ @keyword.storage.type
                            ^^^^^^ @type.builtin
end type
^^^^^^^^ @keyword.storage.type
operator + (byref lhs as foo, byref rhs as foo) as foo
^^^^^^^^ @keyword.function
         ^ @operator
            ^^^^^ @keyword.storage.modifier
                  ^^^ @variable.parameter
                      ^^ @keyword.storage.type
                         ^^^ @type
                              ^^^^^ @keyword.storage.modifier
                                    ^^^ @variable.parameter
                                        ^^ @keyword.storage.type
                                           ^^^ @type
                                                ^^ @keyword.storage.type
                                                   ^^^ @type
	operator = lhs + 1
 ^^^^^^^^ @keyword.function
          ^ @operator
            ^^^ @variable.parameter
                ^ @operator
                  ^ @constant.numeric.integer
end operator
^^^^^^^^^^^^ @keyword.function
constructor foo(byref rhs as const foo)
^^^^^^^^^^^ @keyword.function
            ^^^ @type
                ^^^^^ @keyword.storage.modifier
                      ^^^ @variable.parameter
                          ^^ @keyword.storage.type
                             ^^^^^ @keyword.storage.type
                                   ^^^ @type
	this.a = rhs.a : base.b(1)
 ^^^^ @variable.builtin
      ^ @variable.other.member
        ^ @operator
          ^^^ @variable.parameter
              ^ @variable.other.member
                  ^^^^ @variable.builtin
                       ^ @function.method
                         ^ @constant.numeric.integer
end constructor
^^^^^^^^^^^^^^^ @keyword.function
private sub foo.move STDCALL (PASSED x as integer) export
^^^^^^^ @keyword.storage.modifier
        ^^^ @keyword.function
            ^^^ @type
                ^^^^ @function.method
                     ^^^^^^^ @keyword.storage.modifier
                              ^^^^^^ @keyword.storage.modifier
                                     ^ @variable.parameter
                                       ^^ @keyword.storage.type
                                          ^^^^^^^ @type.builtin
                                                   ^^^^^^ @keyword.storage.modifier
end sub
^^^^^^^ @keyword.function
enum colors explicit
^^^^ @keyword.storage.type
     ^^^^^^ @type.enum
            ^^^^^^^^ @keyword.storage.modifier
	red = 1, green
 ^^^ @type.enum.variant
     ^ @operator
       ^ @constant.numeric.integer
          ^^^^^ @type.enum.variant
	blue
 ^^^^ @type.enum.variant
end enum
^^^^^^^^ @keyword.storage.type
extern "C"
^^^^^^ @keyword
       ^^^ @string
	extern import g alias "h" as integer
 ^^^^^^ @keyword
        ^^^^^^ @keyword.storage.modifier
               ^ @variable
                 ^^^^^ @keyword.storage.modifier
                       ^^^ @string
                           ^^ @keyword.storage.type
                              ^^^^^^^ @type.builtin
	extern DLL i as integer
 ^^^^^^ @keyword
        ^^^ @keyword.storage.modifier
            ^ @variable
              ^^ @keyword.storage.type
                 ^^^^^^^ @type.builtin
end extern
^^^^^^^^^^ @keyword
namespace n.m
^^^^^^^^^ @keyword
          ^ @namespace
            ^ @namespace
using a.b
^^^^^ @keyword.control.import
      ^ @namespace
        ^ @namespace
end namespace
^^^^^^^^^^^^^ @keyword
dim shared as sub(byval x as integer) j(any), k = any
^^^ @keyword.storage.type
    ^^^^^^ @keyword.storage.modifier
           ^^ @keyword.storage.type
              ^^^ @keyword.function
                  ^^^^^ @keyword.storage.modifier
                        ^ @variable.parameter
                          ^^ @keyword.storage.type
                             ^^^^^^^ @type.builtin
                                      ^ @variable
                                        ^^^ @type.builtin
                                              ^ @variable
                                                ^ @operator
                                                  ^^^ @type.builtin
dim as integer<32> l = 1, m(1 to 2) = {1, 2}
^^^ @keyword.storage.type
    ^^ @keyword.storage.type
       ^^^^^^^ @type.builtin
               ^^ @constant.numeric.integer
                   ^ @variable
                     ^ @operator
                       ^ @constant.numeric.integer
                          ^ @variable
                            ^ @constant.numeric.integer
                              ^^ @keyword.operator
                                 ^ @constant.numeric.integer
                                    ^ @operator
                                       ^ @constant.numeric.integer
                                          ^ @constant.numeric.integer
dim byref as foo o = *p
^^^ @keyword.storage.type
    ^^^^^ @keyword.storage.modifier
          ^^ @keyword.storage.type
             ^^^ @type
                 ^ @variable
                   ^ @operator
                     ^ @operator
                      ^ @variable
var q = new foo(1), r = new integer[5] {any}
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^^^ @keyword.operator
            ^^^ @type
                ^ @constant.numeric.integer
                    ^ @variable
                      ^ @operator
                        ^^^ @keyword.operator
                            ^^^^^^^ @type.builtin
                                    ^ @constant.numeric.integer
                                        ^^^ @type.builtin
redim preserve (u(0).array)(0 to 9)
^^^^^ @keyword.storage.type
      ^^^^^^^^ @keyword.storage.modifier
                ^ @function
                  ^ @constant.numeric.integer
                     ^^^^^ @variable.other.member
                            ^ @constant.numeric.integer
                              ^^ @keyword.operator
                                 ^ @constant.numeric.integer
const s as string = "a""b"
^^^^^ @keyword.storage.type
      ^ @constant
        ^^ @keyword.storage.type
           ^^^^^^ @type.builtin
                  ^ @operator
                    ^^^^^^ @string
