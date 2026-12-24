module main
^^^^^^ @keyword.storage.type
       ^^^^ @namespace
import os { ls }
^^^^^^ @keyword.control.import
       ^^ @namespace
            ^^ @variable
import net.http as h
^^^^^^ @keyword.control.import
       ^^^ @namespace
           ^^^^ @namespace
                ^^ @keyword.control.import
                   ^ @namespace
const max = 10
^^^^^ @keyword.storage.type
      ^^^ @constant
          ^ @operator
            ^^ @constant.numeric.integer
@[inline]
^^^^^^^^^ @attribute
pub fn (mut p Person) name[T](a int, b ...string) !string {
^^^ @keyword.storage.modifier
    ^^ @keyword.function
        ^^^ @keyword.storage.modifier
            ^ @variable.parameter
              ^^^^^^ @type
                      ^^^^ @function.method
                           ^ @type.parameter
                              ^ @variable.parameter
                                ^^^ @type.builtin
                                     ^ @variable.parameter
                                       ^^^ @operator
                                          ^^^^^^ @type.builtin
                                                  ^ @operator
                                                   ^^^^^^ @type.builtin
	mut x := 1
 ^^^ @keyword.storage.modifier
     ^ @variable
       ^^ @operator
          ^ @constant.numeric.integer
	if x > 1 && !ok { return p.name } else { println('a ${x}\n') }
 ^^ @keyword.control.conditional
    ^ @variable
      ^ @operator
        ^ @constant.numeric.integer
          ^^ @operator
             ^ @operator
              ^^ @variable
                   ^^^^^^ @keyword.control.return
                          ^ @variable.parameter
                            ^^^^ @variable.other.member
                                   ^^^^ @keyword.control.conditional
                                          ^^^^^^^ @function.builtin
                                                  ^^^ @string
                                                       ^ @variable
                                                         ^^ @constant.character.escape
                                                           ^ @string
	for i in 0 .. 10 { continue }
 ^^^ @keyword.control.repeat
     ^ @variable
       ^^ @keyword.control.repeat
          ^ @constant.numeric.integer
            ^^ @operator
               ^^ @constant.numeric.integer
                    ^^^^^^^^ @keyword.control.repeat
	match x { 1 { } else { } }
 ^^^^^ @keyword.control.conditional
       ^ @variable
           ^ @constant.numeric.integer
                 ^^^^ @keyword.control.conditional
	y := foo() or { panic(err) }
 ^ @variable
   ^^ @operator
      ^^^ @function
            ^^ @keyword.control.exception
                 ^^^^^ @keyword.control.exception
                       ^^^ @variable.builtin
	w := [1, 2.5, `c`]
 ^ @variable
   ^^ @operator
       ^ @constant.numeric.integer
          ^^^ @constant.numeric.float
               ^^^ @constant.character
	p2 := Person{ name: 'x' }
 ^^ @variable
    ^^ @operator
       ^^^^^^ @type
               ^^^^ @variable.other.member
                     ^^^ @string
	go run()
 ^^ @keyword.control
    ^^^ @function
	unsafe { }
 ^^^^^^ @keyword
	defer { }
 ^^^^^ @keyword
	assert x == 1
 ^^^^^^ @keyword.control.exception
        ^ @variable
          ^^ @operator
             ^ @constant.numeric.integer
	a.filter(it > 2)
 ^ @variable.parameter
   ^^^^^^ @function.method
          ^^ @variable.builtin
             ^ @operator
               ^ @constant.numeric.integer
	$if windows { }
 ^^^ @keyword.control.conditional
     ^^^^^^^ @constant.builtin
	return none
 ^^^^^^ @keyword.control.return
        ^^^^ @constant.builtin
}
struct Person {
^^^^^^ @keyword.storage.type
       ^^^^^^ @type
mut:
^^^ @keyword.storage.modifier
	name string
 ^^^^ @variable.other.member
      ^^^^^^ @type.builtin
}
enum Color { red green }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^ @type.enum.variant
                 ^^^^^ @type.enum.variant
interface Foo { bar(x int) string }
^^^^^^^^^ @keyword.storage.type
          ^^^ @type
                ^^^ @function.method
                    ^ @variable.parameter
                      ^^^ @type.builtin
                           ^^^^^^ @type.builtin
type Num = int | f32
^^^^ @keyword.storage.type
     ^^^ @type
         ^ @operator
           ^^^ @type.builtin
               ^ @operator
                 ^^^ @type.builtin
// note
^^^^^^^ @comment.line
