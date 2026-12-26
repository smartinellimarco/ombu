item.Showable : where [item.to_str : item -> Str]
^^^^ @type.parameter
     ^^^^^^^^ @type
                ^^^^^ @keyword
                       ^^^^ @type.parameter
                            ^^^^^^ @function.method
                                     ^^^^ @type.parameter
                                          ^^ @operator
                                             ^^^ @type.builtin

label : item, () -> () where [item.Showable]
^^^^^ @function
        ^^^^ @type.parameter
                 ^^ @operator
                       ^^^^^ @keyword
                              ^^^^ @type.parameter
                                   ^^^^^^^^ @type
label = |{ name } as whole, _| {
^^^^^ @function
      ^ @operator
           ^^^^ @variable.parameter
                  ^^ @keyword.operator
                     ^^^^^ @variable.parameter
                            ^ @variable.builtin
	for (var $part) in whole {
 ^^^ @keyword.control.repeat
      ^^^ @keyword.storage.type
          ^^^^^ @variable
                 ^^ @keyword.control.repeat
                    ^^^^^ @variable.parameter
		$part = 772.4dec
  ^^^^^ @variable
        ^ @operator
          ^^^^^^^^ @constant.numeric.float
	}
	kind = match name { Ok(text) => text Err(_) => crash "no" }
 ^^^^ @variable
      ^ @operator
        ^^^^^ @keyword.control.conditional
              ^^^^ @variable.parameter
                     ^^ @type.enum.variant
                        ^^^^ @variable
                              ^^ @operator
                                 ^^^^ @variable
                                      ^^^ @type.enum.variant
                                          ^ @variable.builtin
                                             ^^ @operator
                                                ^^^^^ @keyword.control.exception
                                                      ^^^^ @string
	{ ..rest } = { a: 1, }.Cli
   ^^ @operator
     ^^^^ @variable
            ^ @operator
                ^ @variable.other.member
                   ^ @constant.numeric.integer
                       ^^^^ @type
	"$${rest.id} = ${kind}"
 ^^ @string
     ^^^^ @variable
          ^^ @variable.other.member
              ^^ @string
                  ^^^^ @variable
                       ^ @string
}
g! = |s| {
	for! i in s {
 ^^^^ @keyword.control.repeat
      ^ @variable
        ^^ @keyword.control.repeat
           ^ @variable.parameter
		h!(i)
	}
}
