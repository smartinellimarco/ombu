module main
^^^^^^ @keyword.storage.type
       ^^^^ @namespace
import os { ls }
^^^^^^ @keyword.control.import
       ^^ @namespace
import net.http as h
       ^^^ @namespace
           ^^^^ @namespace
                ^^ @keyword.control.import
                   ^ @namespace
const max = 10
^^^^^ @keyword.storage.type
      ^^^ @constant
            ^^ @constant.numeric.integer
@[inline]
^^ @attribute
  ^^^^^^ @attribute
        ^ @attribute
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
                                       ^^^ @operator
                                                  ^ @operator
	mut x := 1
       ^^ @operator
	if x > 1 && !ok { return p.name } else { println('a ${x}\n') }
 ^^ @keyword.control.conditional
      ^ @operator
          ^^ @operator
                   ^^^^^^ @keyword.control.return
                            ^^^^ @variable.other.member
                                   ^^^^ @keyword.control.conditional
                                          ^^^^^^^ @function.builtin
                                                  ^^^ @string
                                                     ^^ @punctuation.special
                                                        ^ @punctuation.special
                                                         ^^ @constant.character.escape
	for i in 0 .. 10 { continue }
 ^^^ @keyword.control.repeat
       ^^ @keyword.control.repeat
            ^^ @operator
                    ^^^^^^^^ @keyword.control.repeat
	match x { 1 { } else { } }
 ^^^^^ @keyword.control.conditional
	y := foo() or { panic(err) }
      ^^^ @function
            ^^ @keyword.control.exception
                 ^^^^^ @keyword.control.exception
                       ^^^ @variable.builtin
	w := [1, 2.5, `c`]
          ^^^ @constant.numeric.float
               ^^^ @constant.character
	p2 := Person{ name: 'x' }
               ^^^^ @variable.other.member
	go run()
 ^^ @keyword.control
	unsafe { }
 ^^^^^^ @keyword
	defer { }
 ^^^^^ @keyword
	assert x == 1
 ^^^^^^ @keyword.control.exception
          ^^ @operator
	a.filter(it > 2)
   ^^^^^^ @function.method
          ^^ @variable.builtin
	$if windows { }
 ^^^ @keyword.control.conditional
     ^^^^^^^ @constant.builtin
	return none
        ^^^^ @constant.builtin
}
struct Person {
^^^^^^ @keyword.storage.type
       ^^^^^^ @type
mut:
^^^ @keyword.storage.modifier
	name string
 ^^^^ @variable.other.member
}
enum Color { red green }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^ @type.enum.variant
interface Foo { bar(x int) string }
^^^^^^^^^ @keyword.storage.type
          ^^^ @type
                ^^^ @function.method
type Num = int | f32
^^^^ @keyword.storage.type
     ^^^ @type
               ^ @operator
// note
^^^^^^^ @comment.line
