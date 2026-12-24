@test "a $b" {
^^^^^ @keyword.function
      ^^^ @string
          ^ @variable
           ^ @string
  run c
  ^^^ @function
      ^ @variable.parameter
}

@test d { true; }
^^^^^ @keyword.function
          ^^^^ @function.builtin
