@doc "a *b*"
        ^ @markdown_inline
a = ~r/[a-z]+/
       ^^^^^ @regex
b = ~j({"a": 1})
             ^ @json
# TODO
  ^^^^ @comment
