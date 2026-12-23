# a
^^^ @comment.around
^^^ @comment.inside
namespace eval b {
^ @class.around +4
^ @definition.module +4
               ^ @name
                 ^ @class.inside +4
                 ^ @fold +4
    proc c {d {e 1}} {
    ^ @definition.function +2
    ^ @function.around +2
         ^ @name
            ^ @parameter.around
            ^ @parameter.inside
              ^^^^^ @parameter.around
              ^^^^^ @parameter.inside
                     ^ @fold +2
                     ^ @function.inside +2
        puts $d
    }
}
switch $e {
^ @fold +2
    f { g }
    ^^^^^^^ @entry.around
      ^^^^^ @entry.inside
}
