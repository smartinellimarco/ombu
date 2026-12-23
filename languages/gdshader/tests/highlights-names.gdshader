// the water of a lake
^^ @comment.line
   ^^^ @comment.line
       ^^^^^ @comment.line
             ^^ @comment.line
                ^ @comment.line
                  ^^^^ @comment.line
shader_type spatial;
^^^^^^^^^^^ @keyword
            ^^^^^^^ @constant.builtin
render_mode blend_mix, cull_disabled;
^^^^^^^^^^^ @keyword
            ^^^^^^^^^ @constant.builtin
                       ^^^^^^^^^^^^^ @constant.builtin

#include "res://noise.gdshaderinc"
^ @keyword.control.import
 ^^^^^^^ @keyword.control.import
         ^^^^^^^^^^^^^^^^^^^^^^^^^ @string.special.path
#define WAVES 4
^ @keyword.directive
 ^^^^^^ @keyword.directive
        ^^^^^ @constant
#define SCALE(x, y) ((x) * (y))
        ^^^^^ @function.macro
              ^ @variable.parameter
                 ^ @variable.parameter
                      ^ @variable
                         ^ @operator
                            ^ @variable
#ifdef WAVES
 ^^^^^ @keyword.directive
#undef WAVES
 ^^^^^ @keyword.directive
#endif
 ^^^^^ @keyword.directive
#if CURRENT_RENDERER == RENDERER_MOBILE && defined(FAST)
 ^^ @keyword.directive
    ^^^^^^^^^^^^^^^^ @constant.builtin
                     ^^ @operator
                        ^^^^^^^^^^^^^^^ @constant.builtin
                                        ^^ @operator
                                           ^^^^^^^ @keyword.directive
                                                   ^^^^ @constant
#elif defined(SLOW)
 ^^^^ @keyword.directive
              ^^^^ @constant
#else
 ^^^^ @keyword.directive
#ifndef SLOW
 ^^^^^^ @keyword.directive
#endif
#endif
#pragma disable_preprocessor
 ^^^^^^ @keyword.directive

/* old */
^^ @comment.block
   ^^^ @comment.block
       ^^ @comment.block
/** The color of the water. */
^^^ @comment.block.documentation
    ^^^ @comment.block.documentation
        ^^^^^ @comment.block.documentation
              ^^ @comment.block.documentation
                 ^^^ @comment.block.documentation
                     ^^^^^^ @comment.block.documentation
                            ^^ @comment.block.documentation
group_uniforms Look.Color;
^^^^^^^^^^^^^^ @keyword
               ^^^^ @label
                    ^^^^^ @label
uniform vec4 water_color : source_color = vec4(0.1, .5, 1.0e-3f, 1.0);
^^^^^^^ @keyword.storage.modifier
        ^^^^ @type.builtin
             ^^^^^^^^^^^ @variable
                           ^^^^^^^^^^^^ @attribute
                                        ^ @operator
                                               ^^^ @constant.numeric.float
                                                    ^^ @constant.numeric.float
                                                        ^^^^^^^ @constant.numeric.float
                                                                 ^^^ @constant.numeric.float
global uniform highp sampler2D noise : hint_range(0, 2), repeat_enable;
^^^^^^ @keyword.storage.modifier
               ^^^^^ @keyword.storage.modifier
                     ^^^^^^^^^ @type.builtin
                               ^^^^^ @variable
                                       ^^^^^^^^^^ @attribute
                                                  ^ @constant.numeric.integer
                                                     ^ @constant.numeric.integer
                                                         ^^^^^^^^^^^^^ @attribute
instance uniform float speed;
^^^^^^^^ @keyword.storage.modifier
                 ^^^^^ @type.builtin
                       ^^^^^ @variable
group_uniforms;
varying flat vec3 wave;
^^^^^^^ @keyword.storage.modifier
        ^^^^ @keyword.storage.modifier
             ^^^^ @type.builtin
                  ^^^^ @variable
