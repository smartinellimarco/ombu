"""What it is"""
^^^^^^^^^^^^^^^^ @comment.block.documentation
import k8s.api.core.v1 as core
^^^^^^ @keyword.control.import
       ^^^ @namespace
           ^^^ @namespace
               ^^^^ @namespace
                    ^^ @namespace
                       ^^ @keyword.control.import
                          ^^^^ @namespace
import .base
^^^^^^ @keyword.control.import
        ^^^^ @namespace
type Port = int | "http" | [core.Port] | {str:}
^^^^ @keyword.storage.type
     ^^^^ @type
          ^ @operator
            ^^^ @type.builtin
                ^ @operator
                  ^^^^^^ @string
                         ^ @operator
                            ^^^^ @namespace
                                 ^^^^ @type
                                       ^ @operator
                                          ^^^ @type.builtin
@deprecated(version="1.0")
^^^^^^^^^^^ @attribute
            ^^^^^^^ @variable.parameter
                   ^ @operator
                    ^^^^^ @string
schema Server[port: int = 80](base.Server) for Named:
^^^^^^ @keyword.storage.type
       ^^^^^^ @type
              ^^^^ @variable.parameter
                    ^^^ @type.builtin
                        ^ @operator
                          ^^ @constant.numeric.integer
                              ^^^^ @type
                                   ^^^^^^ @type
                                           ^^^ @keyword
                                               ^^^^^ @type
    """A server"""
    ^^^^^^^^^^^^^^ @comment.block.documentation
    mixin [LabelMixin]
    ^^^^^ @keyword.storage.type
           ^^^^^^^^^^ @type
    name: str = "x"
    ^^^^ @variable.other.member
          ^^^ @type.builtin
              ^ @operator
                ^^^ @string
    type?: Port
    ^^^^ @variable.other.member
        ^ @operator
           ^^^^ @type
    [...str]: any
        ^^^ @type.builtin
              ^^^ @type.builtin
    labels.app = "a\n${name:.2f}" + r"b\c"
    ^^^^^^ @variable.other.member
           ^^^ @variable.other.member
               ^ @operator
                 ^^ @string
                   ^^ @constant.character.escape
                       ^^^^ @variable
                            ^^^ @string.special
                                ^ @string
                                  ^ @operator
                                    ^^^^^^ @string
    MAX_SIZE = 10Mi
    ^^^^^^^^ @variable.other.member
             ^ @operator
               ^^^^ @constant.numeric.integer
    check:
    ^^^^^ @keyword
        0 < port < 65536 if port, "bad port"
        ^ @constant.numeric.integer
          ^ @operator
            ^^^^ @variable.parameter
                 ^ @operator
                   ^^^^^ @constant.numeric.integer
                         ^^ @keyword.control.conditional
                            ^^^^ @variable.parameter
                                  ^^^^^^^^^^ @string
        regex.match(name, "^a$")
        ^^^^^ @variable
              ^^^^^ @function.method
                    ^^^^ @variable
                          ^ @string
                           ^ @operator
                            ^ @string
                             ^ @operator
                              ^ @string
server = Server(80) {
^^^^^^ @variable
       ^ @operator
         ^^^^^^ @constructor
                ^^ @constant.numeric.integer
    name = "x"
    ^^^^ @variable.other.member
         ^ @operator
           ^^^ @string
    "key": 1.5, port += 0x1F
    ^^^^^ @string
           ^^^ @constant.numeric.float
                ^^^^ @variable.other.member
                     ^^ @operator
                        ^^^^ @constant.numeric.integer
    **extra
    ^^ @operator
      ^^^^^ @variable
    if a and not b: c = None
    ^^ @keyword.control.conditional
       ^ @variable
         ^^^ @keyword.operator
             ^^^ @keyword.operator
                 ^ @variable
                    ^ @variable.other.member
                      ^ @operator
                        ^^^^ @constant.builtin
    elif d is Undefined:
    ^^^^ @keyword.control.conditional
         ^ @variable
           ^^ @keyword.operator
              ^^^^^^^^^ @constant.builtin
        e = True
        ^ @variable.other.member
          ^ @operator
            ^^^^ @constant.builtin.boolean
}
add = lambda a: int, b = 1 -> int {
^^^ @variable
    ^ @operator
      ^^^^^^ @keyword.function
             ^ @variable.parameter
                ^^^ @type.builtin
                     ^ @variable.parameter
                       ^ @operator
                         ^ @constant.numeric.integer
                           ^^ @operator
                              ^^^ @type.builtin
    c = a + b
    ^ @variable
      ^ @operator
        ^ @variable.parameter
          ^ @operator
            ^ @variable.parameter
    c if c > 1 else len(str(b))
    ^ @variable
      ^^ @keyword.control.conditional
         ^ @variable
           ^ @operator
             ^ @constant.numeric.integer
               ^^^^ @keyword.control.conditional
                    ^^^ @function.builtin
                        ^^^ @function.builtin
                            ^ @variable.parameter
}
_all = all i, x in [1, *xs] { x > 1 } or x as str
^^^^ @variable
     ^ @operator
       ^^^ @keyword.operator
           ^ @variable
              ^ @variable
                ^^ @keyword.operator
                    ^ @constant.numeric.integer
                       ^ @operator
                        ^^ @variable
                              ^ @variable
                                ^ @operator
                                  ^ @constant.numeric.integer
                                      ^^ @keyword.operator
                                         ^ @variable
                                           ^^ @keyword.operator
                                              ^^^ @type.builtin
sizes = [x?.size[1:] for _, x in xs if x]
^^^^^ @variable
      ^ @operator
         ^ @variable
            ^^^^ @variable.other.member
                 ^ @constant.numeric.integer
                     ^^^ @keyword.control.repeat
                         ^ @variable
                            ^ @variable
                              ^^ @keyword.operator
                                 ^^ @variable
                                    ^^ @keyword.control.conditional
                                       ^ @variable
sized = {k: v.pop() for k, v in core.Pod {}}
^^^^^ @variable
      ^ @operator
         ^ @variable.other.member
            ^ @variable
              ^^^ @function.method
                    ^^^ @keyword.control.repeat
                        ^ @variable
                           ^ @variable
                             ^^ @keyword.operator
                                ^^^^ @namespace
                                     ^^^ @constructor
# note
^^^^^^ @comment.line
