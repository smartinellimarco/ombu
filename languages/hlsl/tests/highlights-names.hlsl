#include "common.hlsli"
^^^^^^^^ @keyword.control.import
         ^^^^^^^^^^^^^^ @string.special.path
cbuffer Camera : register(b0) {
^^^^^^^ @keyword.storage.type
        ^^^^^^ @type
                 ^^^^^^^^ @attribute
                          ^^ @constant
    float4x4 view;
    ^^^^^^^^ @type.builtin
             ^^^^ @variable.other.member
    row_major float4x4 projection;
    ^^^^^^^^^ @keyword.storage.modifier
              ^^^^^^^^ @type.builtin
                       ^^^^^^^^^^ @variable.other.member
};
Texture2D<float4> albedo : register(t0);
^^^^^^^^^ @type.builtin
          ^^^^^^ @type.builtin
                  ^^^^^^ @variable
                           ^^^^^^^^ @attribute
                                    ^^ @constant
SamplerState linearSampler : register(s0);
^^^^^^^^^^^^ @type.builtin
             ^^^^^^^^^^^^^ @variable
                             ^^^^^^^^ @attribute
                                      ^^ @constant
RWStructuredBuffer<uint> counts;
^^^^^^^^^^^^^^^^^^ @type.builtin
                   ^^^^ @type.builtin
                         ^^^^^^ @variable
groupshared uint total;
^^^^^^^^^^^ @keyword.storage.modifier
            ^^^^ @type.builtin
                 ^^^^^ @variable
struct Input {
^^^^^^ @keyword.storage.type
       ^^^^^ @type
    float3 position : POSITION;
    ^^^^^^ @type.builtin
           ^^^^^^^^ @variable.other.member
                      ^^^^^^^^ @attribute
    nointerpolation float2 uv : TEXCOORD0;
    ^^^^^^^^^^^^^^^ @keyword.storage.modifier
                    ^^^^^^ @type.builtin
                           ^^ @variable.other.member
                                ^^^^^^^^^ @attribute
};
struct Output {
^^^^^^ @keyword.storage.type
       ^^^^^^ @type
    float4 position : SV_Position;
    ^^^^^^ @type.builtin
           ^^^^^^^^ @variable.other.member
                      ^^^^^^^^^^^ @attribute
};
Output vertex(Input input, uint id : SV_VertexID) {
^^^^^^ @type
       ^^^^^^ @function
              ^^^^^ @type
                    ^^^^^ @variable.parameter
                           ^^^^ @type.builtin
                                ^^ @variable.parameter
                                     ^^^^^^^^^^^ @attribute
    Output output;
    ^^^^^^ @type
           ^^^^^^ @variable
    output.position = mul(projection, mul(view, float4(input.position, 1.0f)));
    ^^^^^^ @variable
           ^^^^^^^^ @variable.other.member
                    ^ @operator
                      ^^^ @function.builtin
                          ^^^^^^^^^^ @variable
                                      ^^^ @function.builtin
                                          ^^^^ @variable
                                                ^^^^^^ @type.builtin
                                                       ^^^^^ @variable.parameter
                                                             ^^^^^^^^ @variable.other.member
                                                                       ^^^^ @constant.numeric.float
    return output;
    ^^^^^^ @keyword.control.return
           ^^^^^^ @variable
}
[numthreads(8, 8, 1)]
 ^^^^^^^^^^ @attribute
            ^ @constant.numeric.integer
               ^ @constant.numeric.integer
                  ^ @constant.numeric.integer
void compute(uint3 id : SV_DispatchThreadID, inout float value, out half other) {
^^^^ @type.builtin
     ^^^^^^^ @function
             ^^^^^ @type.builtin
                   ^^ @variable.parameter
                        ^^^^^^^^^^^^^^^^^^^ @attribute
                                             ^^^^^ @keyword.storage.modifier
                                                   ^^^^^ @type.builtin
                                                         ^^^^^ @variable.parameter
                                                                ^^^ @keyword.storage.modifier
                                                                    ^^^^ @type.builtin
                                                                         ^^^^^ @variable.parameter
    float4 color = albedo.SampleLevel(linearSampler, input.uv, 0);
    ^^^^^^ @type.builtin
           ^^^^^ @variable
                 ^ @operator
                   ^^^^^^ @variable
                          ^^^^^^^^^^^ @function.method
                                      ^^^^^^^^^^^^^ @variable
                                                     ^^^^^ @variable
                                                           ^^ @variable.other.member
                                                               ^ @constant.numeric.integer
    clip(color.a - 0.5);
    ^^^^ @function.builtin
         ^^^^^ @variable
               ^ @variable.other.member
                 ^ @operator
                   ^^^ @constant.numeric.float
    if (color.a < 0.1) discard;
    ^^ @keyword.control.conditional
        ^^^^^ @variable
              ^ @variable.other.member
                ^ @operator
                  ^^^ @constant.numeric.float
                       ^^^^^^^ @keyword.control.return
    InterlockedAdd(counts[id.x], 1);
    ^^^^^^^^^^^^^^ @function.builtin
                   ^^^^^^ @variable
                          ^^ @variable.parameter
                             ^ @variable.other.member
                                 ^ @constant.numeric.integer
    [unroll]
     ^^^^^^ @attribute
    for (int i = 0; i < 4; i++) total += i;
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
                                ^^^^^ @variable
                                      ^^ @operator
                                         ^ @variable
}
static const float inf = 1.#INF;
^^^^^^ @keyword.storage.modifier
       ^^^^^ @keyword.storage.modifier
             ^^^^^ @type.builtin
                   ^^^ @variable
                       ^ @operator
                         ^^^^^^ @constant.numeric.float
