// note
^^^^^^^ @comment.line
use fmt;
^^^ @keyword.control.import
    ^^^ @namespace
use os::exec::{cmd};
    ^^ @namespace
      ^^ @punctuation.delimiter
        ^^^^ @namespace
               ^^^ @variable
export type point = struct { x: int, y: *const u8, };
^^^^^^ @keyword.control.import
       ^^^^ @keyword.storage.type
            ^^^^^ @type
                    ^^^^^^ @keyword.storage.type
                             ^ @variable.other.member
                                ^^^ @type.builtin
                                         ^^^^^ @keyword.storage.modifier
                                               ^^ @type.builtin
type color = enum u8 { RED = 1, GREEN };
             ^^^^ @keyword.storage.type
                       ^^^ @type.enum.variant
                             ^ @constant.numeric.integer
type err = !(a | b);
           ^ @operator
             ^ @type
               ^ @operator
const MAX: size = 0x10z;
      ^^^ @constant
                      ^ @type.builtin
@test fn t() void = { assert(true); };
^^^^^ @attribute
      ^^ @keyword.function
         ^ @function
             ^^^^ @type.builtin
                      ^^^^^^ @function.builtin
                             ^^^^ @constant.builtin.boolean
fn main(a: int, args: str...) (void | err) = {
        ^ @variable.parameter
                         ^^^ @operator
                                      ^^^ @type
	let x: []u8 = [1, 2...];
 ^^^ @keyword.storage.type
     ^ @variable
	const p = point { x = 1, y = null };
 ^^^^^ @keyword.storage.type
           ^^^^^ @type
                   ^ @variable.other.member
                              ^^^^ @constant.builtin
	defer free(x);
 ^^^^^ @keyword
       ^^^^ @function.builtin
            ^ @variable
	for (let i = 0z; i < len(x); i += 1) {
 ^^^ @keyword.control.repeat
                  ^ @variable
                                ^^ @operator
		if (x[i] == 'a') { continue; } else { break; };
  ^^ @keyword.control.conditional
              ^^^ @constant.character
                     ^^^^^^^^ @keyword.control.repeat
                                 ^^^^ @keyword.control.conditional
                                        ^^^^^ @keyword.control.repeat
	};
	match (foo()?) {
 ^^^^^ @keyword.control.conditional
             ^ @operator
	case let e: err => return 1.5;
 ^^^^ @keyword.control.conditional
                 ^^ @operator
                    ^^^^^^ @keyword.control.return
                           ^^^ @constant.numeric.float
	};
	switch (c) {
	case color::RED => fmt::println("a\n", `raw`)!;
      ^^^^^ @type
             ^^^ @type.enum.variant
                    ^^^ @namespace
                         ^^^^^^^ @function
                                   ^^ @constant.character.escape
                                        ^^^^^ @string
	};
	p.x = 2 as int;
   ^ @variable.other.member
         ^^ @keyword.operator
            ^^^ @type.builtin
	return void;
        ^^^^ @constant.builtin
};
