// note
^^^^^^^ @comment.line
/* b */
^^^^^^^ @comment.block
include <a/b.scad>
^^^^^^^ @keyword.control.import
        ^^^^^^^^^^ @string.special.path
$fn = 50;
^^^ @variable.builtin
    ^ @operator
      ^^ @constant.numeric.integer
x = [1, 2.5e3, "a\n", true, undef];
     ^ @constant.numeric.integer
        ^^^^^ @constant.numeric.float
               ^^ @string
                 ^^ @constant.character.escape
                      ^^^^ @constant.builtin.boolean
                            ^^^^^ @constant.builtin
module foo(a, b = 1) {
^^^^^^ @keyword.function
       ^^^ @function
           ^ @variable.parameter
  translate([0, 0, 1]) #cube(size = a, center = false);
  ^^^^^^^^^ @function.builtin
                       ^ @keyword.storage.modifier
                        ^^^^ @function.builtin
                             ^^^^ @variable.parameter
                                    ^ @variable.parameter
  if (a > 1 && !b) { sphere(r = 1); } else cylinder(h = 1);
  ^^ @keyword.control.conditional
            ^^ @operator
                                      ^^^^ @keyword.control.conditional
  for (i = [0 : 2 : 10]) rotate(i) children();
  ^^^ @keyword.control.repeat
       ^ @variable
              ^ @punctuation.delimiter
                                ^ @variable
  let (z = 1) echo(z);
  ^^^ @keyword.storage.type
              ^^^^ @function.builtin
}
function f(n) = n <= 1 ? 1 : n * f(n - 1);
^^^^^^^^ @keyword.function
         ^ @function
           ^ @variable.parameter
                ^ @variable.parameter
                       ^ @operator
                           ^ @operator
                                 ^ @function
y = [for (i = x) if (i > 1) i.x];
                              ^ @variable.other.member
z = sin(PI);
    ^^^ @function.builtin
        ^^ @constant.builtin
