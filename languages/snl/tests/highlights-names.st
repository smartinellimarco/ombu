/* Turns a lamp on */
^^^^^^^^^^^^^^^^^^^^^ @comment.block
program lamp("prefix=demo, name=lamp")
^^^^^^^ @keyword.storage.type
        ^^^^ @namespace
             ^^^^^^^^^^^^^^^^^^^^^^^^ @string

%%#include <math.h>
  ^^^^^^^^ @keyword.control.import
           ^^^^^^^^ @string.special.path
%{
static int twice(int a) { return a * 2; }
^^^^^^ @keyword.storage.modifier
       ^^^ @type.builtin
           ^^^^^ @function
                 ^^^ @type.builtin
                     ^ @variable.parameter
                          ^^^^^^ @keyword.control.return
                                 ^ @variable.parameter
                                   ^ @operator
                                     ^ @constant.numeric.integer
}%
#include "seqPVmacros.h"
^^^^^^^^ @keyword.control.import
         ^^^^^^^^^^^^^^^ @string.special.path
#define LIMIT 0x10
^^^^^^^ @keyword.directive
        ^^^^^ @constant
              ^^^^ @constant.numeric.integer
#define CLIP(x, y) ((x) > (y) ? (y) : (x))
^^^^^^^ @keyword.directive
        ^^^^ @function.macro
             ^ @variable.parameter
                ^ @variable.parameter
                     ^ @variable
                        ^ @operator
                           ^ @variable
                              ^ @operator
                                 ^ @variable
                                    ^ @operator
                                       ^ @variable

option +r;
^^^^^^ @keyword
       ^ @operator
        ^ @constant

foreign errlogPrintf;
^^^^^^^ @keyword.storage.modifier
        ^^^^^^^^^^^^ @variable
double volts[LIMIT], *ref = &volts[0];
^^^^^^ @type.builtin
       ^^^^^ @variable
             ^^^^^ @constant
                     ^ @operator
                      ^^^ @variable
                          ^ @operator
                            ^ @operator
                             ^^^^^ @variable
                                   ^ @constant.numeric.integer
assign volts to "{prefix}:volts";
^^^^^^ @keyword
       ^^^^^ @variable
             ^^ @keyword
                ^ @string
                  ^^^^^^ @variable.parameter
                         ^^^^^^^ @string
assign ref to {"{prefix}:a", LIMIT};
^^^^^^ @keyword
       ^^^ @variable
           ^^ @keyword
               ^ @string
                 ^^^^^^ @variable.parameter
                        ^^^ @string
                             ^^^^^ @constant
monitor volts;
^^^^^^^ @keyword
        ^^^^^ @variable
evflag changed;
^^^^^^ @type.builtin
       ^^^^^^^ @variable
sync volts to changed;
^^^^ @keyword
     ^^^^^ @variable
           ^^ @keyword
              ^^^^^^^ @variable
syncq ref 5;
^^^^^ @keyword
      ^^^ @variable
          ^ @constant.numeric.integer
PV(int, count, "{prefix}count", EvFlag);
^^ @function.macro
   ^^^ @type.builtin
        ^^^^^ @variable
               ^^^^^^^^^^^^^^^ @string
                                ^^^^^^ @variable

struct point {
^^^^^^ @keyword.storage.type
       ^^^^^ @type
    int32_t x;
    ^^^^^^^ @type.builtin
            ^ @variable.other.member
    typename epicsTime *when_seen;
    ^^^^^^^^ @keyword.storage.type
             ^^^^^^^^^ @type
                       ^ @operator
                        ^^^^^^^^^ @variable.other.member
};

int scale(int const by, struct point *at);
^^^ @type.builtin
    ^^^^^ @function
          ^^^ @type.builtin
              ^^^^^ @keyword.storage.modifier
                    ^^ @variable.parameter
                        ^^^^^^ @keyword.storage.type
                               ^^^^^ @type
                                     ^ @operator
                                      ^^ @variable.parameter

