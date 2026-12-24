module main
^^^^^^ @keyword.storage.type
       ^^^^ @namespace

import json2 { Any, encode }
^^^^^^ @keyword.control.import
       ^^^^^ @namespace
               ^^^ @variable
                    ^^^^^^ @variable

#flag -lm
^^^^^^^^^ @keyword.directive
#include "a.h"
^^^^^^^^ @keyword.control.import
         ^^^^^ @string.special.path

[deprecated: 'x'; inline]
 ^^^^^^^^^^ @attribute
             ^^^ @string
                  ^^^^^^^ @attribute
fn C.puts(s &char) int
^^ @keyword.function
   ^^^^^^ @function
          ^ @variable.parameter
            ^ @operator
             ^^^^ @type.builtin
                   ^^^ @type.builtin

@[if debug]
^^^^ @attribute
     ^^^^^ @variable
          ^ @attribute
fn (shared c Counter[T]) inc[T](mut a []T, _ ...map[string]?int) !&T {
^^ @keyword.function
    ^^^^^^ @keyword.storage.modifier
           ^ @variable.parameter
             ^^^^^^^ @type
                     ^ @type
                         ^^^ @function.method
                             ^ @type.parameter
                                ^^^ @keyword.storage.modifier
                                    ^ @variable.parameter
                                        ^ @type.parameter
                                           ^ @variable.builtin
                                             ^^^ @operator
                                                ^^^ @type.builtin
                                                    ^^^^^^ @type.builtin
                                                           ^ @operator
                                                            ^^^ @type.builtin
                                                                 ^^ @operator
                                                                   ^ @type.parameter
	C.puts(c'a')
 ^^^^^^ @function
        ^^^^ @string
	a << C.EOF
 ^ @variable.parameter
   ^^ @operator
      ^^^^^ @constant
	b := []int{len: 2, init: index * 2}
 ^ @variable
   ^^ @operator
        ^^^ @type.builtin
            ^^^ @variable.other.member
                 ^ @constant.numeric.integer
                    ^^^^ @variable.other.member
                          ^^^^^ @variable
                                ^ @operator
                                  ^ @constant.numeric.integer
	mut d := &net.http.Request{
 ^^^ @keyword.storage.modifier
     ^ @variable
       ^^ @operator
          ^ @operator
           ^^^ @namespace
               ^^^^ @namespace
                    ^^^^^^^ @type
		url: '${b[0]:05d} ${it}'
  ^^^ @variable.other.member
       ^ @string
          ^ @variable
            ^ @constant.numeric.integer
               ^^^ @string.special
                      ^^ @variable.builtin
                         ^ @string
	}
	d.do[int](1) or { panic(err) }
 ^ @variable
   ^^ @function.method
      ^^^ @type.builtin
           ^ @constant.numeric.integer
              ^^ @keyword.control.exception
                   ^^^^^ @keyword.control.exception
                         ^^^ @variable.builtin
	$if linux && !debug ? {
 ^^^ @keyword.control.conditional
     ^^^^^ @constant.builtin
           ^^ @operator
              ^ @operator
               ^^^^^ @constant.builtin
                     ^ @operator
		println(@FILE)
  ^^^^^^^ @function.builtin
          ^^^^^ @constant.builtin
	} $else $if T is $int {
   ^^^^^ @keyword.control.conditional
         ^^^ @keyword.control.conditional
             ^ @type.parameter
               ^^ @keyword.operator
                  ^^^^ @type.builtin
		x := $embed_file('a')
  ^ @variable
    ^^ @operator
       ^^^^^^^^^^^ @function.macro
                   ^^^ @string
	}
	$for f in T.fields {
 ^^^^ @keyword.control.repeat
      ^ @variable
        ^^ @keyword.control.repeat
           ^ @type.parameter
             ^^^^^^ @type.enum.variant
		e.$(f.name) = none
  ^ @variable
      ^ @variable
        ^^^^ @variable.other.member
              ^ @operator
                ^^^^ @constant.builtin
	}
	outer: for {
 ^^^^^ @label
        ^^^ @keyword.control.repeat
		break outer
  ^^^^^ @keyword.control.repeat
        ^^^^^ @label
	}
	if a !in b && c !is int {
 ^^ @keyword.control.conditional
    ^ @variable.parameter
      ^^^ @keyword.operator
          ^ @variable
            ^^ @operator
               ^ @variable.parameter
                 ^^^ @keyword.operator
                     ^^^ @type.builtin
		lock c {
  ^^^^ @keyword.control
       ^ @variable.parameter
			c.n++
   ^ @variable.parameter
     ^ @variable.other.member
      ^^ @operator
		}
	}
	g(name: 1, |x| x + 1)
 ^ @function
   ^^^^ @variable.other.member
         ^ @constant.numeric.integer
            ^ @operator
             ^ @variable.parameter
              ^ @operator
                ^ @variable.parameter
                  ^ @operator
                    ^ @constant.numeric.integer
	h := Color.red as u8
 ^ @variable
   ^^ @operator
      ^^^^^ @type
            ^^^ @type.enum.variant
                ^^ @keyword.operator
                   ^^ @type.builtin
	k := Color.parse('red')?
 ^ @variable
   ^^ @operator
      ^^^^^ @type
            ^^^^^ @function.method
                  ^^^^^ @string
                        ^ @operator
	ch <- 1
 ^^ @variable
    ^^ @operator
       ^ @constant.numeric.integer
	v := <-ch
 ^ @variable
   ^^ @operator
      ^^ @operator
        ^^ @variable
	return dump(.red)
 ^^^^^^ @keyword.control.return
        ^^^^ @function.builtin
              ^^^ @type.enum.variant
}

