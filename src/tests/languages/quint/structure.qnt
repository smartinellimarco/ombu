// a
^^^^ @comment.around
^^^^ @comment.inside
module B {
^ @class.around +2
^ @definition.module +2
^ @fold +2
       ^ @name
  def c(d: int, e: int): int = [d, e]
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @function.around
      ^ @name
        ^ @parameter.around
        ^ @parameter.inside
           ^^^ @parameter.inside
           ^^^^ @parameter.around
                ^ @parameter.around
                ^ @parameter.inside
                   ^^^ @parameter.around
                   ^^^ @parameter.inside
                               ^^^^^^ @function.inside
                                ^ @entry.inside
                                ^^ @entry.around
                                   ^ @entry.around
                                   ^ @entry.inside
}
