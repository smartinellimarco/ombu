init <- 1
  ^ @variable
      ^ @operator
        ^ @constant.numeric.float

r"{(\1\2)}" -> `%r%`
   ^ @string
            ^ @operator
                ^ @variable


foo <- c(1L, 2L)
       ^ @function
         ^ @constant.numeric.integer

b <- list(TRUE, FALSE, NA, Inf)
           ^ @constant.builtin.boolean
                 ^ @constant.builtin.boolean
                       ^ @constant.builtin
                            ^ @constant.numeric.float

b <- list(name = "r", version = R.version$major)
           ^ @variable.parameter
                  ^ @string
                                         ^ @operator
                                            ^ @variable.other.member

Lang$new(name = "r")$print()
      ^ @function.method

for(i in 1:10) {
^ @keyword.control.repeat
       ^ @keyword.control.repeat
}

add <- function(a, b = 1, ...) {
         ^ @keyword.function
                ^ @variable.parameter
                   ^ @variable.parameter
                          ^ @variable.builtin
  return(a + b)
  ^ @keyword.control.return
}

base::letters
  ^ @namespace
         ^ @variable
