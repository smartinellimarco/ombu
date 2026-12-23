#version 450
^^^^^^^^ @keyword.directive
layout(location = 0) in vec3 pos;
^^^^^^ @keyword.storage.modifier
       ^^^^^^^^ @attribute
                     ^^ @keyword.storage.modifier
                        ^^^^ @type.builtin
                             ^^^ @variable
uniform sampler2D tex;
^^^^^^^ @keyword.storage.modifier
        ^^^^^^^^^ @type.builtin
precision highp float;
^^^^^^^^^ @keyword.storage.modifier
          ^^^^^ @keyword.storage.modifier
                ^^^^^ @type.builtin
void main(inout vec4 c) {
^^^^ @type.builtin
     ^^^^ @function
          ^^^^^ @keyword.storage.modifier
                     ^ @variable.parameter
    gl_Position = vec4(pos, 1.0);
    ^^^^^^^^^^^ @variable.builtin
                ^ @operator
                  ^^^^ @type.builtin
                            ^^^ @constant.numeric.float
    c *= texture(tex, pos.xy);
      ^^ @operator
         ^^^^^^^ @function.builtin
                          ^^ @variable.other.member
    if (c.x > 1.0) discard;
    ^^ @keyword.control.conditional
                   ^^^^^^^ @keyword.control.return
}
// note
^^^^^^^ @comment.line
