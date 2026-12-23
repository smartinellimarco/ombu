// c
^^^^ @comment.line
/// doc
^^^^^^^ @comment.line.documentation
module A {
^^^^^^ @keyword.control.import
       ^ @namespace
  import B.* from "./b"
  ^^^^^^ @keyword.control.import
         ^ @namespace
           ^ @operator
             ^^^^ @keyword.control.import
                  ^^^^^ @string.special.path
  import B(N = 1) as C
                  ^^ @keyword.control.import
  const N: int
  ^^^^^ @keyword.storage.type
        ^ @constant
           ^^^ @type.builtin
  assume a = N > 0
  ^^^^^^ @keyword.storage.type
         ^ @label
               ^ @operator
                 ^ @constant.numeric.integer
  type T = { x: int, y: Set[str] }
  ^^^^ @keyword.storage.type
       ^ @type
             ^ @variable.other.member
                        ^^^ @type
                            ^^^ @type.builtin
  type U = Some(int) | None
           ^^^^ @type.enum.variant
                     ^ @operator
                       ^^^^ @type.enum.variant
  var s: str -> int
  ^^^ @keyword.storage.type
      ^ @variable
             ^^ @operator
  val z = Set(1, 2).map(x => x + 1)
  ^^^ @keyword.storage.type
      ^ @variable
          ^^^ @function.builtin
                    ^^^ @function.method
                        ^ @variable.parameter
                          ^^ @operator
                             ^ @variable.parameter
  pure def f(a: int, b: List[int]): bool = { a == 1 and b[0] != "x" }
  ^^^^ @keyword.storage.modifier
       ^^^ @keyword.function
           ^ @function
             ^ @variable.parameter
                                    ^^^^ @type.builtin
                                             ^ @variable.parameter
                                               ^^ @operator
                                                    ^^^ @keyword.operator
                                                         ^ @punctuation.bracket
                                                                ^^^ @string
  def g(a) = if (a) 1 else 2
             ^^ @keyword.control.conditional
                      ^^^^ @keyword.control.conditional
  action init = all {
  ^^^^^^ @keyword.function
         ^^^^ @variable
                ^^^ @keyword.operator
    s' = 1,
     ^ @operator
    nondet r = Int.oneOf()
    ^^^^^^ @keyword.storage.modifier
               ^^^ @constant.builtin
                   ^^^^^ @function.method
    x' = r,
  }
  temporal t = always(a implies b)
  ^^^^^^^^ @keyword.function
               ^^^^^^ @function
                        ^^^^^^^ @keyword.operator
  val m = match a { | Some(x) => x | _ => 1 }
          ^^^^^ @keyword.control.conditional
                      ^^^^ @type.enum.variant
                                     ^ @variable.builtin
  val rec = { ...r, x: 1, y: true }
              ^^^ @operator
                 ^ @variable
                    ^ @variable.other.member
                             ^^^^ @constant.builtin.boolean
}
