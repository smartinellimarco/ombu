# a
^^^ @comment.around
^^^ @comment.inside
function B($c, $d) {
^ @definition.function +3
^ @fold +3
^ @function.around +3
         ^ @name
           ^^ @parameter.inside
           ^^^ @parameter.around
               ^^ @parameter.around
               ^^ @parameter.inside
                   ^ @function.inside +3
    $e = @{ f = 1 }
            ^^^^^ @entry.around
                ^ @entry.inside
    $g.H(1, 2)
         ^ @parameter.inside
         ^^ @parameter.around
            ^ @parameter.around
            ^ @parameter.inside
}
class I {
^ @class.around +3
^ @definition.class +3
^ @fold +3
      ^ @name
        ^ @class.inside +3
    [int] $j
    ^^^^^^^^ @definition.field
          ^^ @name
    [void] K([int] $l) { }
    ^^^^^^^^^^^^^^^^^^^^^^ @definition.method
    ^^^^^^^^^^^^^^^^^^^^^^ @function.around
           ^ @name
             ^^^^^^^^ @parameter.around
             ^^^^^^^^ @parameter.inside
                       ^^^ @function.inside
}
