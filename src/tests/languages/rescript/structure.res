// a
^^^^ @comment.around
^^^^ @comment.inside
module A = {
^ @class.around +6
^ @definition.module +6
       ^ @name
           ^ @class.inside +6
           ^ @fold +6
  type b = C | D(int)
  ^^^^^^^^^^^^^^^^^^^ @class.around
  ^^^^^^^^^^^^^^^^^^^ @definition.type
       ^ @name
           ^ @definition.constant
           ^ @name
           ^^^^^^^^^^ @class.inside
               ^ @name
               ^^^^^^ @definition.constant

  let e = (f, g) => {
      ^ @name
      ^ @definition.function +2
          ^ @function.around +2
           ^ @parameter.inside
           ^^ @parameter.around
              ^ @parameter.around
              ^ @parameter.inside
                    ^ @fold +2
                    ^ @function.inside +2
    h(f, [1, 2])
      ^ @parameter.inside
      ^^ @parameter.around
         ^^^^^^ @parameter.around
         ^^^^^^ @parameter.inside
          ^ @entry.inside
          ^^ @entry.around
             ^ @entry.around
             ^ @entry.inside
  }
}
