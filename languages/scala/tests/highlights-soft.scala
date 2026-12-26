object C {
^^^^^^ @keyword.storage.type
       ^ @type
  val a = f(inline(array(b)))
  ^^^ @keyword.storage.type
      ^ @variable.other.member
        ^ @operator
          ^ @function
            ^^^^^^ @function
                   ^^^^^ @function
                         ^ @variable
  val b = inline"a$c"
  ^^^ @keyword.storage.type
      ^ @variable.other.member
        ^ @operator
          ^^^^^^ @function
                ^^ @string
                   ^ @variable
                    ^ @string
  @D(using = classOf[E], f = 1) val g = 2
  ^^ @attribute
     ^^^^^ @variable.parameter
           ^ @operator
             ^^^^^^^ @function
                     ^ @type
                         ^ @variable.parameter
                           ^ @operator
                             ^ @constant.numeric.integer
                                ^^^ @keyword.storage.type
                                    ^ @variable.other.member
                                      ^ @operator
                                        ^ @constant.numeric.integer
  inline (x, y) match { case a => b }
  ^^^^^^ @keyword.storage.modifier
          ^ @variable
             ^ @variable
                ^^^^^ @keyword.control.conditional
                        ^^^^ @keyword.control.conditional
                             ^ @variable
                               ^^ @operator
                                  ^ @variable.other.member
}
