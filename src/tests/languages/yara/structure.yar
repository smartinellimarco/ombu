import "a"
^ @fold +1
import "b"

// c
^^^^ @comment.around
^^^^ @comment.inside
rule D {
^ @class.around +8
^ @definition.class +8
^ @fold +8
     ^ @name
  meta:
  ^ @fold +1
  ^ @class.inside +6
    e = "f"
    ^^^^^^^ @entry.around
        ^^^ @entry.inside
  strings:
  ^ @fold +2
    $g = "h"
    ^^^^^^^^ @entry.around
         ^^^ @entry.inside
    $i = "j"
    ^^^^^^^^ @entry.around
         ^^^ @entry.inside
  condition:
  ^ @fold +1
    any of ($g, $i)
            ^^ @parameter.inside
            ^^^ @parameter.around
                ^^ @parameter.around
                ^^ @parameter.inside
}
