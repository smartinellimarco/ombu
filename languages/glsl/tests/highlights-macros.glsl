#ifndef LIMIT
^^^^^^^ @keyword.directive
        ^^^^^ @constant
#define LIMIT 4
^^^^^^^ @keyword.directive
        ^^^^^ @constant
              ^ @constant.numeric.integer
#endif
^^^^^^ @keyword.directive

SAMPLER(2D) image;
^^^^^^^ @function.macro
        ^^ @constant.numeric.integer
            ^^^^^ @variable

vec4 run(in SAMPLER_TYPE tex, const in vec2[3] at) {
^^^^ @type.builtin
     ^^^ @function
         ^^ @keyword.storage.modifier
            ^^^^^^^^^^^^ @type
                         ^^^ @variable.parameter
                              ^^^^^ @keyword.storage.modifier
                                    ^^ @keyword.storage.modifier
                                       ^^^^ @type.builtin
                                            ^ @constant.numeric.integer
                                               ^^ @variable.parameter
#if defined(FAST)
^^^ @keyword.directive
    ^^^^^^^ @keyword.directive
            ^^^^ @constant
    for (int i = 0; i < 2; i++) {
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
#else
^^^^^ @keyword.directive
    for (int i = 0; i < LIMIT; i++) {
    ^^^ @keyword.control.repeat
         ^^^ @type.builtin
             ^ @variable
               ^ @operator
                 ^ @constant.numeric.integer
                    ^ @variable
                      ^ @operator
                        ^^^^^ @constant
                               ^ @variable
                                ^^ @operator
#endif
^^^^^^ @keyword.directive
        vec4 sample = SAMPLE(tex, at[i]);
        ^^^^ @type.builtin
             ^^^^^^ @variable
                    ^ @operator
                      ^^^^^^ @function
                             ^^^ @variable.parameter
                                  ^^ @variable.parameter
                                     ^ @variable
        color += sample * vec4(float(i), 1.0, 0.5, 0.0);
        ^^^^^ @variable
              ^^ @operator
                 ^^^^^^ @variable
                        ^ @operator
                          ^^^^ @type.builtin
                               ^^^^^ @type.builtin
                                     ^ @variable
                                         ^^^ @constant.numeric.float
                                              ^^^ @constant.numeric.float
                                                   ^^^ @constant.numeric.float
    }
    const float all[] = float[](0.1, 0.2);
    ^^^^^ @keyword.storage.modifier
          ^^^^^ @type.builtin
                ^^^ @variable
                      ^ @operator
                        ^^^^^ @type.builtin
                                ^^^ @constant.numeric.float
                                     ^^^ @constant.numeric.float
    return color;
    ^^^^^^ @keyword.control.return
           ^^^^^ @variable
}
