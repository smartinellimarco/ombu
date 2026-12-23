// The words of a store.
^^^^^^^^^^^^^^^^^^^^^^^^ @comment.line
#include <stdint.h>
^^^^^^^^ @keyword.control.import
         ^^^^^^^^^^ @string.special.path

/*!max:re2c*/
^^^^^^^^^^^^^ @keyword.directive
/*!stags:re2c:words format = "const char *@@{tag};\n"; separator = ", "; */
^^^^^^^^^^^^^ @keyword.directive
              ^^^^^ @namespace
                    ^^^^^^ @attribute
                           ^ @operator
                             ^^^^^^^^^^^^^^^^^^^^^ @string
                                                  ^^ @constant.character.escape
                                                    ^ @string
                                                       ^^^^^^^^^ @attribute
                                                                 ^ @operator
                                                                   ^^^^ @string
                                                                         ^^ @keyword.directive
/*!include:re2c "common.re" */
^^^^^^^^^^^^^^^ @keyword.directive
                ^^^^^^^^^^^ @string.special.path
                            ^^ @keyword.directive
/*!ignore:re2c what it "is" */
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @keyword.directive

static int next(Store *store) {
^^^^^^ @keyword.storage.modifier
       ^^^ @type.builtin
           ^^^^ @function
                ^^^^^ @type
                      ^ @operator
                       ^^^^^ @variable.parameter
    /*!re2c:words
    ^^^^^^^ @keyword.directive
            ^^^^^ @namespace
        re2c:define:YYCTYPE = "unsigned char";
        ^^^^^ @keyword.directive
             ^^^^^^^^^^^^^^ @constant
                            ^ @operator
                              ^^^^^^^^^^^^^^^ @string
        re2c:YYCURSOR = store->cursor;
        ^^^^^ @keyword.directive
             ^^^^^^^^ @constant
                      ^ @operator
                        ^^^^^^^^^^^^^ @constant.builtin
        re2c:flags:tags = 1;
        ^^^^^ @keyword.directive
             ^^^^^^^^^^ @attribute
                        ^ @operator
                          ^ @constant.numeric.integer
        re2c:api = [ "a;b", "c" ];
        ^^^^^ @keyword.directive
             ^^^ @attribute
                 ^ @operator
                     ^^^^^ @string
                            ^^^ @string
        re2c:yyfill:enable = 0;
        ^^^^^ @keyword.directive
             ^^^^^^^^^^^^^ @attribute
                           ^ @operator
                             ^ @constant.numeric.integer

        // The names
        ^^^^^^^^^^^^ @comment.line
        word = [a-z_\x7f] [^\]"]* "\n"?;
        ^^^^ @type
             ^ @operator
                ^^^^ @string.regexp
                    ^^^^ @constant.character.escape
                           ^ @operator
                            ^^ @constant.character.escape
                              ^ @string.regexp
                                ^ @operator
                                  ^ @string
                                   ^^ @constant.character.escape
                                     ^ @string
                                      ^ @operator
        two = word{2,3} | 'IT'+ \ ("a" | .);
        ^^^ @type
            ^ @operator
              ^^^^ @type
                  ^^^^^ @constant.numeric.integer
                        ^ @operator
                          ^^^^ @string
                              ^ @operator
                                ^ @operator
                                   ^^^ @string
                                       ^ @operator
                                         ^ @constant.builtin
        DIGIT [0-9]("_"{DIGIT}+)*
        ^^^^^ @type
               ^^^ @string.regexp
                    ^^^ @string
                       ^^^^^^^ @type
                              ^ @operator
                                ^ @operator

        !use:common;
        ^^^^ @keyword.control.import
             ^^^^^^ @namespace
        !include "more.re";
        ^^^^^^^^ @keyword.control.import
                 ^^^^^^^^^ @string.special.path

        <*> word / "=" { return *store; }
         ^ @operator
            ^^^^ @type
                 ^ @operator
                   ^^^ @string
                         ^^^^^^ @keyword.control.return
                                ^ @operator
                                 ^^^^^ @variable
        <init, text> @start two #end => text { store->size += 1; }
         ^^^^ @label
               ^^^^ @label
                     ^^^^^^ @variable.other.member
                            ^^^ @type
                                ^^^^ @variable.other.member
                                     ^^ @operator
                                        ^^^^ @label
                                               ^^^^^ @variable
                                                      ^^^^ @variable.other.member
                                                           ^^ @operator
                                                              ^ @constant.numeric.integer
        <text> "}" :=> init
         ^^^^ @label
               ^^^ @string
                   ^^^ @operator
                       ^^^^ @label
        <!text> { count(); }
         ^ @operator
          ^^^^ @label
                  ^^^^^ @function
        <> { return 'a'; }
             ^^^^^^ @keyword.control.return
                    ^^^ @constant.character
        "if" { if (a) { return "}"; } }
        ^^^^ @string
               ^^ @keyword.control.conditional
                   ^ @variable
                        ^^^^^^ @keyword.control.return
                               ^^^ @string
        !pre_rule { a(); }
        ^^^^^^^^^ @keyword.control.import
                    ^ @function
        * { }
        ^ @constant.builtin
    */
    ^^ @keyword.directive
}

/*!re2c
^^^^^^^ @keyword.directive
$ := return 0;
^ @constant.builtin
     ^^^^^^ @keyword.control.return
            ^ @constant.numeric.integer
* :=
^ @constant.builtin
    fail();
    ^^^^ @function

    return -1;
    ^^^^^^ @keyword.control.return
           ^^ @constant.numeric.integer
!entry := a();
^^^^^^ @keyword.control.import
          ^ @function
*/
^^ @keyword.directive

%{local
^^^^^^^ @keyword.directive
    a = "b";
    ^ @type
      ^ @operator
        ^^^ @string
%}
^^ @keyword.directive
