// note
^^^^^^^ @comment.line
import package::util::{foo, Bar as Baz};
^^^^^^ @keyword.control.import
       ^^^^^^^ @variable.builtin
                ^^^^ @namespace
                       ^^^ @namespace
                            ^^^ @type
                                ^^ @keyword.control.import
                                   ^^^ @type
@if(DEBUG) const X: f32 = 1.0;
^ @attribute
 ^^ @keyword.directive
    ^^^^^ @constant
           ^^^^^ @keyword.storage.type
                 ^ @constant
                    ^^^ @type.builtin
                          ^^^ @constant.numeric.float
struct A { @location(0) a: vec4<f32>, }
^^^^^^ @keyword.storage.type
       ^ @type
            ^^^^^^^^ @attribute
                     ^ @constant.numeric.integer
                        ^ @variable.other.member
                           ^^^^ @type.builtin
                               ^ @punctuation.bracket
                                ^^^ @type.builtin
@group(0) @binding(1) var<uniform> u: A;
                      ^^^ @keyword.storage.type
                          ^^^^^^^ @keyword.storage.modifier
                                   ^ @variable
                                      ^ @type
@vertex
 ^^^^^^ @attribute
fn main(@builtin(position) p: vec4f) -> @location(0) vec4<f32> {
^^ @keyword.function
   ^^^^ @function
                 ^^^^^^^^ @constant.builtin
                           ^ @variable.parameter
                              ^^^^^ @type.builtin
                                     ^^ @operator
  let a = util::foo(p.xy);
  ^^^ @keyword.storage.type
      ^ @variable
          ^^^^ @namespace
                ^^^ @function
                    ^ @variable.parameter
                      ^^ @variable.other.member
  if (a > 1) { return vec4f(1); } else if b { discard; }
  ^^ @keyword.control.conditional
      ^ @variable
        ^ @operator
               ^^^^^^ @keyword.control.return
                      ^^^^^ @type.builtin
                                  ^^^^ @keyword.control.conditional
                                              ^^^^^^^ @keyword.control.return
  for (var i = 0u; i < 3; i++) { continue; }
  ^^^ @keyword.control.repeat
               ^^ @constant.numeric.integer
                           ^^ @operator
                                 ^^^^^^^^ @keyword.control.repeat
  switch x { case 1: { } default: { } }
  ^^^^^^ @keyword.control.conditional
             ^^^^ @keyword.control.conditional
  max(true, 1);
  ^^^ @function.builtin
      ^^^^ @constant.builtin.boolean
}
fn debug() { _ = a; debugPrintf("%u", 1lu); let n = #{SIZE}u + #MAX; }
