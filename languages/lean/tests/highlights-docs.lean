/-! The *file* -/
^^^^^^^^ @comment.block.documentation
         ^^^^ @markup.italic
               ^^ @comment.block.documentation

/-- Turns *a* lamp on.
^^^^^^^^^^ @comment.block.documentation
           ^ @markup.italic
              ^^^^^^^^ @comment.block.documentation

- `one` -/
^^ @markup.list.unnumbered
   ^^^ @markup.raw.inline
        ^^ @comment.block.documentation
def a := 1
^^^ @keyword.function
    ^ @function
      ^^ @operator
         ^ @constant.numeric.integer

/-! A *section* -/
^^^^^^ @comment.block.documentation
       ^^^^^^^ @markup.italic
                ^^ @comment.block.documentation
/-! ## A title -/
^^^ @comment.block.documentation
    ^^ @markup.heading.marker
       ^^^^^^^^ @markup.heading.2
               ^^ @comment.block.documentation
