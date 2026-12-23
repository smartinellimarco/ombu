# a
^^^ @comment.around
^^^ @comment.inside
defmodule A do
^ @class.around +10
^ @definition.module +10
          ^ @name
          ^ @parameter.around
          ^ @parameter.inside
            ^ @class.inside +10
            ^ @fold +10
  def b(c, d) do
  ^ @definition.function +2
  ^ @function.around +2
      ^ @name
      ^^^^^^^ @parameter.around
      ^^^^^^^ @parameter.inside
        ^ @parameter.inside
        ^^ @parameter.around
           ^ @parameter.around
           ^ @parameter.inside
              ^ @fold +2
              ^ @function.inside +2
    e(c, 1)
      ^ @parameter.inside
      ^^ @parameter.around
         ^ @parameter.around
         ^ @parameter.inside
  end

  def f, do: 1
  ^^^^^^^^^^^^ @definition.function
  ^^^^^^^^^^^^ @function.around
      ^ @name
      ^ @parameter.inside
      ^^ @parameter.around
         ^^^^^ @entry.around
         ^^^^^ @parameter.around
         ^^^^^ @parameter.inside
             ^ @entry.inside
             ^ @function.inside

  test "g" do
  ^ @test.around +2
       ^^^ @parameter.around
       ^^^ @parameter.inside
           ^ @fold +2
           ^ @test.inside +2
    Enum.map([1, 2], fn x -> x end)
             ^^^^^^ @parameter.inside
             ^^^^^^^ @parameter.around
              ^ @entry.inside
              ^^ @entry.around
                 ^ @entry.around
                 ^ @entry.inside
                     ^^^^^^^^^^^^^ @function.around
                     ^^^^^^^^^^^^^ @parameter.around
                     ^^^^^^^^^^^^^ @parameter.inside
                        ^ @parameter.around
                        ^ @parameter.inside
                        ^^^^^^ @entry.around
                             ^ @entry.inside
                             ^ @function.inside
  end
end
