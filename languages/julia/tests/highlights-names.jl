module A
^^^^^^ @keyword.storage.type
       ^ @namespace
using B: c, d
^^^^^ @keyword.control.import
      ^ @namespace
       ^ @punctuation.delimiter
import E as F
^^^^^^ @keyword.control.import
       ^ @namespace
         ^^ @keyword.control.import
"doc"
^^^^^ @comment.block.documentation
struct P{T<:Real} <: Q
^^^^^^ @keyword.storage.type
       ^ @type
         ^ @type
            ^^^^ @type.builtin
                  ^^ @operator
                     ^ @type
    x::T
    ^ @variable.other.member
     ^^ @operator
       ^ @type
end
mutable struct R end
^^^^^^^ @keyword.storage.modifier
const ZED = 1
^^^^^ @keyword.storage.modifier
      ^^^ @constant
          ^ @operator
            ^ @constant.numeric.integer
f(x::Int, y=2.5; k...) = x + y
^ @function
  ^ @variable.parameter
     ^^^ @type.builtin
          ^ @variable.parameter
            ^^^ @constant.numeric.float
                 ^ @variable.parameter
                  ^^^ @operator
                         ^ @variable.parameter
                             ^ @variable.parameter
function g(a, b::Vector{T}) where {T}
^^^^^^^^ @keyword.function
         ^ @function
           ^ @variable.parameter
                 ^^^^^^ @type
                        ^ @type
                            ^^^^^ @keyword.operator
                                   ^ @type.parameter
    if a > 1 && !b
    ^^ @keyword.control.conditional
       ^ @variable.parameter
         ^ @operator
             ^^ @operator
        return a.b[end]
        ^^^^^^ @keyword.control.return
                 ^ @variable.other.member
                   ^^^ @variable.builtin
    elseif a in b
             ^^ @keyword.operator
        h.i(a; k=:sym)
        ^ @variable
          ^ @function
               ^ @variable.parameter
                 ^ @string.special.symbol
                  ^^^ @string.special.symbol
    end
    for i in 1:10 end
    ^^^ @keyword.control.repeat
          ^^ @keyword.control.repeat
              ^ @operator
                  ^^^ @keyword.control.repeat
    @show "a$(x)\n"
    ^ @function.macro
     ^^^^ @function.macro
            ^ @punctuation.special
                ^^ @constant.character.escape
    try x .+= y' catch e end
    ^^^ @keyword.control.exception
          ^^^ @operator
               ^ @operator
                 ^^^^^ @keyword.control.exception
    map(q -> q^2, xs) |> sum
    ^^^ @function
          ^^ @operator
             ^ @variable.parameter
                      ^^ @operator
                         ^^^ @function
end
^^^ @keyword.function
z = a ? 'c' : r"a"
      ^ @operator
        ^^^ @constant.character
            ^ @operator
              ^ @function.macro
v = Point(nothing, true)
    ^^^^^ @constructor
          ^^^^^^^ @constant.builtin
                   ^^^^ @constant.builtin.boolean
end
^^^ @keyword.storage.type
# note
^^^^^^ @comment.line
