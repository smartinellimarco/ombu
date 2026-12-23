app [main!] { pf: platform "../basic/main.roc", json: "./json.roc" }
^^^ @keyword
     ^^^^ @variable
         ^ @variable
              ^^ @namespace
                  ^^^^^^^^ @keyword
                           ^^^^^^^^^^^^^^^^^^^ @string.special.url
                                                ^^^^ @namespace
                                                      ^^^^^^^^^^^^ @string.special.url

import pf.Stdout
^^^^^^ @keyword.control.import
          ^^^^^^ @namespace
import json.Json.Parser as Reader exposing [read, Cursor]
            ^^^^ @namespace
                 ^^^^^^ @namespace
                        ^^ @keyword.control.import
                           ^^^^^^ @namespace
                                  ^^^^^^^^ @keyword.control.import
                                            ^^^^ @variable
                                                  ^^^^^^ @type
import "names.txt" as names : Str
       ^^^^^^^^^^^ @string.special.path
                      ^^^^^ @variable
                              ^^^ @type.builtin
import ../lib/Tools.Text
          ^^^ @variable
              ^^^^^ @namespace
                    ^^^^ @namespace

## The shape of a **box**.
^^ @comment.line.documentation
   ^^^ @comment.line.documentation
       ^^^^^ @comment.line.documentation
             ^^ @comment.line.documentation
                ^ @comment.line.documentation
                  ^ @punctuation.bracket
                    ^^^ @markup.bold
                         ^ @comment.line.documentation
Shape := [Circle(F64), Square({ side : F64 }), Empty].{
^^^^^ @type
      ^^ @operator
          ^^^^^^ @type.enum.variant
                 ^^^ @type.builtin
                       ^^^^^^ @type.enum.variant
                                ^^^^ @variable.other.member
                                               ^^^^^ @type.enum.variant
                                                     ^ @punctuation.bracket
	area : Shape -> F64
 ^^^^ @function
              ^^ @operator
	area = |shape| match shape {
      ^ @operator
        ^ @punctuation.bracket
         ^^^^^ @variable.parameter
                ^^^^^ @keyword.control.conditional
		Circle(radius) => 3.14 * radius^2
         ^^^^^^ @variable
                 ^^ @operator
                    ^^^^ @constant.numeric.float
                         ^ @operator
                                 ^ @operator
                                  ^ @constant.numeric.integer
		Shape.Square({ side }) if side > 0 => side * side
  ^^^^^ @namespace
                 ^^^^ @variable
                         ^^ @keyword.control.conditional
                                 ^ @operator
                                   ^ @constant.numeric.integer
		Circle(1) as small => small.size()
         ^ @constant.numeric.integer
            ^^ @keyword.operator
               ^^^^^ @variable
                              ^^^^ @function.method
		Empty | Circle(2) => 1
        ^ @operator
		_ => 0.0
  ^ @variable.builtin
       ^^^ @constant.numeric.float
	}
	is_eq : _
 ^^^^^ @function
         ^ @type.builtin
}

# a type nobody sees inside of
^ @comment.line
  ^ @comment.line
    ^^^^ @comment.line
         ^^^^^^ @comment.line
                ^^^^ @comment.line
                     ^^^^^^ @comment.line
                            ^^ @comment.line
Username :: Str
^^^^^^^^ @type
         ^^ @operator
Pair(a, b) : (a, b)
^^^^ @type
     ^ @type.parameter
        ^ @type.parameter
Open(others) : [Red, Green, ..others]
^^^^ @type
     ^^^^^^ @type.parameter
                ^^^ @type.enum.variant
                     ^^^^^ @type.enum.variant
                            ^^ @operator
User : { name : Str, age ?: U8, tags : List(Str) ?? [], greet : Str, I64 -> Bool, .. }
^^^^ @type
         ^^^^ @variable.other.member
                     ^^^ @variable.other.member
                         ^^ @operator
                            ^^ @type.builtin
                                ^^^^ @variable.other.member
                                       ^^^^ @type.builtin
                                                 ^^ @operator
                                                        ^^^^^ @variable.other.member
                                                                     ^^^ @type.builtin
                                                                            ^^^^ @type.builtin

stringify : e, List(e) -> Str where [e.to_str : e -> Str]
^^^^^^^^^ @function
            ^ @type.parameter
                              ^^^^^ @keyword
                                       ^^^^^^ @function.method
stringify = |value, _all| value.to_str()
             ^^^^^ @variable.parameter
                    ^^^^ @variable.parameter

total! : List(I64) => Try(I64, [Failed(Str), ..])
^^^^^ @function
     ^ @function
                      ^^^ @type.builtin
                                ^^^^^^ @type.enum.variant
