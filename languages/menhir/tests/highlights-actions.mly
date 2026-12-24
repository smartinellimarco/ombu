%%
^^ @keyword.directive
a: b C { $1 :> t }
^ @function
   ^ @function
     ^ @constant
         ^^ @variable.builtin
            ^^ @operator
               ^ @type
b: x = D { { x; loc = ($startpos, $endpos(x)) } }
^ @function
   ^ @variable
     ^ @operator
       ^ @constant
             ^ @variable.other.member
                ^^^ @variable.other.member
                    ^ @operator
                       ^^^^^^^^^ @variable.builtin
                                  ^^^^^^^ @variable.builtin
                                          ^ @variable
c: E { f $loc $sloc $symbolstartpos }
^ @function
   ^ @constant
       ^ @function
         ^^^^ @variable.builtin
              ^^^^^ @variable.builtin
                    ^^^^^^^^^^^^^^^ @variable.builtin
