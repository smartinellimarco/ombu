module app.main;
^^^^^^ @keyword.storage.type
       ^^^ @namespace
           ^^^^ @namespace
import std.stdio : writeln;
^^^^^^ @keyword.control.import
       ^^^ @namespace
@safe struct Pair(T) {
^^^^^ @attribute
      ^^^^^^ @keyword.storage.type
             ^^^^ @type
                  ^ @type.parameter
    int x = 1;
    ^^^ @type.builtin
        ^ @variable.other.member
          ^ @operator
            ^ @constant.numeric.integer
    T y;
    ^ @type.parameter
    this(int a) { this.x = a; }
    ^^^^ @constructor
             ^ @variable.parameter
                  ^^^^ @variable.builtin
                       ^ @variable.other.member
    ~this() {}
    ^ @constructor
     ^^^^ @constructor
}
enum Color { red, green = 2 }
^^^^ @keyword.storage.type
     ^^^^^ @type
             ^^^ @type.enum.variant
enum limit = 10;
     ^^^^^ @constant
alias Str = immutable(char)[];
^^^^^ @keyword.storage.type
      ^^^ @type
            ^^^^^^^^^ @keyword.storage.modifier
                      ^^^^ @type.builtin
class A : Base {
          ^^^^ @type
    private: override void go(ref int a) const { super.go(a); }
    ^^^^^^^ @keyword.storage.modifier
             ^^^^^^^^ @keyword.storage.modifier
                           ^^ @function.method
                              ^^^ @keyword.storage.modifier
                                      ^ @variable.parameter
                                         ^^^^^ @keyword.storage.modifier
                                                 ^^^^^ @variable.builtin
                                                       ^^ @function.method
}
version (Windows) { } else { }
^^^^^^^ @keyword
         ^^^^^^^ @constant
                      ^^^^ @keyword.control.conditional
int run(string[] args) {
    ^^^ @function
        ^^^^^^ @type.builtin
    auto n = cast(int) 1.5f;
    ^^^^ @type.builtin
             ^^^^ @keyword.operator
                       ^^^^ @constant.numeric.float
    foreach (i; 0 .. 10) writeln(i, "a\n", 'c');
    ^^^^^^^ @keyword.control.repeat
                  ^^ @operator
                         ^^^^^^^ @function
                                      ^^ @constant.character.escape
                                           ^^^ @constant.character
    switch (n) { case 1: break; default: goto end; }
    ^^^^^^ @keyword.control.conditional
                 ^^^^ @keyword.control.conditional
                         ^^^^^ @keyword.control.repeat
                                ^^^^^^^ @keyword.control.conditional
                                         ^^^^ @keyword.control
                                              ^^^ @label
    try { throw new Exception("x"); } catch (Exception e) { }
    ^^^ @keyword.control.exception
          ^^^^^ @keyword.control.exception
                ^^^ @keyword.operator
                    ^^^^^^^^^ @constructor
                              ^^^ @string
                                      ^^^^^ @keyword.control.exception
                                             ^^^^^^^^^ @type
    auto f = (int z) => z ? 1 : 2;
                  ^ @variable.parameter
                     ^^ @operator
                          ^ @keyword.control.conditional
                              ^ @keyword.control.conditional
    n.map!(b => b + 1).array;
      ^^^ @function.method
           ^ @variable.parameter
                  ^ @operator
                       ^^^^^ @variable.other.member
    scope(exit) foo();
    ^^^^^ @keyword
          ^^^^ @constant.builtin
                ^^^ @function
    auto p = Pair!int(1);
             ^^^^ @constructor
    end: return null is $;
    ^^^ @label
         ^^^^^^ @keyword.control.return
                ^^^^ @constant.builtin
                     ^^ @keyword.operator
                        ^ @variable.builtin
}
/// says
^^^^^^^^ @comment.line.documentation
/* note */
^^^^^^^^^^ @comment.block
