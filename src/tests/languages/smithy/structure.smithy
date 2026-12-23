namespace a

// b
^^^^ @comment.around
^^^^ @comment.inside
@c(d: 1)
   ^^^^ @parameter.around
   ^^^^ @parameter.inside
structure E {
^ @class.around +2
^ @definition.struct +2
          ^ @name
            ^ @class.inside +2
            ^ @fold +2
    f: String
    ^^^^^^^^^ @entry.around
}

operation G {
^ @definition.function +2
^ @function.around +2
          ^ @name
            ^ @fold +2
            ^ @function.inside +2
    input: H
    ^^^^^^^^ @entry.around
}
