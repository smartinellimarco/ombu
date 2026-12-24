#include <sourcemod>
^^^^^^^^ @keyword.control.import
         ^^^^^^^^^^^ @string.special.path
#tryinclude "a.inc"
^^^^^^^^^^^ @keyword.control.import
            ^^^^^^^ @string.special.path
#pragma semicolon 1
^^^^^^^ @keyword.directive
        ^^^^^^^^^^^ @string
#define X 1 // c
^^^^^^^ @keyword.directive
        ^ @constant
          ^ @constant.numeric.integer
            ^^^^ @comment.line
#define F(%1) (%1 + 1)
^^^^^^^ @keyword.directive
        ^ @function.macro
          ^^ @variable.parameter
               ^^ @variable.parameter
                  ^ @operator
                    ^ @constant.numeric.integer
#error a's
^^^^^^ @keyword.directive
       ^^^ @string
/* d */
^^^^^^^ @comment.block
/** doc */
^^^^^^^^^^ @comment.block.documentation
public Plugin myinfo = { name = "A\n" };
^^^^^^ @keyword.storage.modifier
       ^^^^^^ @type
              ^^^^^^ @variable
                     ^ @operator
                         ^^^^ @variable.other.member
                              ^ @operator
                                ^^ @string
                                  ^^ @constant.character.escape
                                    ^ @string
ConVar g_cv;
^^^^^^ @type
       ^^^^ @variable
int g_a[4] = {1, 2, ...};
^^^ @type.builtin
    ^^^ @variable
        ^ @constant.numeric.integer
           ^ @operator
              ^ @constant.numeric.integer
                 ^ @constant.numeric.integer
                    ^^^ @operator
enum E: { E_A = 1 }
^^^^ @keyword.storage.type
     ^ @type
          ^^^ @type.enum.variant
              ^ @operator
                ^ @constant.numeric.integer
enum struct S { int a; void F() { this.a = 1; } }
^^^^ @keyword.storage.type
     ^^^^^^ @keyword.storage.type
            ^ @type
                ^^^ @type.builtin
                    ^ @variable.other.member
                       ^^^^ @type.builtin
                            ^ @function.method
                                  ^^^^ @variable.builtin
                                       ^ @variable.other.member
                                         ^ @operator
                                           ^ @constant.numeric.integer
methodmap M < Handle {
^^^^^^^^^ @keyword.storage.type
          ^ @type
            ^ @operator
              ^^^^^^ @type
  public M(int x) { return view_as<M>(x); }
  ^^^^^^ @keyword.storage.modifier
         ^ @constructor
           ^^^ @type.builtin
               ^ @variable.parameter
                    ^^^^^^ @keyword.control.return
                           ^^^^^^^ @keyword.operator
                                   ^ @type
                                      ^ @variable.parameter
  public ~M();
  ^^^^^^ @keyword.storage.modifier
         ^ @operator
          ^ @constructor
  property int P { public get() { return 1; } public native set(int v); }
  ^^^^^^^^ @keyword.storage.type
           ^^^ @type.builtin
               ^ @variable.other.member
                   ^^^^^^ @keyword.storage.modifier
                          ^^^ @function.method
                                  ^^^^^^ @keyword.control.return
                                         ^ @constant.numeric.integer
                                              ^^^^^^ @keyword.storage.modifier
                                                     ^^^^^^ @keyword.function
                                                            ^^^ @function.method
                                                                ^^^ @type.builtin
                                                                    ^ @variable.parameter
}
class C { private float a; static int b() { return d::e; } }
^^^^^ @keyword.storage.type
      ^ @type
          ^^^^^^^ @keyword.storage.modifier
                  ^^^^^ @type.builtin
                        ^ @variable.other.member
                           ^^^^^^ @keyword.storage.modifier
                                  ^^^ @type.builtin
                                      ^ @function.method
                                            ^^^^^^ @keyword.control.return
                                                   ^ @type
                                                      ^ @variable.other.member
typedef Cb = function void (int a);
^^^^^^^ @keyword.storage.type
        ^^ @type
           ^ @operator
             ^^^^^^^^ @keyword.function
                      ^^^^ @type.builtin
                            ^^^ @type.builtin
                                ^ @variable.parameter
typedef Cc = (int a, const char[] b) -> bool;
^^^^^^^ @keyword.storage.type
        ^^ @type
           ^ @operator
              ^^^ @type.builtin
                  ^ @variable.parameter
                     ^^^^^ @keyword.storage.modifier
                           ^^^^ @type.builtin
                                  ^ @variable.parameter
                                     ^^ @operator
                                        ^^^^ @type.builtin
funcenum Fe { bool:public(a) }
^^^^^^^^ @keyword.storage.type
         ^^ @type
              ^^^^ @type.builtin
                   ^^^^^^ @keyword.storage.modifier
                          ^ @variable.parameter
forward void OnX(int client);
^^^^^^^ @keyword.function
        ^^^^ @type.builtin
             ^^^ @function
                 ^^^ @type.builtin
                     ^^^^^^ @variable.parameter
