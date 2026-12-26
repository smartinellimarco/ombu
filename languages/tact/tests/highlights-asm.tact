asm(a -> 1 0) extends fun f(a: Int): Int {
^^^ @keyword.function
    ^ @variable.parameter
      ^^ @operator
         ^ @constant.numeric.integer
           ^ @constant.numeric.integer
              ^^^^^^^ @keyword.storage.modifier
                      ^^^ @keyword.function
                          ^ @function
                            ^ @variable.parameter
                               ^^^ @type.builtin
                                     ^^^ @type.builtin
    { INC } : inc2
      ^^^ @function.builtin
            ^ @function.builtin
              ^^^^ @function
    "Works!" DEBUGSTR 41 inc2
    ^^^^^^^^ @string
             ^^^^^^^^ @function.builtin
                      ^^ @constant.numeric.integer
                         ^^^^ @function
    💀 <{ s0 POP }>c
    ^ @function
         ^^ @variable.builtin
            ^^^ @function.builtin
}