fn abs(a int) (r int)
^^ @keyword.function
   ^^^ @function
       ^ @variable.parameter
         ^^^ @type.builtin
               ^ @variable.parameter
                 ^^^ @type.builtin
	requires a != min
 ^^^^^^^^ @keyword
          ^ @variable.parameter
            ^^ @operator
               ^^^ @variable
	ensures r >= 0
 ^^^^^^^ @keyword
         ^ @variable.parameter
           ^^ @operator
              ^ @constant.numeric.integer
{
	return a
 ^^^^^^ @keyword.control.return
        ^ @variable.parameter
}

pub struct A implements B {
^^^ @keyword.storage.modifier
    ^^^^^^ @keyword.storage.type
           ^ @type
             ^^^^^^^^^^ @keyword.storage.modifier
                        ^ @type
	C
 ^ @type
pub mut:
^^^^^^^ @keyword.storage.modifier
	a int = 2 @[json: b]
 ^ @variable.other.member
   ^^^ @type.builtin
       ^ @operator
         ^ @constant.numeric.integer
             ^^^^ @attribute
                   ^ @variable
                    ^ @attribute
	mut c chan int
 ^^^ @keyword.storage.modifier
     ^ @variable.other.member
       ^^^^ @type.builtin
            ^^^ @type.builtin
}

enum E as u8 {
^^^^ @keyword.storage.type
     ^ @type
       ^^ @keyword.operator
          ^^ @type.builtin
	a = 1
 ^ @type.enum.variant
   ^ @operator
     ^ @constant.numeric.integer
	b
 ^ @type.enum.variant
}

interface F {
^^^^^^^^^ @keyword.storage.type
          ^ @type
mut:
^^^ @keyword.storage.modifier
	a(b int) string
 ^ @function.method
   ^ @variable.parameter
     ^^^ @type.builtin
          ^^^^^^ @type.builtin
}

type Fn = fn (int) string
^^^^ @keyword.storage.type
     ^^ @type
        ^ @operator
          ^^ @keyword.function
              ^^^ @type.builtin
                   ^^^^^^ @type.builtin
type Sum = A | B
^^^^ @keyword.storage.type
     ^^^ @type
         ^ @operator
           ^ @type
             ^ @operator
               ^ @type
type Id = Int(int) | Empty
^^^^ @keyword.storage.type
     ^^ @type
        ^ @operator
          ^^^ @type.enum.variant
              ^^^ @type.builtin
                   ^ @operator
                     ^^^^^ @type

__global x = 1
^^^^^^^^ @keyword.storage.modifier
         ^ @variable
           ^ @operator
             ^ @constant.numeric.integer

fn asm_add() {
^^ @keyword.function
   ^^^^^^^ @function
	asm amd64 {
 ^^^ @keyword
     ^^^^^ @type.builtin
		mov rax, 1
  ^^^ @function.builtin
      ^^^ @variable
           ^ @constant.numeric.integer
		loop:
  ^^^^ @label
		; =r (x)
     ^ @variable
        ^ @variable
	}
	r := sql db {
 ^ @variable
   ^^ @operator
      ^^^ @keyword
          ^^ @variable
		select from User where id == 1 limit 2
  ^^^^^^ @keyword
         ^^^^ @keyword
              ^^^^ @type
                   ^^^^^ @keyword
                         ^^ @variable
                            ^^ @operator
                               ^ @constant.numeric.integer
                                 ^^^^^ @keyword
                                       ^ @constant.numeric.integer
	}!
  ^ @operator
}
