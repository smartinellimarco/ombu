defmodule Foo.Bar do
^^^^^^^^^ @keyword.storage.type
          ^^^^^^^ @namespace
                  ^^ @keyword
  @moduledoc "a"
  ^^^^^^^^^^ @comment.block.documentation
  use Gen
  ^^^ @keyword.control.import
      ^^^ @namespace
  alias A.{B, C}
  ^^^^^ @keyword.control.import
  @limit 10
  ^^^^^^ @attribute
         ^^ @constant.numeric.integer
  @spec run(integer) :: atom
  ^^^^^ @attribute
            ^^^^^^^ @variable

  def run(a, b \\ nil) when a > 1.5 do
  ^^^ @keyword.function
      ^^^ @function
          ^ @variable.parameter
             ^ @variable.parameter
                  ^^^ @constant.builtin
                       ^^^^ @keyword.operator
                                ^^^ @constant.numeric.float
    {:ok, x} = go(a, b, key: :value)
    ^ @punctuation.bracket
     ^^^ @string.special.symbol
          ^ @variable
             ^ @operator
               ^^ @function
                  ^ @variable.parameter
                     ^ @variable
                        ^^^^ @string.special.symbol
                             ^^^^^^ @string.special.symbol
    x.name |> Enum.map(fn y -> y + a end)
    ^ @variable
      ^^^^ @variable.other.member
           ^^ @operator
              ^^^^ @namespace
                   ^^^ @function
                       ^^ @keyword.function
                          ^ @variable.parameter
                            ^^ @operator
                               ^ @variable.parameter
                                     ^^^ @keyword
    if true do "b«#{x}"» else 'c' end
    ^^ @keyword.control.conditional
       ^^^^ @constant.builtin.boolean
               ^^^ @string
                     ^ @punctuation.special
                         ^^^^ @keyword.control.conditional
                              ^^^ @string
    case a do _ -> @limit end
    ^^^^ @keyword.control.conditional
              ^ @variable.parameter
                   ^^^^^^ @attribute
    for i <- [1, 2], do: %User{id: i}
    ^^^ @keyword.control.repeat
          ^^ @operator
                         ^ @punctuation.special
                          ^^^^ @type
                               ^^^ @string.special.symbol
    &run/2
     ^^^ @function
    raise ~r/a/
    ^^^^^ @keyword.control.exception
          ^^ @string.special
    ~w(a b)
    ^^ @string.special
  end
  ^^^ @keyword
  defp other, do: __MODULE__
  ^^^^ @keyword.function
       ^^^^^ @function
                  ^^^^^^^^^^ @constant.builtin
end
# note
^^^^^^ @comment.line
