package shop.orders["old"]
^^^^^^^ @keyword.control.import
        ^^^^ @namespace
             ^^^^^^ @namespace
                    ^^^^^ @string

import rego.v1
^^^^^^ @keyword.control.import
       ^^^^ @namespace
            ^^ @namespace
import data.lib.prices as p
       ^^^^ @variable.builtin
            ^^^ @namespace
                ^^^^^^ @namespace
                       ^^ @keyword
                          ^ @variable

default discount(_) := 0
^^^^^^^ @keyword
        ^^^^^^^^ @function
                 ^ @variable.builtin
                    ^^ @operator
                       ^ @constant.numeric.integer

total(order, _) := sum([p.of(item) | some item in order.items]) if {
^^^^^ @function
      ^^^^^ @variable.parameter
                   ^^^ @function.builtin
                        ^ @namespace
                          ^^ @function
                             ^^^^ @variable
                                     ^^^^ @keyword.control.repeat
                                               ^^ @keyword.operator
                                                        ^^^^^ @variable.other.member
                                                                ^^ @keyword.control.conditional
	count(order.items) > 1e3
 ^^^^^ @function.builtin
                    ^ @operator
                      ^^^ @constant.numeric.float
	not {
 ^^^ @keyword.operator
		some i, item in order.items
       ^ @variable
		item.price == null
       ^^^^^ @variable.other.member
             ^^ @operator
                ^^^^ @constant.builtin
	}
	order.kind in {"web", `shop`} or { order.free }
       ^^^^ @variable.other.member
                ^^^^^ @string
                       ^^^^^^ @string
                               ^^ @keyword.operator
                                          ^^^^ @variable.other.member
} else := -1.5
  ^^^^ @keyword.control.conditional
          ^ @operator
           ^^^ @constant.numeric.float

errors[key].text contains $"order {id} is \"late\"" if {
^^^^^^ @variable
       ^^^ @variable
            ^^^^ @function
                 ^^^^^^^^ @keyword
                          ^^^^^^^ @string
                                   ^^ @variable
                                       ^^ @string
                                          ^^ @constant.character.escape
                                            ^^^^ @string
                                                  ^ @string
	some key, id in input.late
                 ^^^^^ @variable.builtin
                       ^^^^ @variable.other.member
	time.now_ns() - io.jwt.decode(id) >= 10
 ^^^^ @namespace
      ^^^^^^ @function
                 ^^ @namespace
                    ^^^ @namespace
                        ^^^^^^ @function
                                   ^^ @operator
                                      ^^ @constant.numeric.integer
	contains(id, "a") with input.late as {"b": 1}
 ^^^^^^^^ @function.builtin
              ^^^ @string
                   ^^^^ @keyword
                                       ^ @variable.other.member
                                        ^ @variable.other.member
                                            ^ @constant.numeric.integer
}

names := {"a", "b"} | {n: true | n := p.names[_]}
^^^^^ @function
               ^^^ @string
                    ^ @operator
                       ^ @variable
                          ^^^^ @constant.builtin.boolean
                                        ^^^^^ @variable.other.member
v0(x) = y { y := x } { y := set() }
^^ @function
   ^ @variable.parameter
      ^ @operator
        ^ @variable
                            ^^^ @function.builtin
