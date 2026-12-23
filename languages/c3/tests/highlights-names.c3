module foo::bar;
^^^^^^ @keyword.storage.type
       ^^^ @namespace
            ^^^ @namespace
import std::io;
^^^^^^ @keyword.control.import
            ^^ @namespace
<* doc *>
^^^^^^^^^ @comment.block.documentation
fn int main(String[] args, int x = 1) @inline
^^ @keyword.function
   ^^^ @type.builtin
       ^^^^ @function
            ^^^^^^ @type
                     ^^^^ @variable.parameter
                                 ^ @operator
                                   ^ @constant.numeric.integer
                                      ^^^^^^^ @attribute
{
    foreach (i, a : args) { io::printn("a\n"); }
    ^^^^^^^ @keyword.control.repeat
             ^ @variable
                  ^ @punctuation.delimiter
                    ^^^^ @variable.parameter
                              ^^ @punctuation.delimiter
                                ^^^^^^ @function
                                       ^^ @string
                                         ^^ @constant.character.escape
    switch (x) {
    ^^^^^^ @keyword.control.conditional
            ^ @variable.parameter
        case 1:
        ^^^^ @keyword.control.conditional
            return 2.5;
            ^^^^^^ @keyword.control.return
                   ^^^ @constant.numeric.float
        default:
        ^^^^^^^ @keyword.control.conditional
            break;
            ^^^^^ @keyword.control.repeat
    }
    Foo f = { .a = 1 };
    ^^^ @type
        ^ @variable
               ^ @variable.other.member
    f.a = $defined(x) + f.run()!;
      ^ @variable.other.member
          ^^^^^^^^ @keyword.directive
                      ^ @operator
                          ^^^ @function.method
                               ^ @operator
    defer z();
    ^^^^^ @keyword
          ^ @function
    return true ? 'c' : null;
           ^^^^ @constant.builtin.boolean
                ^ @operator
                  ^^^ @constant.character
                      ^ @operator
                        ^^^^ @constant.builtin
}
struct Foo (Printable) { int a; }
^^^^^^ @keyword.storage.type
       ^^^ @type
                             ^ @variable.other.member
enum Kind : int { ONE, TWO }
     ^^^^ @type
                  ^^^ @type.enum.variant
macro @swap(#a, $b) { return $b; }
^^^^^ @keyword.function
      ^^^^^ @function.macro
            ^^ @variable.parameter
                ^^ @variable.parameter
                             ^^ @variable.parameter
const int MAX = 3;
^^^^^ @keyword.storage.modifier
          ^^^ @constant
// note
^^^^^^^ @comment.line
