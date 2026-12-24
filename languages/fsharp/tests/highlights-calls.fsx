a |> f b
^ @variable
  ^^ @operator
     ^ @function
       ^ @variable
a + g b c
^ @variable
  ^ @operator
    ^ @function
      ^ @variable
        ^ @variable
a |> async { return 1 }
^ @variable
  ^^ @operator
     ^^^^^ @function.macro
             ^^^^^^ @keyword.control.return
                    ^ @constant.numeric.integer
h !a -b
^ @function
  ^ @operator
   ^ @variable
     ^ @operator
      ^ @variable
k <- a, l b
^ @variable
  ^^ @operator
     ^ @variable
        ^ @function
          ^ @variable
