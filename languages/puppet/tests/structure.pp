# a
^^^ @comment.around
^^^ @comment.inside
class b(String $c, Integer $d) {
^ @class.around +5
^ @definition.class +5
      ^ @name
        ^^^^^^^^^ @parameter.inside
        ^^^^^^^^^^ @parameter.around
                   ^^^^^^^^^^ @parameter.around
                   ^^^^^^^^^^ @parameter.inside
                               ^ @fold +5
  file { 'e':
  ^ @class.around +3
  ^ @class.inside +3
  ^ @fold +3
    f => 1,
    ^^^^^^ @class.inside
    ^^^^^^ @entry.around
         ^ @entry.inside
    g => [2, 3],
    ^^^^^^^^^^^ @class.inside
    ^^^^^^^^^^^ @entry.around
         ^^^^^^ @entry.inside
          ^ @entry.inside
          ^^ @entry.around
             ^ @entry.around
             ^ @entry.inside
  }
}
function h() { i(1) }
^^^^^^^^^^^^^^^^^^^^^ @definition.function
^^^^^^^^^^^^^^^^^^^^^ @function.around
         ^ @name
               ^^^^ @function.inside
                 ^ @parameter.around
                 ^ @parameter.inside
