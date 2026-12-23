import std/core/list
^^^^^^ @keyword.control.import

pub fun main(x : int, ^y: a) : <div,console> ()
^^^ @keyword.storage.modifier
    ^^^ @keyword.function
        ^^^^ @function
             ^ @variable.parameter
               ^ @punctuation.delimiter
                 ^^^ @type.builtin
                       ^ @variable.parameter
                          ^ @type
                                ^^^ @type.builtin
  val z = x + 1
  ^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
          ^ @variable.parameter
            ^ @operator
              ^ @constant.numeric.integer
  var w := 2.5
  ^^^ @keyword.storage.type
      ^ @variable
        ^^ @operator
           ^^^ @constant.numeric.float
  println("a")
  ^^^^^^^ @function
          ^^^ @string
  if z > 1 then "a".foo else Nil
  ^^ @keyword.control.conditional
           ^^^^ @keyword.control.conditional
                    ^^^ @function.method
                        ^^^^ @keyword.control.conditional
                             ^^^ @type.enum.variant
  match z
  ^^^^^ @keyword.control.conditional
    Cons(a, _) -> a
    ^^^^ @type.enum.variant
         ^ @variable
            ^ @variable.builtin
    _ -> fn(q) q
         ^^ @keyword.function
            ^ @variable.parameter
               ^ @variable.parameter
  with ctl raise(msg) 1
  ^^^^ @keyword
       ^^^ @keyword.function
           ^^^^^ @function
                 ^^^ @variable.parameter

effect raise
^^^^^^ @keyword.storage.type
       ^^^^^ @type
  ctl raise(msg : string) : a
      ^^^^^ @function

struct person
^^^^^^ @keyword.storage.type
       ^^^^^^ @type
  age : int
  ^^^ @variable.other.member
type list<a>
^^^^ @keyword.storage.type
     ^^^^ @type
         ^ @punctuation.bracket
          ^ @type.parameter
  Nil
  Cons(head : a)
  ^^^^ @type.enum.variant
alias t = int
^^^^^ @keyword.storage.type
      ^ @type
val k = 'c'
    ^ @constant
        ^^^ @constant.character
// note
^^^^^^^ @comment.line