const float gravity = 9.8;
^^^^^ @keyword.storage.type
            ^^^^^^^ @constant
                      ^^^ @constant.numeric.float
const int KINDS[2] = { 1, 0x1F };
      ^^^ @type.builtin
          ^^^^^ @constant
                       ^ @constant.numeric.integer
                          ^^^^ @constant.numeric.integer

struct Wave {
^^^^^^ @keyword.storage.type
       ^^^^ @type
	vec2 direction;
 ^^^^ @type.builtin
      ^^^^^^^^^ @variable.other.member
	float heights[4];
       ^^^^^^^ @variable.other.member
               ^ @constant.numeric.integer
};

float height(in vec2 place, inout Wave waves[2], lowp float time) {
      ^^^^^^ @function
             ^^ @keyword.storage.modifier
                     ^^^^^ @variable.parameter
                            ^^^^^ @keyword.storage.modifier
                                       ^^^^^ @variable.parameter
                                                 ^^^^ @keyword.storage.modifier
                                                            ^^^^ @variable.parameter
	float total = 0.0, rest;
       ^^^^^ @variable
               ^^^ @constant.numeric.float
                    ^^^^ @variable
	uint kinds[3] = uint[3](1u, 2u, 3u);
 ^^^^ @type.builtin
      ^^^^^ @variable
            ^ @constant.numeric.integer
                         ^^ @constant.numeric.integer
                             ^^ @constant.numeric.integer
                                 ^^ @constant.numeric.integer
	for (int i = 0; i < WAVES; i++) {
 ^^^ @keyword.control.repeat
          ^ @variable
                   ^ @operator
                             ^^ @operator
		total += sin(place.x * speed + TIME) / gravity;
        ^^ @operator
           ^^^ @function.builtin
                     ^ @variable.other.member
                               ^ @operator
                                 ^^^^ @variable.builtin
                                       ^ @operator
		if (total >= 1.0 || !(total != 0.5)) {
  ^^ @keyword.control.conditional
            ^^ @operator
                   ^^ @operator
                      ^ @operator
                              ^^ @operator
                                 ^^^ @constant.numeric.float
			continue;
   ^^^^^^^^ @keyword.control.repeat
		} else {
    ^^^^ @keyword.control.conditional
			break;
   ^^^^^ @keyword.control.repeat
		}
	}
	while (rest > 2.0) rest -= 1.0;
 ^^^^^ @keyword.control.repeat
             ^ @operator
               ^^^ @constant.numeric.float
                         ^^ @operator
	do { rest *= 2.0; } while (true);
 ^^ @keyword.control.repeat
           ^^ @operator
                            ^^^^ @constant.builtin.boolean
	switch (KINDS[0]) {
 ^^^^^^ @keyword.control.conditional
		case 1:
  ^^^^ @keyword.control.conditional
			total = place.x > 1.0 ? -total : place.xy.y;
                         ^ @operator
                           ^ @operator
                                  ^ @operator
                                          ^^ @variable.other.member
                                             ^ @variable.other.member
			break;
		default:
  ^^^^^^^ @keyword.control.conditional
			discard;
   ^^^^^^^ @keyword.control.return
	}
	waves[0].heights[1] = mix(total, rest, 0.5);
                       ^^^ @function.builtin
	return total;
 ^^^^^^ @keyword.control.return
}

void vertex() {
^^^^ @type.builtin
     ^^^^^^ @function.special
	Wave first = Wave(vec2(1.0), waves);
      ^^^^^ @variable
              ^^^^ @constructor
                              ^^^^^ @variable
	int bits = ~3 & 1 | 2 ^ 4 << 1 >> 2 % 3;
     ^^^^ @variable
            ^ @operator
               ^ @operator
                   ^ @operator
                       ^ @operator
                           ^^ @operator
                                ^^ @operator
                                     ^ @operator
	VERTEX.y += height(UV, first, PI);
 ^^^^^^ @variable.builtin
                    ^^ @variable.builtin
                               ^^ @constant.builtin
	bits = waves.length();
              ^^^^^^ @function.method
}