entry {
^^^^^ @keyword.storage.type
    pvPut(volts[0], SYNC);
    ^^^^^ @function.builtin
          ^^^^^ @variable
                ^ @constant.numeric.integer
                    ^^^^ @constant.builtin
}

ss control {
^^ @keyword.storage.type
   ^^^^^^^ @type
    string message = "ready\n";
    ^^^^^^ @type.builtin
           ^^^^^^^ @variable
                   ^ @operator
                     ^^^^^^ @string
                           ^^ @constant.character.escape
                             ^ @string

    state idle {
    ^^^^^ @keyword.storage.type
          ^^^^ @label
        when (delay(1.5) && !efTestAndClear(changed)) {
        ^^^^ @keyword.control.conditional
              ^^^^^ @function.builtin
                    ^^^ @constant.numeric.float
                         ^^ @operator
                            ^ @operator
                             ^^^^^^^^^^^^^^ @function.builtin
                                            ^^^^^^^ @variable
            int i, total = 0;
            ^^^ @type.builtin
                ^ @variable
                   ^^^^^ @variable
                         ^ @operator
                           ^ @constant.numeric.integer
            for (i = 0; i < LIMIT; i++) {
            ^^^ @keyword.control.repeat
                 ^ @variable
                   ^ @operator
                     ^ @constant.numeric.integer
                        ^ @variable
                          ^ @operator
                            ^^^^^ @constant
                                   ^ @variable
                                    ^^ @operator
                if (volts[i] >= .5e3 || ref == NULL)
                ^^ @keyword.control.conditional
                    ^^^^^ @variable
                          ^ @variable
                             ^^ @operator
                                ^^^^ @constant.numeric.float
                                     ^^ @operator
                                        ^^^ @variable
                                            ^^ @operator
                                               ^^^^ @constant.builtin
                    continue;
                    ^^^^^^^^ @keyword.control.repeat
                else
                ^^^^ @keyword.control.conditional
                    total += CLIP((int)volts[i], 'a');
                    ^^^^^ @variable
                          ^^ @operator
                             ^^^^ @function
                                   ^^^ @type.builtin
                                       ^^^^^ @variable
                                             ^ @variable
                                                 ^^^ @constant.character
            }
            while (TRUE) { break; }
            ^^^^^ @keyword.control.repeat
                   ^^^^ @constant.builtin.boolean
                           ^^^^^ @keyword.control.repeat
            at->x = total ? sizeof(int) : -1;
            ^^ @variable.parameter
              ^^ @operator
                ^ @variable.other.member
                  ^ @operator
                    ^^^^^ @variable
                          ^ @operator
                            ^^^^^^ @keyword.operator
                                   ^^^ @type.builtin
                                        ^ @operator
                                          ^^ @constant.numeric.integer
            errlogPrintf("%d\n", total);
            ^^^^^^^^^^^^ @function
                         ^^^ @string
                            ^^ @constant.character.escape
                              ^ @string
                                 ^^^^^ @variable
#ifdef DEBUG
^^^^^^ @keyword.directive
       ^^^^^ @constant
            state busy;
            ^^^^^ @keyword.control
                  ^^^^ @label
#endif
^^^^^^ @keyword.directive
        } state busy
          ^^^^^ @keyword.control
                ^^^^ @label
        exit {
        ^^^^ @keyword.storage.type
            printf(message);
            ^^^^^^ @function
                   ^^^^^^^ @variable
        }
    }

    state busy {
    ^^^^^ @keyword.storage.type
          ^^^^ @label
        when () {
        ^^^^ @keyword.control.conditional
            exit(0);
            ^^^^ @function.builtin
                 ^ @constant.numeric.integer
        } exit
          ^^^^ @keyword.control
    }
}

int scale(int by) {
^^^ @type.builtin
    ^^^^^ @function
          ^^^ @type.builtin
              ^^ @variable.parameter
    return by;
    ^^^^^^ @keyword.control.return
           ^^ @variable.parameter
}
