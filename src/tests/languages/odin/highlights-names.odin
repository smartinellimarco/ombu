package main
^^^^^^^ @keyword.storage.type
        ^^^^ @namespace
import rl "vendor:raylib"
^^^^^^ @keyword.control.import
       ^^ @namespace
          ^^^^^^^^^^^^^^^ @string.special.path
MAX :: 10
^^^ @constant
    ^^ @punctuation.delimiter
       ^^ @constant.numeric.integer
Vec :: distinct [3]f32
^^^ @type
       ^^^^^^^^ @keyword.storage.modifier
                ^ @punctuation.bracket
                   ^^^ @type.builtin
Player :: struct($T: typeid) #packed { x: T, using y: ^int }
^^^^^^ @type
          ^^^^^^ @keyword.storage.type
                 ^ @punctuation.special
                  ^ @type.parameter
                             ^^^^^^^ @keyword.directive
                                       ^ @variable.other.member
                                             ^^^^^ @keyword.storage.modifier
                                                      ^ @operator
Event :: enum u8 { Hit, Miss = 2 }
^^^^^ @type
         ^^^^ @keyword.storage.type
                   ^^^ @type.enum.variant
add :: proc "contextless" (a, b: int, c := 1) -> (r: int) {
^^^ @function
    ^^ @punctuation.delimiter
       ^^^^ @keyword.function
            ^^^^^^^^^^^^^ @string.special
                           ^ @variable.parameter
                                      ^ @variable.parameter
                                              ^^ @operator
                                                  ^ @variable.parameter
	x := a + b
   ^^ @operator
      ^ @variable.parameter
        ^ @operator
	defer delete(y)
 ^^^^^ @keyword
       ^^^^^^ @function.builtin
	if x > 1 && !ok { return x, true } else { fallthrough }
 ^^ @keyword.control.conditional
          ^^ @operator
             ^ @operator
                   ^^^^^^ @keyword.control.return
                             ^^^^ @constant.builtin.boolean
                                    ^^^^ @keyword.control.conditional
                                           ^^^^^^^^^^^ @keyword.control.conditional
	for i in 0..<10 { continue }
 ^^^ @keyword.control.repeat
       ^^ @keyword.control.repeat
           ^^^ @operator
                   ^^^^^^^^ @keyword.control.repeat
	switch v { case int: fmt.println("a\n", 'c') }
 ^^^^^^ @keyword.control.conditional
            ^^^^ @keyword.control.conditional
                          ^^^^^^^ @function.method
                                    ^^ @constant.character.escape
                                         ^^^ @constant.character
	z := cast(f32)a
      ^^^^ @keyword.operator
	p := Player{x = 1}
      ^^^^^^ @type
             ^ @variable.other.member
	when ODIN_OS == .Windows { foo() or_return }
 ^^^^ @keyword.control.conditional
      ^^^^^^^ @constant
                  ^^^^^^^ @type.enum.variant
                                  ^^^^^^^^^ @keyword.control.return
	w := a if b else c
        ^^ @keyword.control.conditional
             ^^^^ @keyword.control.conditional
	context.allocator = nil
 ^^^^^^^ @variable.builtin
         ^^^^^^^^^ @variable.other.member
                     ^^^ @constant.builtin
	d^ = ---
  ^ @operator
      ^^^ @constant.builtin
}
@(test) t :: proc() { }
^ @attribute
  ^^^^ @attribute
// note
^^^^^^^ @comment.line
/* note */
^^^^^^^^^^ @comment.block
