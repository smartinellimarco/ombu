(* a *)
^^^^^^^ @comment.around
^^^^^^^ @comment.inside
structure A = struct
^ @class.around +4
^ @definition.module +4
          ^ @name
              ^ @class.inside +4
              ^ @fold +4
  datatype b = C | D of int
  ^^^^^^^^^^^^^^^^^^^^^^^^^ @class.around
  ^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.type
           ^ @name
               ^ @definition.constant
               ^ @entry.around
               ^ @entry.inside
               ^ @name
                   ^ @name
                   ^^^^^^^^ @definition.constant
                   ^^^^^^^^ @entry.around
                   ^^^^^^^^ @entry.inside

  fun e f g = h f [1, 2]
  ^^^^^^^^^^^^^^^^^^^^^^ @definition.function
  ^^^^^^^^^^^^^^^^^^^^^^ @function.around
      ^ @name
        ^ @parameter.around
        ^ @parameter.inside
              ^^^^^^^^^^ @function.inside
                   ^ @entry.inside
                   ^^ @entry.around
                      ^ @entry.around
                      ^ @entry.inside
end
