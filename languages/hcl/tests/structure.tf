# a
^^^ @comment.around
^^^ @comment.inside
resource "x" "web" {
^ @class.around +3
^ @definition.struct +3
^ @fold +3
             ^^^^^ @name
  a = 1
  ^ @class.inside +1
  ^^^^^ @entry.around
      ^ @entry.inside
  b = f(1, 2)
  ^^^^^^^^^^^ @entry.around
      ^^^^^^^ @entry.inside
        ^ @parameter.inside
        ^^ @parameter.around
           ^ @parameter.around
           ^ @parameter.inside
}

locals {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
^^^^^^ @name
  c = { d = 1 }
  ^^^^^^^^^^^^^ @class.inside
  ^^^^^^^^^^^^^ @entry.around
      ^^^^^^^^^ @entry.inside
        ^^^^^ @entry.around
            ^ @entry.inside
}
