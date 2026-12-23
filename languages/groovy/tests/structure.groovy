// a
^^^^ @comment.around
^^^^ @comment.inside
class B {
^ @class.around +2
^ @definition.class +2
      ^ @name
        ^ @class.inside +2
        ^ @fold +2
  def c(d, e) { [1, 2] }
  ^^^^^^^^^^^^^^^^^^^^^^ @definition.function
  ^^^^^^^^^^^^^^^^^^^^^^ @function.around
      ^ @name
        ^ @parameter.inside
        ^^ @parameter.around
           ^ @parameter.around
           ^ @parameter.inside
              ^^^^^^^^^^ @function.inside
                 ^ @entry.inside
                 ^^ @entry.around
                    ^ @entry.around
                    ^ @entry.inside
}
f(1)
  ^ @parameter.around
  ^ @parameter.inside
