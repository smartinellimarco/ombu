#include <sourcemod>
^^^^^^^^ @keyword.control.import
         ^^^^^^^^^^^ @string.special.path
#include "a.inc"
         ^^^^^^^ @string.special.path
#pragma semicolon 1
^^^^^^^ @keyword.directive
        ^^^^^^^^^^^ @string
#define X 1
^^^^^^^ @keyword.directive
        ^ @constant
#define F(%1) (%1 + 1)
        ^ @function.macro
          ^^ @variable.parameter
              ^^^^^^^^ @string
#endif
^^^^^^ @keyword.directive
// c
^^^^ @comment.line
/* d */
^^^^^^^ @comment.block
/** doc */
^^^^^^^^^^ @comment.block.documentation
public Plugin myinfo = { name = "A\n" };
^^^^^^ @keyword.storage.modifier
       ^^^^^^ @type
              ^^^^^^ @variable
                         ^^^^ @variable.other.member
                                ^^ @string
                                  ^^ @constant.character.escape
ConVar g_cv;
^^^^^^ @type
int g_a[4] = {1, 2, ...};
^^^ @type.builtin
       ^ @punctuation.bracket
        ^ @constant.numeric.integer
                    ^^^ @operator
enum E { E_A = 1 }
^^^^ @keyword.storage.type
     ^ @type.enum
         ^^^ @type.enum.variant
enum struct S { int a; void F() { this.a = 1; } }
     ^^^^^^ @keyword.storage.type
                    ^ @variable.other.member
                            ^ @function.method
                                  ^^^^ @variable.builtin
                                       ^ @variable.other.member
methodmap M < Handle {
^^^^^^^^^ @keyword.storage.type
          ^ @type
              ^^^^^^ @type
  public M(int x) { return view_as<M>(x); }
         ^ @constructor
               ^ @variable.parameter
                    ^^^^^^ @keyword.control.return
                           ^^^^^^^ @keyword.operator
                                  ^ @punctuation.bracket
                                      ^ @variable.parameter
  property int P { public get() { return 1; } public native set(int v); }
  ^^^^^^^^ @keyword.storage.type
               ^ @variable.other.member
                          ^^^ @function.method
                                                     ^^^^^^ @keyword.storage.modifier
                                                            ^^^ @function.method
}
typedef Cb = function void (int a);
^^^^^^^ @keyword.storage.type
        ^^ @type
             ^^^^^^^^ @keyword.function
forward void OnX(int client);
^^^^^^^ @keyword.function
             ^^^ @function
stock bool:Old(Float:a) { new b = 1; decl String:s[32]; }
      ^^^^ @type.builtin
          ^ @punctuation.delimiter
                          ^^^ @keyword.storage.type
                                     ^^^^ @keyword.storage.type
public void G(any ...) {
                  ^^^ @operator
  for (int i = 0; i < 3; i++) { if (i == 1) continue; else break; }
                    ^ @operator
                                ^^ @keyword.control.conditional
                                            ^^^^^^^^ @keyword.control.repeat
                                                      ^^^^ @keyword.control.conditional
  do { } while (x != 0);
  ^^ @keyword.control.repeat
         ^^^^^ @keyword.control.repeat
                  ^^ @operator
  switch (x) { case 1: { Foo(1, .b = 2); } default: { delete g; } }
  ^^^^^^ @keyword.control.conditional
               ^^^^ @keyword.control.conditional
                         ^^^ @function
                                 ^ @variable.parameter
                                           ^^^^^^^ @keyword.control.conditional
                                                      ^^^^^^ @keyword.operator
  int y = x ? true : 0x1F;
            ^ @operator
              ^^^^ @constant.builtin.boolean
                     ^^^^ @constant.numeric.integer
  Handle h = new ArrayList(3);
             ^^^ @keyword.operator
                 ^^^^^^^^^ @type
  INVALID_HANDLE; null; 'c'; sizeof(s); 1.5; MAX_X;
  ^^^^^^^^^^^^^^ @variable.builtin
                  ^^^^ @constant.builtin
                        ^^^ @constant.character
                             ^^^^^^ @keyword.operator
                                        ^^^ @constant.numeric.float
                                             ^^^^^ @constant
  h.Close();
    ^^^^^ @function.method
  return;
  ^^^^^^ @keyword.control.return
}
