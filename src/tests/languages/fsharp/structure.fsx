module A
^ @definition.module +8
       ^ @name

// a
^^^^ @comment.around
^^^^ @comment.inside
type B =
^ @class.around +2
^ @definition.type +2
^ @fold +2
     ^ @name
    | C
    ^ @class.inside +1
      ^ @definition.constant
      ^ @entry.around
      ^ @entry.inside
      ^ @name
    | D of int
      ^ @name
      ^^^^^^^^ @definition.constant
      ^^^^^^^^ @entry.around
      ^^^^^^^^ @entry.inside

let e (f: int) g =
^ @definition.function +1
^ @fold +1
^ @function.around +1
    ^ @name
       ^^^^^^ @parameter.around
       ^^^^^^ @parameter.inside
               ^ @parameter.around
               ^ @parameter.inside
    h f [1; 2]
    ^^^^^^^^^^ @function.inside
         ^ @entry.around
         ^ @entry.inside
            ^ @entry.around
            ^ @entry.inside
