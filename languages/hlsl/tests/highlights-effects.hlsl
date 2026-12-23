tbuffer Rows : register(t0, space1) {
^^^^^^^ @keyword.storage.type
        ^^^^ @type
               ^^^^^^^^ @attribute
                        ^^ @constant
                            ^^^^^^ @constant
    float a;
    ^^^^^ @type.builtin
          ^ @variable.other.member
}
CBUFFER_START(UnityPerMaterial)
^^^^^^^^^^^^^ @keyword.storage.type
              ^^^^^^^^^^^^^^^^ @type
    half4 color;
    ^^^^^ @type.builtin
          ^^^^^ @variable.other.member
CBUFFER_END
^^^^^^^^^^^ @keyword.storage.type
sampler smooth = sampler_state {
^^^^^^^ @type.builtin
        ^^^^^^ @variable
               ^ @operator
                 ^^^^^^^^^^^^^ @keyword.operator
    Texture = (albedo);
    ^^^^^^^ @variable.other.member
            ^ @operator
               ^^^^^^ @variable
    AddressU = WRAP;
    ^^^^^^^^ @variable.other.member
             ^ @operator
               ^^^^ @constant
};
[RootSignature("CBV(b0)")]
 ^^^^^^^^^^^^^ @attribute
               ^^^^^^^^^ @string
[numthreads(1, 1, 1)]
 ^^^^^^^^^^ @attribute
            ^ @constant.numeric.integer
               ^ @constant.numeric.integer
                  ^ @constant.numeric.integer
void run(in Data data) {
^^^^ @type.builtin
     ^^^ @function
         ^^ @keyword.storage.modifier
            ^^^^ @type
                 ^^^^ @variable.parameter
    [branch] if (data.on) return;
     ^^^^^^ @attribute
             ^^ @keyword.control.conditional
                 ^^^^ @variable.parameter
                      ^^ @variable.other.member
                          ^^^^^^ @keyword.control.return
    [loop] while (true) {}
     ^^^^ @attribute
           ^^^^^ @keyword.control.repeat
                  ^^^^ @constant.builtin.boolean
}
technique blur {
^^^^^^^^^ @keyword.storage.type
          ^^^^ @type
    pass P0 {
    ^^^^ @keyword.storage.type
         ^^ @type
        VertexShader = compile vs_2_0 vertex();
        ^^^^^^^^^^^^ @variable.other.member
                     ^ @operator
                       ^^^^^^^ @keyword.operator
                               ^^^^^^ @constant.builtin
                                      ^^^^^^ @function
        SetPixelShader(shader);
        ^^^^^^^^^^^^^^ @function.builtin
                       ^^^^^^ @variable
    }
}
