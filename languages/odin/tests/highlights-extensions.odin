package a
^^^^^^^ @keyword.storage.type
        ^ @namespace

add :: asm(a: u64) -> (r: u64) [a -> r] { add r, 1 }
^^^ @function
       ^^^ @keyword.function
           ^ @variable.parameter
              ^^^ @type.builtin
                   ^^ @operator
                       ^ @variable.parameter
                          ^^^ @type.builtin

f :: proc "contextless" (x: int = 1) -> (int, bool) {
^ @function
     ^^^^ @keyword.function
          ^^^^^^^^^^^^^ @string.special
                         ^ @variable.parameter
                            ^^^ @type.builtin
                                ^ @operator
                                  ^ @constant.numeric.integer
                                     ^^ @operator
                                         ^^^ @type.builtin
                                              ^^^^ @type.builtin
	a := Maybe(Box(string)){}
 ^ @variable
   ^^ @operator
      ^^^^^ @type
            ^^^ @type
                ^^^^^^ @type.builtin
	b := call(on = 1, #simd[4]f32{1, 2})
 ^ @variable
   ^^ @operator
      ^^^^ @function
           ^^ @variable.parameter
              ^ @operator
                ^ @constant.numeric.integer
                   ^^^^^ @keyword.directive
                         ^ @constant.numeric.integer
                           ^^^ @type.builtin
                               ^ @constant.numeric.integer
                                  ^ @constant.numeric.integer
	#unroll(4, tail = .Yes) for y in a {
 ^^^^^^^^^^^^^^^^^^^^^^^ @keyword.directive
                         ^^^ @keyword.control.repeat
                             ^ @variable
                               ^^ @keyword.control.repeat
                                  ^ @variable
		b %%= 0o0_7
  ^ @variable
    ^^^ @operator
        ^^^^^ @constant.numeric.integer
	}
	c := """
 ^ @variable
   ^^ @operator
      ^^^ @string
	"d"
 ^^^ @string
	"""
 ^^^ @string
}
