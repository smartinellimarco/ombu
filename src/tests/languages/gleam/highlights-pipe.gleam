pub fn run() {
  1
  ^ @constant.numeric.integer
  |> add(_, 2)
  ^ @operator
     ^^^ @function
        ^ @punctuation.bracket
         ^ @variable.builtin
          ^ @punctuation.delimiter
            ^ @constant.numeric.integer
             ^ @punctuation.bracket
  |> add(3)
  ^ @operator
     ^^^ @function
        ^ @punctuation.bracket
         ^ @constant.numeric.integer
          ^ @punctuation.bracket
}
