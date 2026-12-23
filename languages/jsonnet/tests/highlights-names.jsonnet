// c
^^^^ @comment.line
/* d */
^^^^^^^ @comment.block
local a = import 'b.libsonnet';
^^^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
          ^^^^^^ @keyword.control.import
                 ^^^^^^^^^^^^^ @string.special.path
local f(x, y=1) = x + y;
      ^ @function
        ^ @variable.parameter
           ^ @variable.parameter
             ^ @constant.numeric
                  ^ @variable.parameter
                    ^ @operator
{
  a: "s\n" + f(1, y=2),
  ^ @variable.other.member
   ^ @punctuation.delimiter
     ^^^^^ @string
             ^ @function
                  ^ @variable.parameter
  'b':: null,
  ^^^ @variable.other.member
     ^^ @punctuation.delimiter
        ^^^^ @constant.builtin
  c+: { d: self.a, e: super.x, f: $.a },
   ^ @operator
           ^^^^ @variable.builtin
                ^ @variable.other.member
                      ^^^^^ @variable.builtin
                                  ^ @variable.builtin
  [a]: if x == 1 then true else false,
       ^^ @keyword.control.conditional
            ^^ @operator
                 ^^^^ @keyword.control.conditional
                      ^^^^ @constant.builtin.boolean
                           ^^^^ @keyword.control.conditional
  m(n):: n % 2,
  ^ @function
    ^ @variable.parameter
           ^ @operator
  assert self.a != 1 : 'msg',
  ^^^^^^ @keyword.control.exception
  g: [i for i in std.range(1, 3) if i > 1],
      ^ @variable
        ^^^ @keyword.control.repeat
            ^ @variable
              ^^ @keyword.control.repeat
                 ^^^ @namespace
                     ^^^^^ @function.builtin
                                 ^^ @keyword.control.conditional
  h: error 'x',
     ^^^^^ @keyword.control.exception
  j: function(x) !x,
     ^^^^^^^^ @keyword.function
                 ^ @operator
  k: 'a' in self,
         ^^ @keyword.operator
  l: self.m(1),
          ^ @function.method
}
