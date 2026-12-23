#' doc
^^^^^^ @comment.line.documentation
run <- function(x, y = 1L, ...) {
^^^ @function
    ^^ @operator
       ^^^^^^^^ @keyword.function
                ^ @variable.parameter
                   ^ @variable.parameter
                     ^ @operator
                       ^^ @constant.numeric.integer
                           ^^^ @variable.builtin
  if (is.null(x) && TRUE) {
  ^^ @keyword.control.conditional
      ^^^^^^^ @function
                 ^^ @operator
                    ^^^^ @constant.builtin.boolean
    return(2.5)
    ^^^^^^ @keyword.control.return
           ^^^ @constant.numeric.float
  } else stop("a\n")
    ^^^^ @keyword.control.conditional
         ^^^^ @keyword.control.exception
                ^^ @constant.character.escape
  for (i in 1:10) next
  ^^^ @keyword.control.repeat
         ^^ @keyword.control.repeat
             ^ @operator
                  ^^^^ @keyword.control.repeat
  x$name |> dplyr::filter(n = NULL)
   ^ @operator
    ^^^^ @variable.other.member
         ^^ @operator
            ^^^^^ @namespace
                 ^^ @punctuation.delimiter
                   ^^^^^^ @function
                          ^ @variable.parameter
                              ^^^^ @constant.builtin
}
library(dplyr)
^^^^^^^ @keyword.control.import
f <- \(x) x[[1]]
     ^ @keyword.function
self$go(NA)
     ^^ @function.method
        ^^ @constant.builtin
# note
^^^^^^ @comment.line
