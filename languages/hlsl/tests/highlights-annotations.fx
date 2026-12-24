uniform float strength : WEIGHT <
^^^^^^^ @keyword.storage.modifier
        ^^^^^ @type.builtin
              ^^^^^^^^ @variable
                         ^^^^^^ @attribute
    string UIName = "Strength";
    ^^^^^^ @type.builtin
           ^^^^^^ @variable.other.member
                  ^ @operator
                    ^^^^^^^^^^ @string
    ui_min = 0.0; ui_items = "a\0b\0";
    ^^^^^^ @variable.other.member
           ^ @operator
             ^^^ @constant.numeric.float
                  ^^^^^^^^ @variable.other.member
                           ^ @operator
                             ^^ @string
                               ^^ @constant.character.escape
                                 ^ @string
                                  ^^ @constant.character.escape
                                    ^ @string
    UI_STRENGTH_L10N
    ^^^^^^^^^^^^^^^^ @constant
> = 1.0;
  ^ @operator
    ^^^ @constant.numeric.float
texture atlas < source = "atlas.png"; > { Width = 256; };
^^^^^^^ @type
        ^^^^^ @variable
                ^^^^^^ @variable.other.member
                       ^ @operator
                         ^^^^^^^^^^^ @string
                                          ^^^^^ @variable.other.member
                                                ^ @operator
                                                  ^^^ @constant.numeric.integer
struct Payload {
^^^^^^ @keyword.storage.type
       ^^^^^^^ @type
    float4 color : read(caller) : write(caller, miss);
    ^^^^^^ @type.builtin
           ^^^^^ @variable.other.member
                   ^^^^ @attribute
                        ^^^^^^ @constant
                                  ^^^^^ @attribute
                                        ^^^^^^ @constant
                                                ^^^^ @constant
};
technique show < enabled = true; > {
^^^^^^^^^ @keyword.storage.type
          ^^^^ @type
                 ^^^^^^^ @variable.other.member
                         ^ @operator
                           ^^^^ @constant.builtin.boolean
    pass first < bool hidden = false; > {
    ^^^^ @keyword.storage.type
         ^^^^^ @type
                 ^^^^ @type.builtin
                      ^^^^^^ @variable.other.member
                             ^ @operator
                               ^^^^^ @constant.builtin.boolean
        VertexShader = vertex;
        ^^^^^^^^^^^^ @variable.other.member
                     ^ @operator
                       ^^^^^^ @variable
    }
}
[[vk::binding(0, 1)]] cbuffer Camera : register(b0) { float4x4 view; };
  ^^ @namespace
      ^^^^^^^ @attribute
              ^ @constant.numeric.integer
                 ^ @constant.numeric.integer
                      ^^^^^^^ @keyword.storage.type
                              ^^^^^^ @type
                                       ^^^^^^^^ @attribute
                                                ^^ @constant
                                                      ^^^^^^^^ @type.builtin
                                                               ^^^^ @variable.other.member
