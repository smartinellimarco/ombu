for a in b; do c || { d; } done
^^^ @keyword.control.repeat
    ^ @variable
      ^^ @keyword.control.repeat
         ^ @string
            ^^ @keyword.control.repeat
               ^ @function
                 ^^ @operator
                      ^ @function
                           ^^^^ @keyword.control.repeat
{ if a; then b; fi }
  ^^ @keyword.control.conditional
     ^ @function
        ^^^^ @keyword.control.conditional
             ^ @function
                ^^ @keyword.control.conditional
{ a | (b) } && f() { }
  ^ @function
    ^ @operator
       ^ @function
            ^^ @operator
               ^ @function