native Float:operator+(Float:a, b) = FloatAdd;
^^^^^^ @keyword.function
       ^^^^^ @type.builtin
             ^^^^^^^^ @keyword.function
                     ^ @operator
                       ^^^^^ @type.builtin
                             ^ @variable.parameter
                                ^ @variable.parameter
                                   ^ @operator
                                     ^^^^^^^^ @function
stock bool:Old(Float:a, &b, {Float, _}:c) { new b = 1, _:c; decl String:s[32]; }
^^^^^ @keyword.storage.modifier
      ^^^^ @type.builtin
           ^^^ @function
               ^^^^^ @type.builtin
                     ^ @variable.parameter
                        ^ @operator
                         ^ @variable.parameter
                             ^^^^^ @type.builtin
                                    ^ @type.builtin
                                       ^ @variable.parameter
                                            ^^^ @keyword.storage.type
                                                ^ @variable
                                                  ^ @operator
                                                    ^ @constant.numeric.integer
                                                       ^ @type.builtin
                                                         ^ @variable
                                                            ^^^^ @keyword.storage.type
                                                                 ^^^^^^ @type.builtin
                                                                        ^ @variable
                                                                          ^^ @constant.numeric.integer
public void G(any ...) {
^^^^^^ @keyword.storage.modifier
       ^^^^ @type.builtin
            ^ @function
              ^^^ @type.builtin
                  ^^^ @operator
  for (int i = 0; i < 3; i++) { if (i == 1) continue; else break; }
  ^^^ @keyword.control.repeat
       ^^^ @type.builtin
           ^ @variable
             ^ @operator
               ^ @constant.numeric.integer
                  ^ @variable
                    ^ @operator
                      ^ @constant.numeric.integer
                         ^ @variable
                          ^^ @operator
                                ^^ @keyword.control.conditional
                                    ^ @variable
                                      ^^ @operator
                                         ^ @constant.numeric.integer
                                            ^^^^^^^^ @keyword.control.repeat
                                                      ^^^^ @keyword.control.conditional
                                                           ^^^^^ @keyword.control.repeat
  do { } while (x != 0);
  ^^ @keyword.control.repeat
         ^^^^^ @keyword.control.repeat
                ^ @variable
                  ^^ @operator
                     ^ @constant.numeric.integer
  switch (x) { case 1, MAX_X: { Foo(1, .b = 2, _); } default: delete g; }
  ^^^^^^ @keyword.control.conditional
          ^ @variable
               ^^^^ @keyword.control.conditional
                    ^ @constant.numeric.integer
                       ^^^^^ @constant
                                ^^^ @function
                                    ^ @constant.numeric.integer
                                        ^ @variable.parameter
                                          ^ @operator
                                            ^ @constant.numeric.integer
                                               ^ @variable.builtin
                                                     ^^^^^^^ @keyword.control.conditional
                                                              ^^^^^^ @keyword.operator
                                                                     ^ @variable
  int y = x ? a:0x1F;
  ^^^ @type.builtin
      ^ @variable
        ^ @operator
          ^ @variable
            ^ @operator
              ^ @variable
               ^ @operator
                ^^^^ @constant.numeric.integer
  Handle h = new ArrayList(3);
  ^^^^^^ @type
         ^ @variable
           ^ @operator
             ^^^ @keyword.operator
                 ^^^^^^^^^ @type
                           ^ @constant.numeric.integer
  let z = new int[3], d = 1.5d;
  ^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
          ^^^ @keyword.operator
              ^^^ @type.builtin
                  ^ @constant.numeric.integer
                      ^ @variable
                        ^ @operator
                          ^^^^ @constant.numeric.float
  let f = function (int a) -> int { return a; };
  ^^^ @keyword.storage.type
      ^ @variable
        ^ @operator
          ^^^^^^^^ @keyword.function
                    ^^^ @type.builtin
                        ^ @variable.parameter
                           ^^ @operator
                              ^^^ @type.builtin
                                    ^^^^^^ @keyword.control.return
                                           ^ @variable.parameter
  INVALID_HANDLE; null; 'c'; sizeof(s[]); 1.5; !"a";
  ^^^^^^^^^^^^^^ @variable.builtin
                  ^^^^ @constant.builtin
                        ^^^ @constant.character
                             ^^^^^^ @keyword.operator
                                    ^ @variable
                                          ^^^ @constant.numeric.float
                                               ^^^^ @string
  h.Close(); h.b = Float:c;
  ^ @variable
    ^^^^^ @function.method
             ^ @variable
               ^ @variable.other.member
                 ^ @operator
                   ^^^^^ @type.builtin
                         ^ @variable
  k("""
  ^ @function
    ^^^ @string
    "a" \t
    ^^^^ @string
        ^^ @constant.character.escape
  """);
  ^^^ @string
#if defined X
^^^ @keyword.directive
    ^^^^^^^ @keyword.operator
            ^ @variable
  return;
  ^^^^^^ @keyword.control.return
#endif
^^^^^^ @keyword.directive
}
