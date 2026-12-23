// a
^^^^ @comment.around
^^^^ @comment.inside
#define B 1
^^^^^^^^^^^ @definition.macro
        ^ @name
#define C(d) d
^^^^^^^^^^^^^^ @definition.macro
        ^ @name
uniform float e;
^ @fold +1
^^^^^^^^^^^^^^^^ @definition.variable
              ^ @name
uniform float f;
^^^^^^^^^^^^^^^^ @definition.variable
              ^ @name
varying vec2 g;
^^^^^^^^^^^^^^^ @definition.variable
             ^ @name
const int h = 1, i[1] = { 1 };
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.constant
          ^ @name
                 ^ @name
                          ^ @entry.around
                          ^ @entry.inside
struct J {
^ @class.around +3
^ @definition.struct +3
       ^ @name
         ^ @class.inside +3
         ^ @fold +3
	int k;
 ^^^^^ @entry.inside
 ^^^^^^ @entry.around
	vec2 l;
 ^^^^^^ @entry.inside
 ^^^^^^^ @entry.around
};
/* m
^ @comment.around +1
^ @comment.inside +1
^ @fold +1
 n */
int o(int p, float q) {
^ @definition.function +3
^ @function.around +3
    ^ @name
      ^^^^^ @parameter.inside
      ^^^^^^ @parameter.around
             ^^^^^^^ @parameter.around
             ^^^^^^^ @parameter.inside
                      ^ @fold +3
                      ^ @function.inside +3
	const int r = 1;
	return s(p, q);
          ^ @parameter.inside
          ^^ @parameter.around
             ^ @parameter.around
             ^ @parameter.inside
}
