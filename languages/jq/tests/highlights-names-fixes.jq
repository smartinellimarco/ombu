module {name: "shop", "version": 1.5};
^^^^^^ @keyword.control.import
        ^^^^ @variable.other.member
              ^^^^^^ @string
                      ^ @variable.other.member
                       ^^^^^^^ @variable.other.member
                                 ^^^ @constant.numeric.float
include "lib/prices" {search: "./"};
^^^^^^^ @keyword.control.import
        ^^^^^^^^^^^^ @string
                      ^^^^^^ @variable.other.member
                              ^^^^ @string
import "data/rates" as $rates;
^^^^^^ @keyword.control.import
       ^^^^^^^^^^^^ @string
                    ^^ @keyword
                       ^^^^^^ @variable

def total($cart; tax): $cart | map(.price * (.count // 1)) | add + tax;
^^^ @keyword.function
    ^^^^^ @function
          ^^^^^ @variable.parameter
                 ^^^ @variable.parameter
                             ^ @operator
                               ^^^ @function.builtin
                                    ^^^^^ @variable.other.member
                                          ^ @operator
                                              ^^^^^ @variable.other.member
                                                    ^^ @operator
                                                       ^ @constant.numeric.integer
                                                             ^^^ @function.builtin
                                                                 ^ @operator
def _low: -0.5e-3;
    ^^^^ @function
          ^ @operator
           ^^^^^^ @constant.numeric.float

. as {items: [$first, {$id}], "name": $name} ?// [$first]
      ^^^^^ @variable.other.member
              ^^^^^^ @variable
                       ^^^ @variable
                                      ^^^^^ @variable
                                             ^^^ @operator
| def twice: . * 2; $first.price?.usd | twice
      ^^^^^ @function
                 ^ @constant.numeric.integer
                                ^ @operator
                                  ^^^ @variable.other.member
| {if: .end, "a b": $rates::rates[0], (.key): 1 | tostring, @base64 "k\(.k)": null, $id, name}
   ^^ @variable.other.member
        ^^^ @variable.other.member
              ^ @variable.other.member
                ^ @variable.other.member
                          ^^ @variable
                            ^^^^^ @variable
                                  ^ @constant.numeric.integer
                                        ^^^ @variable.other.member
                                                  ^^^^^^^^ @function.builtin
                                                            ^^^^^^^ @attribute
                                                                     ^ @variable.other.member
                                                                      ^^ @punctuation.special
                                                                          ^ @punctuation.special
                                                                              ^^^^ @constant.builtin
| .["x"]."y z"[1:-1][:2] |= not
    ^^^ @string
          ^ @variable.other.member
            ^ @variable.other.member
                         ^^ @operator
                            ^^^ @function.builtin
| try -(.a - 1) catch "broken \u00e9 \(.message | @json "<\(.)>")"
  ^^^ @keyword.control.exception
                ^^^^^ @keyword.control.exception
                      ^^^^^^^ @string
                              ^^^^^^ @constant.character.escape
                                        ^^^^^^^ @variable.other.member
                                                  ^^^^^ @attribute
                                                        ^^ @string
                                                              ^^ @string
                                                                 ^ @string
| foreach range(0; 10) as $n (null; . + $n; select(. != 3 and $n >= 2))
  ^^^^^^^ @keyword.control.repeat
          ^^^^^ @function.builtin
                   ^^ @constant.numeric.integer
                          ^^ @variable
                                            ^^^^^^ @function.builtin
                                                     ^^ @operator
                                                        ^ @constant.numeric.integer
                                                          ^^^ @keyword.operator
                                                                 ^^ @operator
| if .done then empty end
  ^^ @keyword.control.conditional
      ^^^^ @variable.other.member
           ^^^^ @keyword.control.conditional
                ^^^^^ @function.builtin
                      ^^^ @keyword.control.conditional
| label $out | .[]? | if . == false then break $out else ..|numbers end
  ^^^^^ @keyword
        ^^^^ @label
                           ^^ @operator
                              ^^^^^ @constant.builtin.boolean
                                         ^^^^^ @keyword.control.repeat
                                                    ^^^^ @keyword.control.conditional
                                                         ^^^ @operator
                                                            ^^^^^^^ @function.builtin
| "two
  ^^^^ @string
lines" as $text | capture("(?<year>\\d+)-x"; "g")
^^^^^^ @string
          ^^^^^ @variable
                  ^^^^^^^ @function.builtin
                            ^ @punctuation.bracket
                             ^ @punctuation.bracket
                              ^^^^ @label
                                  ^ @punctuation.bracket
                                   ^^^ @constant.character.escape
                                      ^ @operator
                                        ^^^ @string
                                             ^^^ @string
