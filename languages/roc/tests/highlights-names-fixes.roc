import ../shapes.Circle as Circle
^^^^^^ @keyword.control.import
          ^^^^^^ @variable
                 ^^^^^^ @namespace
                        ^^ @keyword.control.import

show : a, k -> Str where a implements Inspect & Hash, k implements Key
^^^^ @function
       ^ @type.parameter
          ^ @type.parameter
            ^^ @operator
               ^^^ @type.builtin
                   ^^^^^ @keyword
                           ^^^^^^^^^^ @keyword
                                      ^^^^^^^ @type
                                              ^ @operator
                                                ^^^^ @type
                                                                   ^^^ @type

area = |shape| match shape {
^^^^ @function
     ^ @operator
       ^ @punctuation.bracket
        ^^^^^ @variable.parameter
               ^^^^^ @keyword.control.conditional
	Circle(0 | 1) => 1
 ^^^^^^ @type.enum.variant
        ^ @constant.numeric.integer
          ^ @operator
            ^ @constant.numeric.integer
               ^^ @operator
	{ side ?? 2 } => side
   ^^^^ @variable
        ^^ @operator
           ^ @constant.numeric.integer
	_ => 0
 ^ @variable.builtin
}

late = |shape| {
^^^^ @function
	Local : { side : U64 }
 ^^^^^ @type
           ^^^^ @variable.other.member
                  ^^^ @type.builtin
	{ side } = shape
	number = 1
 ^^^^^^ @variable
	list.map(|| number)
 ^^^^ @variable
      ^^^ @function.method
}

price = "\$count: ${count}"
^^^^^ @variable
        ^ @string
         ^^ @constant.character.escape
           ^^^^^^ @string
                  ^ @punctuation.special
                   ^ @punctuation.special
                    ^^^^^ @variable
