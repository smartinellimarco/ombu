// c
^^^^ @comment.line
/** doc */
^^^^^^^^^^ @comment.block.documentation
namespace java a.b
^^^^^^^^^ @keyword.control.import
          ^^^^ @label
               ^ @namespace
                 ^ @namespace
namespace * x
          ^ @operator
include "a.thrift"
^^^^^^^ @keyword.control.import
        ^^^^^^^^^^ @string.special.path
const i32 A = 0x1F
^^^^^ @keyword.storage.type
      ^^^ @type.builtin
          ^ @constant
            ^ @operator
              ^^^^ @constant.numeric.integer
const map<string, i32> M = {"a": 1, 'b': 2}
      ^^^ @type.builtin
         ^ @punctuation.bracket
          ^^^^^^ @type.builtin
                                 ^ @constant.numeric.integer
typedef i64 Id (js.type = "x")
^^^^^^^ @keyword.storage.type
            ^^ @type
                ^^ @attribute
                   ^^^^ @attribute
enum E { A = 1; B, C }
^^^^ @keyword.storage.type
     ^ @type.enum
         ^ @type.enum.variant
struct S {
^^^^^^ @keyword.storage.type
       ^ @type
  1: required string a = "x\n",
  ^ @constant.numeric.integer
     ^^^^^^^^ @keyword.storage.modifier
                     ^ @variable.other.member
                         ^^ @string
                           ^^ @constant.character.escape
  2: optional other.T b (go.tag = "y"),
     ^^^^^^^^ @keyword.storage.modifier
              ^^^^^ @namespace
                    ^ @type
  3: list<E> c = E.A
     ^^^^ @type.builtin
          ^ @type
                 ^ @type
                   ^ @type.enum.variant
}
union U { 1: bool b = true }
                      ^^^^ @constant.builtin.boolean
exception X { 1: string m }
^^^^^^^^^ @keyword.storage.type
          ^ @type
service V extends other.W {
^^^^^^^ @keyword.storage.type
        ^ @type
          ^^^^^^^ @keyword.storage.type
                  ^^^^^ @namespace
                        ^ @type
  oneway void f(1: i32 a, 2: S b),
  ^^^^^^ @keyword.storage.modifier
         ^^^^ @type.builtin
              ^ @function.method
                       ^ @variable.parameter
                             ^ @type
  S g() throws (1: X x)
        ^^^^^^ @keyword.control.exception
                     ^ @variable.parameter
}
