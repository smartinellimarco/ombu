int a(void) {
^^^ @type.builtin
    ^ @function
      ^^^^ @type.builtin
  if (a
  ^^ @keyword.control.conditional
      ^ @function
#if defined(B) && C > 1
^^^ @keyword.directive
    ^^^^^^^ @keyword.directive
            ^ @constant
               ^^ @operator
                  ^ @constant
                    ^ @operator
                      ^ @constant.numeric.integer
    && b
    ^^ @operator
       ^ @variable
#elif D
^^^^^ @keyword.directive
      ^ @constant
    && "#" + d
    ^^ @operator
       ^^^ @string
           ^ @operator
             ^ @variable
#else
^^^^^ @keyword.directive
    && 1
    ^^ @operator
       ^ @constant.numeric.integer
#endif
^^^^^^ @keyword.directive
  ) {
    c();
    ^ @function
  }
}
