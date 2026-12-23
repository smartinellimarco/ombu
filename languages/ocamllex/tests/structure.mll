let digit =
^ @definition.constant +1
    ^^^^^ @name
  ['0'-'9']

(* Some of them,
^ @comment.around +1
^ @comment.inside +1
^ @fold +1
   in two lines *)
rule token depth = parse
     ^ @class.around +4
     ^ @definition.function +4
     ^ @fold +4
     ^^^^^ @name
           ^^^^^ @parameter.around
           ^^^^^ @parameter.inside
  | digit { token depth lexbuf }
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @class.inside
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
            ^^^^^^^^^^^^^^^^^^ @function.inside
                  ^^^^^ @parameter.around
                  ^^^^^ @parameter.inside
                        ^^^^^^ @parameter.around
                        ^^^^^^ @parameter.inside
  | "a" {
    ^ @class.inside +2
    ^ @function.around +2
        ^ @fold +2
    A
    ^ @function.inside
  }

and other = parse
    ^ @class.around +1
    ^ @definition.function +1
    ^ @fold +1
    ^^^^^ @name
  | eof { () }
    ^^^^^^^^^^ @class.inside
    ^^^^^^^^^^ @function.around
          ^^ @function.inside
