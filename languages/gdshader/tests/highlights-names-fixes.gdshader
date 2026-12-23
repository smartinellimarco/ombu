stencil_mode read, compare_equal, 1;
^^^^^^^^^^^^ @keyword
             ^^^^ @constant.builtin
                   ^^^^^^^^^^^^^ @constant.builtin
                                  ^ @constant.numeric.integer
const float tiny = 8.4e3, whole = 2f;
^^^^^ @keyword.storage.type
      ^^^^^ @type.builtin
            ^^^^ @constant
                 ^ @operator
                   ^^^^^ @constant.numeric.float
                          ^^^^^ @constant
                                  ^^ @constant.numeric.float

float blend(const float amount, const in vec2 place) {
      ^^^^^ @function
                        ^^^^^^ @variable.parameter
                                      ^^ @keyword.storage.modifier
                                         ^^^^ @type.builtin
                                              ^^^^^ @variable.parameter
	return fract(1e-6 * amount) + place.x -1.0;
 ^^^^^^ @keyword.control.return
        ^^^^^ @function.builtin
              ^^^^ @constant.numeric.float
                   ^ @operator
                             ^ @operator
                                     ^ @variable.other.member
                                       ^ @operator
                                        ^^^ @constant.numeric.float
}
