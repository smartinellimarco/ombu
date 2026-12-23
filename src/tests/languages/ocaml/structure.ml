(* a *)
^^^^^^^ @comment.around
^^^^^^^ @comment.inside
module A = struct
^ @class.around +9
^ @definition.module +9
       ^ @name
       ^ @fold +9
           ^ @class.inside +9
           ^ @fold +9
  type b = C | D
  ^^^^^^^^^^^^^^ @class.around
  ^^^^^^^^^^^^^^ @definition.type
       ^ @name
           ^ @definition.constant
           ^ @entry.around
           ^ @entry.inside
           ^ @name
           ^^^^^ @class.inside
               ^ @definition.constant
               ^ @entry.around
               ^ @entry.inside
               ^ @name

  let e f g =
  ^ @definition.function +1
  ^ @function.around +1
      ^ @name
      ^ @fold +1
        ^ @parameter.around
        ^ @parameter.inside
          ^ @parameter.around
          ^ @parameter.inside
    h f [1; 2]
    ^^^^^^^^^^ @function.inside
      ^ @parameter.around
      ^ @parameter.inside
        ^^^^^^ @parameter.around
        ^^^^^^ @parameter.inside
         ^ @entry.inside
         ^^ @entry.around
            ^ @entry.around
            ^ @entry.inside

  let i = function
  ^ @definition.function +2
  ^ @function.around +2
      ^ @name
      ^ @fold +2
          ^ @fold +2
          ^ @function.around +2
          ^ @function.inside +2
    | C -> 1
      ^^^^^^ @entry.around
           ^ @entry.inside
    | D -> 2
      ^^^^^^ @entry.around
           ^ @entry.inside
end
