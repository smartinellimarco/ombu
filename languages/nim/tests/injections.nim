# TODO
^ @nim
  ^^^^ @comment
##[ a *b* ]##
^^^ @nim
    ^^^^^^ @markdown_inline
          ^^^ @nim
let a = re"[a]"
^^^^^^^^^^^ @nim
           ^^^ @regex
              ^ @nim
let b = sql"select 1"
^^^^^^^^^^^^ @nim
            ^^^^^^^^ @sql
                    ^ @nim
let c = fmt"{a}" & &"{b:>5}"
^^^^^^^^^^^^ @nim
            ^ @nim_format_string
             ^ @nim
              ^ @nim_format_string
               ^^^^^^ @nim
                     ^ @nim_format_string
                      ^ @nim
                       ^^^^ @nim_format_string
                           ^ @nim
