// c
^^^^ @comment.line
«"""
Doc
"""»
use "collections"
^^^ @keyword.control.import
    ^^^^^^^^^^^^^ @string.special.path
use @puts[I32](s: Pointer[U8] tag)
     ^^^^ @function
          ^^^ @type
                          ^^ @type
                              ^^^ @keyword.storage.modifier
class iso Foo[A: Stringable val] is Bar
^^^^^ @keyword.storage.type
      ^^^ @keyword.storage.modifier
          ^^^ @type
              ^ @type.parameter
                 ^^^^^^^^^^ @type
                                 ^^ @keyword.operator
  let _x: U32 = 1
  ^^^ @keyword.storage.type
      ^^ @variable.other.member
                ^ @constant.numeric.integer
  new create(env: Env) =>
  ^^^ @keyword.function
      ^^^^^^ @constructor
             ^^^ @variable.parameter
                       ^^ @operator
    """docs"""
     ^ @comment.block.documentation
    _x = 2.5
         ^^^ @constant.numeric.float
    env.out.print("hi" + a.string())
    ^^^ @variable.parameter
        ^^^ @variable.other.member
            ^^^^^ @function.method
                  ^^^^ @string
                       ^ @operator
  fun box get(i: USize = 0): U8 ? =>
  ^^^ @keyword.function
      ^^^ @keyword.storage.modifier
          ^^^ @function.method
                                ^ @operator
    if i == 1 then error elseif not true then 'c' else z(i)? end
    ^^ @keyword.control.conditional
         ^^ @operator
              ^^^^ @keyword.control.conditional
                   ^^^^^ @keyword.control.exception
                         ^^^^^^ @keyword.control.conditional
                                ^^^ @keyword.operator
                                    ^^^^ @constant.builtin.boolean
                                              ^^^ @constant.character
                                                       ^ @function
                                                             ^^^ @keyword.control.conditional
  be go() =>
  ^^ @keyword.function
    for v in z.values() do None end
    ^^^ @keyword.control.repeat
        ^ @variable
          ^^ @keyword.control.repeat
                        ^^ @keyword.control.repeat
                           ^^^^ @constant.builtin
                                ^^^ @keyword.control.repeat
    while true do break end
    ^^^^^ @keyword.control.repeat
                  ^^^^^ @keyword.control.repeat
    match y
    ^^^^^ @keyword.control.conditional
    | let s: String => return
    ^ @operator
                       ^^^^^^ @keyword.control.return
    end
    try foo()? else None end
    ^^^ @keyword.control.exception
    recover val Foo end
    ^^^^^^^ @keyword
                ^^^ @constructor
    let f = {(a: U8): U8 => a}
              ^ @variable.parameter
                            ^ @variable.parameter
    this.y = consume a
    ^^^^ @variable.builtin
         ^ @variable.other.member
             ^^^^^^^ @keyword
