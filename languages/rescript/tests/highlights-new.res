let? Ok(count$) = f(x$1)
^^^^ @keyword.storage.type
     ^^ @type.enum.variant
        ^^^^^^ @variable
                ^ @operator
                  ^ @function
                    ^^^ @variable
let {a, ...config<int> as rest} = {a: 1}
^^^ @keyword.storage.type
     ^ @variable
        ^^^ @operator
           ^^^^^^ @type
                  ^^^ @type.builtin
                       ^^ @keyword
                          ^^^^ @variable
                                ^ @operator
                                   ^ @variable.other.member
                                      ^ @constant.numeric
let b = dict{...a, "b": 1, "c"}
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
        ^^^^ @keyword
             ^^^ @operator
                ^ @variable
                   ^^^ @string
                        ^ @constant.numeric
                           ^^^ @string
for await {c} of cs {
^^^ @keyword.control.repeat
    ^^^^^ @keyword.control
           ^ @variable
              ^^ @keyword.control.repeat
                 ^^ @variable
  if c {
  ^^ @keyword.control.conditional
     ^ @variable
    break
    ^^^^^ @keyword.control.repeat
  }
  continue
  ^^^^^^^^ @keyword.control.repeat
}
for (#Blue in 0 to 10) { () }
^^^ @keyword.control.repeat
     ^^^^^ @type.enum.variant
           ^^ @keyword.control.repeat
              ^ @constant.numeric
                ^^ @keyword.control.repeat
                   ^^ @constant.numeric
try a() catch { | _ => () } finally { b() }
^^^ @keyword.control.exception
    ^ @function
        ^^^^^ @keyword.control.exception
                ^ @operator
                  ^ @variable.builtin
                    ^^ @operator
                            ^^^^^^^ @keyword.control.exception
                                      ^ @function
let d = <custom-tag data-id="a"> true (a, b) [c] </custom-tag>
^^^ @keyword.storage.type
    ^ @variable
      ^ @operator
         ^^^^^^^^^^ @tag
                    ^^^^^^^ @attribute
                           ^ @operator
                            ^^^ @string
                                 ^^^^ @constant.builtin.boolean
                                       ^ @variable
                                          ^ @variable
                                              ^ @variable
                                                   ^^^^^^^^^^ @tag
f(a).b := `$a ${a}`
^ @function
  ^ @variable
     ^ @variable.other.member
       ^^ @operator
          ^^^^ @string
                ^ @variable
                  ^ @string
module E = (await F: G)
^^^^^^ @keyword.storage.type
       ^ @namespace
         ^ @operator
            ^^^^^ @keyword.control
                  ^ @namespace
                     ^ @namespace
%\"let"
^ @operator
 ^^^^^^ @function.macro
