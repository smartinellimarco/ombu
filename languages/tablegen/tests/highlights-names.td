// note
^^^^^^^ @comment.line
include "llvm/Target.td"
^^^^^^^ @keyword.control.import
        ^^^^^^^^^^^^^^^^ @string.special.path
class A<int n, string s = "a"> : B<n>, C {
^^^^^ @keyword.storage.type
      ^ @type
        ^^^ @type.builtin
            ^ @variable.parameter
               ^^^^^^ @type.builtin
                          ^^^ @string
                                 ^ @type
                                   ^ @variable.parameter
                                       ^ @type
  bit x = 1;
  ^^^ @type.builtin
      ^ @variable.other.member
          ^ @constant.numeric.integer
  let y = !add(n, 1);
  ^^^ @keyword
      ^ @variable.other.member
          ^^^^ @function.builtin
  field bits<4> z = {1, 0, ?, 0b1};
  ^^^^^ @keyword.storage.modifier
        ^^^^ @type.builtin
                           ^ @constant.builtin
  code c = [{ return 1; }];
  ^^^^ @type.builtin
           ^^^ @markup.raw.block
  list<dag> p = [(set R:$a, (add R:$b, imm))];
  ^^^^ @type.builtin
       ^^^ @type.builtin
                  ^^^ @function
                      ^ @variable
                        ^^ @variable
}
def foo : A<1>, Requires<[X]>;
^^^ @keyword.storage.type
    ^^^ @constant
                ^^^^^^^^ @type
defm bar : M<"x">;
^^^^ @keyword.storage.type
     ^^^ @constant
multiclass M<string a> {
^^^^^^^^^^ @keyword.storage.type
           ^ @type
  def _x : A<2>;
}
let Uses = [R0] in {
^^^ @keyword
    ^^^^ @variable.other.member
            ^^ @constant
                ^^ @keyword
  foreach i = 0-3 in def R#i : Reg;
  ^^^^^^^ @keyword.control.repeat
          ^ @variable
            ^ @operator
               ^ @operator
                  ^^ @keyword.control.repeat
                          ^ @operator
}
if !eq(a, b) then { def q; } else { def r; }
^^ @keyword.control.conditional
   ^^^ @function.builtin
             ^^^^ @keyword.control.conditional
                             ^^^^ @keyword.control.conditional
defvar v = true;
^^^^^^ @keyword.storage.type
           ^^^^ @constant.builtin.boolean
#ifdef FOO
^^^^^^^^^^ @keyword.directive
/* b */
^^^^^^^ @comment.block
