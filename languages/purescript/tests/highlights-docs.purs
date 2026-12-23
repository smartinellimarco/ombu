module A where
^^^^^^ @keyword.storage.type
       ^ @namespace
         ^^^^^ @keyword

-- | Turns *a* lamp on.
^^^^^^^^^^^ @comment.line.documentation
            ^ @markup.italic
               ^^^^^^^^ @comment.line.documentation
-- |
^^^^ @comment.line.documentation
-- | - `one`
^^^^ @comment.line.documentation
     ^^ @markup.list.unnumbered
        ^^^ @markup.raw.inline
a = 1
^ @variable
  ^ @operator
    ^ @constant.numeric.integer

-- | ```
^^^^ @comment.line.documentation
b = 2
^ @variable
  ^ @operator
    ^ @constant.numeric.integer

-- | The *next*
^^^^^^^^^ @comment.line.documentation
          ^^^^ @markup.italic
c = 3
^ @variable
  ^ @operator
    ^ @constant.numeric.integer
