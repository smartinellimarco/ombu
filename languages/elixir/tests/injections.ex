@doc "a *b*"
^^^^^^ @elixir
      ^^^^^ @markdown_inline
           ^ @elixir
a = ~r/[a-z]+/
^^^^^^^ @elixir
       ^^^^^^ @regex
             ^ @elixir
b = ~j({"a": 1})
^^^^^^^ @elixir
       ^^^^^^^^ @json
               ^ @elixir
# TODO
^^^^^^ @comment
a = ~r/\(a#{b}\/c/
^^^^^^^ @elixir
       ^^^ @regex
          ^^^^ @elixir
              ^^^ @regex
                 ^ @elixir
