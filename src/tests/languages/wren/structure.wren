// a
^^^^ @comment.around
^^^^ @comment.inside
class B {
^ @class.around +2
^ @definition.class +2
      ^ @name
        ^ @class.inside +2
        ^ @fold +2
  c(d, e) { [1, 2] }
  ^ @name
  ^^^^^^^^^^^^^^^^^^ @definition.method
  ^^^^^^^^^^^^^^^^^^ @function.around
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
