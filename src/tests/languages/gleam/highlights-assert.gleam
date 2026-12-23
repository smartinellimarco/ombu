pub fn main() {
  assert Ok(i) == parse_int("123")
  ^ @keyword.control.exception
         ^^ @type.enum.variant
           ^ @punctuation.bracket
            ^ @variable
             ^ @punctuation.bracket
               ^ @operator
                  ^^^^^^^^^ @function
                           ^ @punctuation.bracket
                            ^^^^^ @string
                                 ^ @punctuation.bracket
}
