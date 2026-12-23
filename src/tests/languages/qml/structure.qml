import A
// b
^^^^ @comment.around
^^^^ @comment.inside
Item {
^ @class.around +7
^ @definition.class +7
     ^ @class.inside +7
     ^ @fold +7
    id: c
    ^^^^^ @entry.around
        ^ @entry.inside
        ^ @name
    property int d: 1
    ^^^^^^^^^^^^^^^^^ @definition.field
    ^^^^^^^^^^^^^^^^^ @entry.around
                 ^ @name
                    ^ @entry.inside
    onE: f()
    ^^^^^^^^ @entry.around
    ^^^^^^^^ @function.around
         ^^^ @entry.inside
         ^^^ @function.inside
    function g(h: int, i: int) {
    ^ @definition.function +2
    ^ @fold +2
    ^ @function.around +2
             ^ @name
               ^^^^^^ @parameter.inside
               ^^^^^^^ @parameter.around
                       ^^^^^^ @parameter.around
                       ^^^^^^ @parameter.inside
                               ^ @fold +2
                               ^ @function.inside +2
        j();
    }
}
