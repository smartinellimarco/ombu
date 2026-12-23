(* a *)
^^^^^^^ @comment.around
^^^^^^^ @comment.inside
val f : int -> int
^^^^^^^^^^^^^^^^^^ @definition.function
    ^ @name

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

module M : sig
^ @definition.module +2
       ^ @name
       ^ @fold +2
           ^ @fold +2
  val g : int
  ^^^^^^^^^^^ @definition.function
      ^ @name
end
