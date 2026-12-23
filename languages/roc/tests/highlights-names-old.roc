interface Shapes
^^^^^^^^^ @keyword
          ^^^^^^ @namespace
    exposes [Shape, area]
    ^^^^^^^ @keyword
             ^^^^^ @type
                    ^^^^ @variable
    imports [pf.Stdout, Math.{ round }]
    ^^^^^^^ @keyword
             ^^ @namespace
                ^^^^^^ @namespace
                        ^^^^ @namespace
                               ^^^^^ @variable

## A figure
^^ @comment.line.documentation
   ^ @comment.line.documentation
     ^^^^^^ @comment.line.documentation
Shape : [Circle F64, Square { side : F64 }]
         ^^^^^^ @type.enum.variant
                ^^^ @type.builtin
                     ^^^^^^ @type.enum.variant
                              ^^^^ @variable.other.member

Token := U64 implements [Eq]
^^^^^ @type
      ^^ @operator
         ^^^ @type.builtin
             ^^^^^^^^^^ @keyword
                         ^^ @type.enum.variant

area : Shape, List U8 -> Result F64 [Empty]
^^^^ @function
              ^^^^ @type.builtin
                   ^^ @type.builtin
                      ^^ @operator
                         ^^^^^^ @type
                                     ^^^^^ @type.enum.variant
area = \shape, _ ->
     ^ @operator
       ^ @keyword.function
        ^^^^^ @variable.parameter
               ^ @variable.builtin
    when shape is
    ^^^^ @keyword.control.conditional
               ^^ @keyword.control.conditional
        Circle radius if radius > 0 and big radius -> Ok (3.14 * radius)
               ^^^^^^ @variable
                      ^^ @keyword.control.conditional
                                ^ @operator
                                  ^ @constant.numeric.integer
                                    ^^^ @keyword.operator
                                        ^^^ @function
                                                      ^^ @type.enum.variant
                                                          ^^^^ @constant.numeric.float
                                                               ^ @operator
        Circle _ | Square { side: 0 } -> Err Empty
                 ^ @operator
                                         ^^^ @type.enum.variant
        Square { side } ->
                 ^^^^ @variable
            total = Num.mul side side
            ^^^^^ @variable
                    ^^^ @namespace
                        ^^^ @function

            Ok total

big = \number -> number > 100
       ^^^^^^ @variable.parameter
                          ^^^ @constant.numeric.integer

sum = \list, start ->
^^^ @function
       ^^^^ @variable.parameter
             ^^^^^ @variable.parameter
    size = if List.isEmpty list then 0 else List.len list
    ^^^^ @variable
              ^^^^ @namespace
                   ^^^^^^^ @function
                                ^^^^ @keyword.control.conditional
                                       ^^^^ @keyword.control.conditional
                                                 ^^^ @function

    list
    |> List.map \item -> item + size
    ^^ @operator
            ^^^ @function
                 ^^^^ @variable.parameter
                              ^ @operator
    |> List.walk start \state, item -> state + item
            ^^^^ @function
                        ^^^^^ @variable.parameter

label = \name ->
^^^^^ @function
         ^^^^ @variable.parameter
    next <- Task.await (read name)
    ^^^^ @variable
         ^^ @operator
            ^^^^ @namespace
                 ^^^^^ @function
                        ^^^^ @function
    text = """
    ^^^^ @variable
           ^^^ @string
        $(name): $(Num.toStr 1)
        ^ @punctuation.special
         ^ @punctuation.special
               ^ @string
                       ^^^^^ @function
                             ^ @constant.numeric.integer
        """

    { next & text }
           ^ @operator

token = @Token 1
^^^^^ @variable
        ^ @type.enum.variant
         ^^^^^ @type.enum.variant

expect sum [1, 2] 0 == 3
^^^^^^ @keyword
       ^^^ @variable
               ^ @constant.numeric.integer
                    ^^ @operator
                       ^ @constant.numeric.integer
