package config
^ @keyword.storage.type
        ^^^^^^ @namespace

import "strings"
^ @keyword.control.import
       ^^^^^^^^^ @string.special.path

let limit = 10
^ @keyword.storage.type
            ^^ @constant.numeric.integer

#Person: {
^ @type
       ^ @punctuation.delimiter
	name:  string & strings.MinRunes(1)
 ^ @variable.other.member
        ^^^^^^ @type.builtin
               ^ @operator
                         ^^^^^^^^ @function
	age?:  int | *null
        ^^^ @type.builtin
            ^ @operator
               ^^^^ @constant.builtin
	admin: true
        ^^^^ @constant.builtin.boolean
	size: 1.5
       ^^^ @constant.numeric.float
	if age > 1 {
 ^ @keyword.control.conditional
        ^ @operator
		label: "a\n"
           ^^ @constant.character.escape
	}
	list: [for x in [1, 2] {x}]
        ^^^ @keyword.control.repeat
              ^^ @keyword.control.repeat
}
