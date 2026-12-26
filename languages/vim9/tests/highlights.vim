vim9script
^^^^^^^^^^ @keyword.directive

import autoload 'x.vim' as y
^^^^^^ @keyword.control.import
       ^^^^^^^^ @keyword.control.import
                ^^^^^^^ @string
                        ^^ @keyword.control.import
                           ^ @namespace

const [a: string, b; rest] = F()
^^^^^ @keyword.storage.type
       ^ @variable
          ^^^^^^ @type.builtin
                  ^ @variable
                     ^^^^ @variable
                           ^ @operator
                             ^ @function
final c = v:true
^^^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
          ^^ @namespace
            ^^^^ @constant.builtin.boolean
var text: string = 'V' .. $'i{a}'
^^^ @keyword.storage.type
    ^^^^ @variable
          ^^^^^^ @type.builtin
                 ^ @operator
                   ^^^ @string
                       ^^ @operator
                          ^^^ @string
                              ^ @variable
                                ^ @string
text ..= "m\n"
^^^^ @variable
     ^^^ @operator
         ^^^^^ @string
var n = 1'000 + 0xff - 2.5
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^^^^^ @constant.numeric.integer
              ^ @operator
                ^^^^ @constant.numeric.integer
                     ^ @operator
                       ^^^ @constant.numeric.float
++n
^^ @operator
  ^ @variable

export def Run<T>(ms: string, f = 3, ...rest: list<any>): dict<any>
^^^^^^ @keyword.control.import
       ^^^ @keyword.function
           ^^^ @function
               ^ @type
                  ^^ @variable.parameter
                      ^^^^^^ @type.builtin
                              ^ @variable.parameter
                                ^ @operator
                                  ^ @constant.numeric.integer
                                        ^^^^ @variable.parameter
                                              ^^^^ @type.builtin
                                                   ^^^ @type.builtin
                                                          ^^^^ @type.builtin
                                                               ^^^ @type.builtin
  if ms == 'a' && !f
  ^^ @keyword.control.conditional
     ^^ @variable.parameter
        ^^ @operator
           ^^^ @string
               ^^ @operator
                  ^ @operator
                   ^ @variable.parameter
    return {seconds: ms, [ms]: f, 'x': (q, r) => q + r}
    ^^^^^^ @keyword.control.return
            ^^^^^^^ @variable.other.member
                     ^^ @variable.parameter
                          ^^ @variable.parameter
                               ^ @variable.parameter
                                  ^^^ @string
                                        ^ @variable.parameter
                                           ^ @variable.parameter
                                              ^^ @operator
                                                 ^ @variable.parameter
                                                   ^ @operator
                                                     ^ @variable.parameter
  endif
  ^^^^^ @keyword.control.conditional
  for x in range(3)
  ^^^ @keyword.control.repeat
      ^ @variable
        ^^ @keyword.control.repeat
           ^^^^^ @function.builtin
                 ^ @constant.numeric.integer
    continue
    ^^^^^^^^ @keyword.control.repeat
  endfor
  ^^^^^^ @keyword.control.repeat
  try
  ^^^ @keyword.control.exception
    throw 'a'
    ^^^^^ @keyword.control.exception
          ^^^ @string
  catch /a/
  ^^^^^ @keyword.control.exception
         ^ @string.regexp
  finally
  ^^^^^^^ @keyword.control.exception
  endtry
  ^^^^^^ @keyword.control.exception
  return null_dict
  ^^^^^^ @keyword.control.return
         ^^^^^^^^^ @constant.builtin
enddef
^^^^^^ @keyword.function

abstract class A extends B implements C
^^^^^^^^ @keyword.storage.modifier
         ^^^^^ @keyword.storage.type
               ^ @type
                 ^^^^^^^ @keyword
                         ^ @type
                           ^^^^^^^^^^ @keyword
                                      ^ @type
  static var _x: number = 1
  ^^^^^^ @keyword.storage.modifier
         ^^^ @keyword.storage.type
             ^^ @variable.other.member
                 ^^^^^^ @type.builtin
                        ^ @operator
                          ^ @constant.numeric.integer

  def new(this.x)
  ^^^ @keyword.function
      ^^^ @function.method
          ^^^^ @variable.builtin
               ^ @variable.other.member
    this.x = super.Foo()
    ^^^^ @variable.builtin
         ^ @variable.other.member
           ^ @operator
             ^^^^^ @variable.builtin
                   ^^^ @function.method
  enddef
  ^^^^^^ @keyword.function

  abstract def Draw(): void
  ^^^^^^^^ @keyword.storage.modifier
           ^^^ @keyword.function
               ^^^^ @function.method
                       ^^^^ @type.builtin
endclass
^^^^^^^^ @keyword.storage.type

interface I
^^^^^^^^^ @keyword.storage.type
          ^ @type
  var z: string
  ^^^ @keyword.storage.type
      ^ @variable.other.member
         ^^^^^^ @type.builtin
endinterface
^^^^^^^^^^^^ @keyword.storage.type

enum Planet
^^^^ @keyword.storage.type
     ^^^^^^ @type.enum
  Earth(1, false)
  ^^^^^ @type.enum.variant
        ^ @constant.numeric.integer
           ^^^^^ @constant.builtin.boolean
endenum
^^^^^^^ @keyword.storage.type

type T = list<func(number): string>
^^^^ @keyword.storage.type
     ^ @type
       ^ @operator
         ^^^^ @type.builtin
              ^^^^ @type.builtin
                   ^^^^^^ @type.builtin
                            ^^^^^^ @type.builtin

b:list->add('1')->map((_, v) => v)
^^ @namespace
  ^^^^ @variable
        ^^^ @function.method
            ^^^ @string
                  ^^^ @function.method
                       ^ @variable.parameter
                          ^ @variable.parameter
                             ^^ @operator
                                ^ @variable.parameter
Foo<number>(1)
^^^ @function
    ^^^^^^ @type.builtin
            ^ @constant.numeric.integer
echo x[1 : 2] is null
^^^^ @keyword
     ^ @variable
       ^ @constant.numeric.integer
           ^ @constant.numeric.integer
              ^^ @keyword.operator
                 ^^^^ @constant.builtin
set ts=8 # c
^^^ @keyword
    ^^ @variable.builtin
      ^ @operator
       ^ @constant.numeric.integer
         ^^^ @comment.line
unlet g:x
^^^^^ @keyword
      ^^ @namespace
        ^ @variable
command -nargs=1 Foo {
^^^^^^^ @keyword
        ^^^^^^ @variable.other.member
              ^ @operator
               ^ @constant
                 ^^^ @function.macro
  echo <q-args>
  ^^^^ @keyword
       ^^^^^^^^ @string.special
}
defer F()
^^^^^ @keyword
      ^ @function