total! = |nums| {
          ^^^^ @variable.parameter
	var $sum = 0
 ^^^ @keyword.storage.type
     ^^^^ @variable
	for num in nums {
 ^^^ @keyword.control.repeat
     ^^^ @variable
         ^^ @keyword.control.repeat
		$sum = $sum + num
              ^ @operator
	}
	while !done and $sum <= 0x1F or $sum != -3 {
 ^^^^^ @keyword.control.repeat
       ^ @operator
        ^^^^ @variable
             ^^^ @keyword.operator
                      ^^ @operator
                         ^^^^ @constant.numeric.integer
                              ^^ @keyword.operator
                                      ^^ @operator
                                         ^^ @constant.numeric.integer
		break
  ^^^^^ @keyword.control.repeat
	}
	expect $sum == 15
 ^^^^^^ @keyword
             ^^ @operator
                ^^ @constant.numeric.integer
	first = nums.first()? ?? 1.U8
 ^^^^^ @variable
              ^^^^^ @function.method
                     ^ @operator
                          ^^^^ @constant.numeric.integer
	dbg first
 ^^^ @keyword
	if first == 1 {
		return Err(Failed("none: ${Str.inspect(first)}\n"))
  ^^^^^^ @keyword.control.return
         ^^^ @type.enum.variant
                    ^^^^^^ @string
                           ^ @punctuation.special
                            ^ @punctuation.special
                             ^^^ @namespace
                                 ^^^^^^^ @function
                                                ^^ @constant.character.escape
                                                  ^ @string
	} else if first // 2 == 1e3 % 5 {
   ^^^^ @keyword.control.conditional
                 ^^ @operator
                         ^^^ @constant.numeric.float
                             ^ @operator
                               ^ @constant.numeric.integer
		crash "never"
  ^^^^^ @keyword.control.exception
        ^^^^^^^ @string
	} else {
		Ok($sum)
  ^^ @type.enum.variant
	}
}

update = |{ name, age: years, ..rest }, (x, y), [head, ..]| {
^^^^^^ @function
            ^^^^ @variable.parameter
                       ^^^^^ @variable.parameter
                                ^^^^ @variable.parameter
                                         ^ @variable.parameter
                                            ^ @variable.parameter
                                                 ^^^^ @variable.parameter
	joined = name |> Str.concat("!")
 ^^^^^^ @variable
               ^^ @operator
                      ^^^^^^ @function
                             ^^^ @string
	arrow = "a"->join(joined)
 ^^^^^ @variable
         ^^^ @string
              ^^^^ @function
	{ ..rest, name, age: years + 1, letter: 'a', flag: Bool.True, pair: (x, y).0, sum: 2.5.F64 }
                                 ^^^^^^ @variable.other.member
                                         ^^^ @constant.character
                                              ^^^^ @variable.other.member
                                                    ^^^^ @namespace
                                                         ^^^^ @constant.builtin.boolean
                                                               ^^^^ @variable.other.member
                                                                               ^^^ @variable.other.member
                                                                                    ^^^^^^^ @constant.numeric.float
}

later = |_| ...
^^^^^ @function
            ^^^ @keyword.control.exception
text =
^^^^ @variable
	\\one ${later({}).name}
 ^^^^^ @string
	\\two \t
 ^^^^^ @string
       ^^ @constant.character.escape

route = match path {
^^^^^ @variable
              ^^^^ @variable
	"/users/${id}" => id
 ^^^^^^^^ @string
           ^^ @variable
	[] => rest.name
       ^^^^ @variable
	other => other
 ^^^^^ @variable
}

kinds = |shape| {
^^^^^ @function
	sorted = names |> sort
 ^^^^^^ @variable
                   ^^^^ @function
	small = Shape.(1)
         ^^^^^ @type.enum.variant
	wide = Shape.{ side: 1 }
 ^^^^ @variable
	name = small.?name
 ^^^^ @variable
             ^^ @operator
	typed = "b".Utf8
 ^^^^^ @variable
         ^^^ @string
            ^ @type
             ^^^^ @type
	built = { a: 1, b: _ }.Builder
 ^^^^^ @variable
           ^ @variable.other.member
                 ^ @variable.other.member
                        ^^^^^^^ @type
	negative = -(built) * (-1)
 ^^^^^^^^ @variable
            ^ @operator
	known = match name {
 ^^^^^ @variable
		true => names
  ^^^^ @constant.builtin.boolean
		"${prefix}/users" => 2
     ^^^^^^ @variable
            ^^^^^^^ @string
		"/${user}/a${rest}" => 2
  ^^ @string
      ^^^^ @variable
           ^^ @string
		Shape.(inner) => inner
         ^^^^^ @variable
		Shape.{ side } => side
		(one) => one
   ^^^ @variable
		first & second => first or second
        ^ @operator
          ^^^^^^ @variable
	}
	fold(sorted, (+), (and))
 ^^^^ @function
}
